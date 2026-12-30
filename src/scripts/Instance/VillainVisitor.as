package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import greensock.TweenLite;
   
   public class VillainVisitor extends Visitor
   {
      
      public var body:MovieClip;
      
      public var hitBody:MovieClip;
      
      internal var _throwingTrash:Boolean;
      
      internal var throwTrashDelay:int;
      
      internal var _captured:Boolean;
      
      internal var _securityOnDuty:MovieClip;
      
      public function VillainVisitor()
      {
         super();
         _throwingTrash = false;
         throwTrashDelay = 0;
         delayToThrowTrashAgain = 0;
         dirty = Math.random() * 20 + 5;
         dirtyLevel = Math.random() * 10 + 20;
      }
      
      override internal function Initialize(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         var _loc2_:* = _world;
         setFavoriteList();
         initDestinationList();
         searchDestination();
         _initialCash = _currentCash;
         lastMood = _mood;
         _statification = _mood >= 80 ? 3 : (_mood >= 50 ? 2 : (_mood >= 20 ? 1 : 0));
         _initialCash = _currentCash;
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         addEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         addEventListener(VisitorEvent.ON_OUT_WORLD,updateNextDayPopularity);
         addEventListener(VisitorEvent.EXIT_BOOTH,exitBoothCheck);
         addEventListener(VisitorEvent.EXIT_BOOTH,enterBoothCheck);
         addEventListener(VisitorEvent.MOOD_UPDATE,checkMood);
         addEventListener(MouseEvent.CLICK,VisitorOnClick);
      }
      
      override internal function randomActionWhenNoTarget() : void
      {
         if(!_throwingTrash)
         {
            super.randomActionWhenNoTarget();
         }
      }
      
      override protected function movingWhenWalk() : void
      {
         if(!_throwingTrash)
         {
            super.movingWhenWalk();
         }
      }
      
      override internal function lookingBoothProgress() : void
      {
         if(!_throwingTrash)
         {
            super.lookingBoothProgress();
         }
      }
      
      override protected function lookingTransportProgress() : void
      {
         if(!_throwingTrash)
         {
            super.lookingTransportProgress();
         }
      }
      
      override internal function lookingRestRoomProgress() : void
      {
         if(!_throwingTrash)
         {
            super.lookingRestRoomProgress();
         }
      }
      
      override protected function goHomeProgress() : void
      {
         if(!_throwingTrash)
         {
            super.goHomeProgress();
         }
      }
      
      override internal function throwTrashProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:* = _world;
         if(this.insideMall())
         {
            if(delayToThrowTrashAgain > 0)
            {
               var _loc4_:int = int(delayToThrowTrashAgain - 1);
               delayToThrowTrashAgain = _loc4_;
            }
            else if(!(_rideElevator || _rideEscalator || _insideBooth || needToGo()))
            {
               if(!_throwingTrash)
               {
                  if(Calculate.chance(dirty))
                  {
                     _throwingTrash = true;
                     this.walk = false;
                     throwTrashDelay = 3;
                  }
               }
               else if(throwTrashDelay-- <= 0)
               {
                  _throwingTrash = false;
                  this.walk = true;
                  if(_goHome)
                  {
                     delayToThrowTrashAgain = 20;
                  }
                  else
                  {
                     delayToThrowTrashAgain = Math.floor(Math.random() * 7) + 8;
                  }
                  _loc2_ = _loc1_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
                  _loc1_.addTrash(_loc2_.x,_loc2_.y,dirtyLevel);
               }
            }
            else
            {
               _throwingTrash = false;
            }
         }
      }
      
      public function get throwingTrash() : Boolean
      {
         return _throwingTrash;
      }
      
      internal function ArrestedCheck(param1:VisitorEvent) : void
      {
         TweenLite.to(this,0.2,{
            "alpha":0,
            "onComplete":transformToNormal
         });
         param1.currentTarget.removeEventListener(VisitorEvent.SECURITY_FINISH_ACTION,ArrestedCheck);
         dispatchEvent(new VisitorEvent(VisitorEvent.BEGIN_TRANSFORM_TO_NORMAL));
      }
      
      internal function transformToNormal() : void
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = VisitorList.compareVillainVisitorType(Utility.getClass(this));
         var _loc2_:* = new _loc1_();
         _loc2_.x = this.x;
         _loc2_.y = this.y;
         _loc2_.onFloor = this.onFloor;
         _loc2_.currentDestination = this.currentDestination;
         _loc2_.restRoomPercentage = this.restRoomPercentage;
         _loc2_.world = this.world;
         _loc2_.walk = false;
         _loc2_.dirrection = _dirrection;
         _loc2_.currentCash = _currentCash;
         _loc2_.initialCash = _initialCash;
         _loc2_.favoriteList = _favoriteList;
         _loc2_.statification = _statification;
         _loc2_.mood = _mood;
         _loc2_.destinationTargetList = this.destinationTargetList.concat();
         _loc2_.visitorName = this.visitorName;
         _loc2_.setNewInit();
         var _loc3_:* = _world;
         var _loc4_:* = this.parent;
         if(_loc4_ != null)
         {
            _loc5_ = _loc4_.getChildIndex(this);
            _loc4_.addChildAt(_loc2_,_loc5_);
            _loc3_.visitorList.push(_loc2_);
            _loc2_.addEventListener(VisitorEvent.ON_OUT_WORLD,_loc3_.visitorOutWorld);
            this.removeEventListener(VisitorEvent.ON_OUT_WORLD,_loc3_.visitorOutWorld);
            _loc4_.removeChild(this);
            _loc6_ = _loc3_.visitorVillainList.indexOf(this);
            if(_loc6_ >= 0)
            {
               _loc3_.visitorVillainList.splice(_loc6_,1);
            }
            TweenLite.from(_loc2_,0.3,{
               "alpha":0,
               "onComplete":makeWalk,
               "onCompleteParams":[_loc2_]
            });
         }
         removeEventListener(Event.ENTER_FRAME,WalkingCheck);
         removeEventListener(VisitorEvent.OUT_ELEVATOR,CheckRestroomDestination);
         removeEventListener(VisitorEvent.OUT_ESCALATOR,CheckRestroomDestination);
         removeEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         removeEventListener(VisitorEvent.ON_OUT_WORLD,updateNextDayPopularity);
         removeEventListener(VisitorEvent.EXIT_BOOTH,exitBoothCheck);
         removeEventListener(VisitorEvent.EXIT_BOOTH,enterBoothCheck);
         removeEventListener(VisitorEvent.MOOD_UPDATE,checkMood);
         removeEventListener(MouseEvent.CLICK,VisitorOnClick);
         _loc3_.main.removeEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
         dispatchEvent(new VisitorEvent(VisitorEvent.TRANSFORM_TO_NORMAL,null,_loc2_));
      }
      
      internal function makeWalk(param1:MovieClip) : void
      {
         param1.walk = true;
      }
      
      override internal function checkExtraBrokenBooth() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(!(_currentDestination is Hall || _currentDestination is FacilityTerrace))
         {
            if(_currentDestination != null)
            {
               if(visitTime > 5)
               {
                  if(Calculate.chance(30))
                  {
                     _loc1_ = (Math.random() * 15 + 5) / (25 * _currentDestination.boothLevel);
                     _loc2_ = _world;
                     if(_loc2_.checkUpgradeIndex)
                     {
                        _loc1_ *= 0.6;
                     }
                     _currentDestination.boothBroken += _loc1_;
                  }
               }
            }
         }
      }
      
      public function set captured(param1:Boolean) : void
      {
         var _loc2_:* = undefined;
         _captured = param1;
         if(_captured)
         {
            this.walk = false;
            waitingElevator = false;
            if(transportTarget != null)
            {
               transportTarget = null;
            }
            _loc2_ = _world;
            _loc2_.removeEventListener(ShopGameEvent.UPDATE,tick);
            removeEventListener(Event.ENTER_FRAME,WalkingCheck);
            if(securityOnDuty != null)
            {
               securityOnDuty.addEventListener(VisitorEvent.SECURITY_FINISH_ACTION,ArrestedCheck);
            }
         }
      }
      
      public function get captured() : Boolean
      {
         return _captured;
      }
      
      public function set securityOnDuty(param1:MovieClip) : void
      {
         _securityOnDuty = param1;
         if(_securityOnDuty != null && _captured)
         {
            securityOnDuty.addEventListener(VisitorEvent.SECURITY_FINISH_ACTION,ArrestedCheck);
         }
      }
      
      public function get securityOnDuty() : MovieClip
      {
         return _securityOnDuty;
      }
   }
}

