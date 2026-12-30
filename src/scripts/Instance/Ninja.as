package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class Ninja extends Bandit
   {
      
      public var body:MovieClip;
      
      public var hitBody:MovieClip;
      
      public var sight:MovieClip;
      
      internal var ninjitsuCharge:uint;
      
      internal var ninjitsuProgress:int;
      
      internal var ninjitsuUpperTarget:Boolean;
      
      public function Ninja()
      {
         super();
         ninjitsuCharge = 0;
         ninjitsuProgress = 0;
         ninjitsuUpperTarget = false;
         _experienceCarrier = 12;
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         if(!_arrested)
         {
            if(ninjitsuProgress <= 0)
            {
               super.tick(param1);
               simulateNinjitsu();
            }
            else if(this.walk)
            {
               this.walk = false;
            }
         }
      }
      
      override internal function WalkingCheck(param1:Event) : void
      {
         var _loc2_:* = undefined;
         if(ninjitsuProgress > 0)
         {
            _loc2_ = _world;
            ninjitsuProgress = Math.max(ninjitsuProgress - _loc2_.gameSpeed,0);
            if(ninjitsuProgress <= 0)
            {
               doNinjitsu();
            }
         }
         else
         {
            super.WalkingCheck(param1);
         }
      }
      
      internal function simulateNinjitsu() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = _world;
         if(ninjitsuCharge > 0)
         {
            var _loc8_:Number = ninjitsuCharge - 1;
            ninjitsuCharge = _loc8_;
         }
         else if(!(_rideElevator || _rideEscalator || _insideBooth))
         {
            _loc2_ = 0;
            _loc3_ = checkNinjitsuAvailableUp();
            _loc4_ = checkNinjitsuAvailableLow();
            if(securityChase.length > 0)
            {
               if(Boolean(_loc3_) || Boolean(_loc4_))
               {
                  _loc2_ = 90;
                  if(Boolean(_loc3_) && Boolean(_loc4_))
                  {
                     ninjitsuUpperTarget = Calculate.chance(50);
                  }
                  else
                  {
                     ninjitsuUpperTarget = Boolean(_loc3_) && !_loc4_;
                  }
               }
            }
            else if(_securityLocked.length <= 0)
            {
               if(_goHome || Boolean(_loc1_.alarmTrigger))
               {
                  if(_loc4_)
                  {
                     _loc2_ = 60;
                     ninjitsuUpperTarget = !_loc4_;
                  }
               }
               else if(_onFloor != floorTarget)
               {
                  _loc5_ = _loc1_.floorList.indexOf(_onFloor);
                  _loc6_ = _loc1_.floorList.indexOf(floorTarget);
                  ninjitsuUpperTarget = _loc5_ < _loc6_;
                  if(Boolean(ninjitsuUpperTarget) && Boolean(_loc3_) || Boolean(!ninjitsuUpperTarget) && Boolean(_loc4_))
                  {
                     _loc2_ = 70;
                  }
               }
            }
            if(Calculate.chance(_loc2_))
            {
               ninjitsuProgress = 45;
               hiding = false;
               if(transportTarget != null)
               {
                  transportTarget = null;
                  elevatorRoomTarget = null;
                  waitingElevator = false;
               }
            }
         }
      }
      
      internal function checkNinjitsuAvailableUp() : Boolean
      {
         var _loc4_:* = undefined;
         var _loc1_:* = false;
         var _loc2_:* = _world;
         var _loc3_:* = _loc2_.floorList.indexOf(_onFloor);
         if(_loc3_ < _loc2_.floorList.length - 2)
         {
            if(_loc3_ + 1 in _loc2_.floorList)
            {
               _loc4_ = _loc2_.floorList[_loc3_ + 1];
               if(this.x >= _loc4_.x - _loc4_.width / 2 + 5 && this.x <= _loc4_.x + _loc4_.width / 2 - 5)
               {
                  _loc1_ = true;
               }
            }
         }
         return _loc1_;
      }
      
      internal function checkNinjitsuAvailableLow() : Boolean
      {
         var _loc1_:* = false;
         var _loc2_:* = _world;
         if(_onFloor != null)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      internal function doNinjitsu() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         ninjitsuCharge = 20;
         if(!arrested)
         {
            if(this.parent != null)
            {
               _loc1_ = new fx_ninjitsuSmoke();
               _loc1_.x = this.x;
               _loc1_.y = this.y - hitBody.height;
               _loc2_ = this.parent.getChildIndex(this);
               this.parent.addChildAt(_loc1_,_loc2_);
               _loc3_ = _world;
               _loc4_ = _loc3_.floorList.indexOf(_onFloor);
               if(ninjitsuUpperTarget)
               {
                  if(_loc4_ + 1 in _loc3_.floorList)
                  {
                     _loc4_ += 1;
                  }
               }
               else if(_loc4_ - 1 in _loc3_.floorList)
               {
                  _loc4_--;
               }
               else
               {
                  _loc4_ = -1;
               }
               if(_loc4_ in _loc3_.floorList)
               {
                  _onFloor = _loc3_.floorList[_loc4_];
               }
               else
               {
                  _onFloor = null;
               }
               _loc3_.containerVisitor[_loc4_ + 1].addChild(this);
               this.y = _onFloor != null ? _onFloor.y : 0;
               _securityChase = [];
               this.hiding = !_loc3_.alarmTrigger;
            }
         }
      }
      
      override internal function hidingCheck() : void
      {
         var _loc1_:* = _world;
         if(Boolean(_loc1_.alarmTrigger || _currentDestination != null && _currentDestination.banditList.indexOf(this) >= 0 || _rideElevator) || Boolean(_securityChase.length > 0) || ninjitsuProgress > 0)
         {
            if(_hiding)
            {
               hiding = false;
            }
         }
         else if(!_hiding)
         {
            if(hideCtr > 0)
            {
               var _loc3_:int = int(hideCtr - 1);
               hideCtr = _loc3_;
            }
            else
            {
               hiding = true;
            }
         }
      }
      
      override internal function getBonus() : Number
      {
         return Math.round(Math.max(10,_bounty / 10) * 1.5);
      }
   }
}

