package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class FlyingBandit extends Bandit
   {
      
      public var body:MovieClip;
      
      public var hitBody:MovieClip;
      
      public var sight:MovieClip;
      
      internal var _flying:Boolean;
      
      internal var flyingHome:Boolean;
      
      internal var landingProgress:int;
      
      internal var prepareFlightProgress:int;
      
      public function FlyingBandit()
      {
         super();
         flyingHome = false;
         prepareFlightProgress = 0;
         landingProgress = 0;
         _experienceCarrier = 12;
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc3_:* = undefined;
         super.Initialize(param1);
         if(_currentDestination != null && _currentDestination.onFloor != null)
         {
            this.flying = true;
            this.onFloor = _currentDestination.onFloor;
            floorTarget = _onFloor;
            _loc3_ = this.x < this.onFloor.x ? this.onFloor.x - this.onFloor.width / 2 + 5 : this.onFloor.x + this.onFloor.width / 2 - 5;
            this.y = this.onFloor.y - Math.abs(this.x - _loc3_) * 0.5;
         }
         var _loc2_:* = _world;
         _loc2_.containerVisitor[_loc2_.floorList.indexOf(this.onFloor) + 1].addChild(this);
      }
      
      override internal function SwapDirrection(param1:VisitorEvent) : void
      {
         var _loc2_:* = _world;
         if(!(_goHome || Boolean(_loc2_.alarmTrigger) || securityChase.length > 0))
         {
            super.SwapDirrection(param1);
         }
         else if(prepareFlightProgress == 0 && !_flying)
         {
            prepareFlightProgress = 60;
            this.walk = false;
         }
      }
      
      override internal function limitnessMove() : void
      {
         var _loc1_:* = _world;
         if(!_flying)
         {
            if(!(_goHome || securityChase.length > 0 || _loc1_.alarmTrigger))
            {
               super.limitnessMove();
            }
         }
      }
      
      override internal function worldTimeCheck() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(!(_insideBooth || _rideElevator || _rideEscalator))
         {
            _loc1_ = _world;
            if((_loc1_.gameHour >= 5 || _loc1_.gameHour >= 4 && _loc1_.gameMinute >= 30) && _loc1_.gameHour < DefaultSetting.HOUR_CLOSE)
            {
               if(_currentDestination != null)
               {
                  _loc2_ = _currentDestination.banditList.indexOf(this);
                  if(_loc2_ >= 0)
                  {
                     _currentDestination.banditList.splice(_loc2_,1);
                     stopEnterBooth();
                  }
                  _currentDestination.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
               }
               goHome = true;
               _currentDestination = null;
            }
         }
      }
      
      override internal function WalkingCheck(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = _world;
         if(!_flying)
         {
            if(prepareFlightProgress > 0)
            {
               prepareFlightProgress = Math.max(0,prepareFlightProgress - _loc2_.gameSpeed);
               if(prepareFlightProgress <= 0)
               {
                  this.flying = true;
                  flyingHome = true;
                  _loc3_ = 0;
                  while(_loc3_ < _securityChase.length)
                  {
                     _securityChase[_loc3_].addEventListener(VisitorEvent.REACH_EDGE,removeMeFromTarget);
                     _loc3_++;
                  }
               }
            }
            else if(landingProgress > 0)
            {
               landingProgress = Math.max(0,landingProgress - _loc2_.gameSpeed);
               if(landingProgress <= 0)
               {
                  this.walk = _walk;
               }
            }
            else
            {
               super.WalkingCheck(param1);
            }
         }
         else
         {
            flyingCheck();
         }
      }
      
      internal function removeMeFromTarget(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.banditLocked.indexOf(this) >= 0)
         {
            _loc2_.banditLocked.splice(_loc2_.banditLocked.indexOf(this),1);
         }
         _loc2_.removeEventListener(VisitorEvent.REACH_EDGE,removeMeFromTarget);
      }
      
      override protected function goHomeProgress() : void
      {
         if(_goHome)
         {
            if(!_insideBooth)
            {
               if(_currentDestination != null)
               {
                  _currentDestination = null;
               }
               if(!_walk)
               {
                  this.walk = true;
               }
            }
         }
      }
      
      override internal function runAwayProgress() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         if(!_rideElevator)
         {
            _loc1_ = _world;
            checkSecurityOutRange();
            if(_securityChase.length > 0)
            {
               running = true;
               _loc2_ = searchNearestPursuer();
               if(_loc2_ != null)
               {
                  if(!(Boolean(_loc2_.rideElevator) || Boolean(_loc2_.examine)))
                  {
                     waitingElevator = false;
                     if(transportTarget is FacilityElevator)
                     {
                        transportTarget = null;
                     }
                     if(_currentDestination != null)
                     {
                        _loc3_ = _currentDestination.banditList.indexOf(this);
                        if(_loc3_ >= 0)
                        {
                           _currentDestination.banditList.splice(_loc3_,1);
                           stopEnterBooth();
                        }
                     }
                     if(swapDelay > 0)
                     {
                        var _loc7_:int = int(swapDelay - 1);
                        swapDelay = _loc7_;
                     }
                     else if(!_rideEscalator)
                     {
                        if(_loc2_.x < this.x)
                        {
                           if(_dirrection != RIGHT)
                           {
                              swapDelay = 10;
                              this.dirrection = RIGHT;
                           }
                        }
                        else if(_loc2_.x > this.x)
                        {
                           if(_dirrection != LEFT)
                           {
                              swapDelay = 10;
                              this.dirrection = LEFT;
                           }
                        }
                     }
                     else
                     {
                        _loc4_ = this.parent.globalToLocal(_loc2_.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y)));
                        if(_loc4_.x > this.x)
                        {
                           if(this.scaleX == 1)
                           {
                              swapDelay = 10;
                           }
                           this.scaleX = -1;
                        }
                        else if(_loc4_.x < this.y)
                        {
                           if(this.scaleX == -1)
                           {
                              swapDelay = 10;
                           }
                           this.scaleY = 1;
                        }
                     }
                     if(!rideElevator)
                     {
                        if(!_walk)
                        {
                           this.walk = true;
                        }
                     }
                  }
               }
            }
            else if(_loc1_.alarmTrigger)
            {
               if(_currentDestination != null)
               {
                  _loc5_ = _currentDestination.banditList.indexOf(this);
                  if(_loc5_ >= 0)
                  {
                     _currentDestination.banditList.splice(_loc5_,1);
                     stopEnterBooth();
                  }
                  _currentDestination.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
               }
               running = true;
               if(!_rideElevator)
               {
                  if(!waitingElevator)
                  {
                     if(!_walk)
                     {
                        this.walk = true;
                     }
                  }
                  else if(_onFloor == null)
                  {
                     waitingElevator = false;
                     transportTarget = null;
                  }
               }
            }
            else if(cancelEnterElevatorDelay <= 0)
            {
               running = false;
            }
         }
      }
      
      internal function flyingCheck() : void
      {
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.gameSpeed)
         {
            if(_onFloor != null)
            {
               if(this.x < _onFloor.x - _onFloor.width / 2 + 5)
               {
                  this.dirrection = flyingHome ? LEFT : RIGHT;
               }
               else if(this.x > _onFloor.x + _onFloor.width / 2 - 5)
               {
                  this.dirrection = flyingHome ? RIGHT : LEFT;
               }
               this.x += this.scaleX * (_speed * 0.7);
               if(!flyingHome)
               {
                  this.y += _speed * 0.7 * 0.5;
                  checkFlyDistance();
                  if(this.y >= _onFloor.y)
                  {
                     landingProgress = 12;
                     this.y = _onFloor.y;
                     this.flying = false;
                     break;
                  }
               }
               else
               {
                  this.y -= _speed * 0.7 * 0.5;
                  if(this.body.currentLabel != "Fly")
                  {
                     this.body.gotoAndStop("Fly");
                  }
               }
            }
            _loc2_++;
         }
      }
      
      internal function checkFlyDistance() : void
      {
         if(!flyingHome)
         {
            if(this.currentLabel == "Flying")
            {
               if(Math.abs(this.y - this.onFloor.y) < 24)
               {
                  if(this.body.currentLabel != "PrepareLanding")
                  {
                     this.body.gotoAndStop("PrepareLanding");
                  }
               }
               else if(this.body.currentLabel != "Fly")
               {
                  this.body.gotoAndStop("Fly");
               }
            }
         }
      }
      
      override protected function checkEdge() : void
      {
         if(!_flying)
         {
            super.checkEdge();
         }
      }
      
      public function set flying(param1:Boolean) : void
      {
         _flying = param1;
         if(_flying)
         {
            this.gotoAndStop("Flying");
         }
         else if(this.currentLabel == "Flying")
         {
            this.body.gotoAndStop("Landing");
         }
      }
      
      public function get flying() : Boolean
      {
         return _flying;
      }
      
      override internal function getBonus() : Number
      {
         return Math.round(Math.max(10,_bounty / 10) * 1.5);
      }
   }
}

