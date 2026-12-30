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
   
   public class Employee extends HumanObject
   {
      
      public const MAX_LEVEL:* = 3;
      
      internal const EXP_GAIN_IDLE:* = 30;
      
      internal var _employeeLevel:int;
      
      protected var _doSomething:Boolean;
      
      protected var bodyClip:Object;
      
      internal var changeCommandChance:Number;
      
      internal var _onUpgrade:Boolean;
      
      protected var lastFrame:Number;
      
      protected var lastLabel:String;
      
      internal var _workArea:Number;
      
      internal var _startWorkTime:Number;
      
      internal var _finishWorkTime:Number;
      
      internal var _inHome:Boolean;
      
      internal var _arrival:Boolean;
      
      protected var _experience:Number;
      
      internal var maxExperience:Number;
      
      internal var idleCtr:Number;
      
      internal var lvUpSymbol:MovieClip;
      
      internal var tiredSymbol:MovieClip;
      
      internal var _targetPoint:Point;
      
      internal var _paid:Number;
      
      internal var needToPaid:Boolean;
      
      public function Employee()
      {
         super();
         _employeeLevel = 1;
         changeCommandChance = 30;
         _onUpgrade = false;
         _paid = 0;
         needToPaid = false;
         lastFrame = 0;
         lastLabel = "";
         _workArea = -1;
         _startWorkTime = DefaultSetting.HOUR_OPEN;
         _finishWorkTime = 19;
         _inHome = false;
         _arrival = false;
         _experience = 0;
         _targetPoint = null;
         maxExperience = 100;
         idleCtr = 0;
         addEventListener(ShopFrameEvent.ENTER_SOME_FRAME,checkNewBodyClip);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = _world;
         lastFrame = this.bodyClip.currentFrame;
         if(this is CrewSecurity)
         {
            if(_loc2_.checkUpgradeByName("Segway"))
            {
               this.gotoAndStop(3 + _employeeLevel);
            }
            else
            {
               this.gotoAndStop(_employeeLevel);
            }
         }
         else
         {
            this.gotoAndStop(_employeeLevel);
         }
         floorTarget = _onFloor;
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         addEventListener(Event.ENTER_FRAME,WalkingCheck);
         addEventListener(VisitorEvent.AFTER_FLASHING_PROMOTE,checkStatusOnUpgrade);
         addEventListener(VisitorEvent.STAMINA_UPDATE,checkCurrentCondition);
         addEventListener(MouseEvent.CLICK,EmployeeOnClick);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      internal function removed(param1:Event) : void
      {
         var _loc2_:* = _world;
         _loc2_.removeEventListener(ShopGameEvent.UPDATE,tick);
         removeEventListener(Event.ENTER_FRAME,WalkingCheck);
         removeEventListener(VisitorEvent.AFTER_FLASHING_PROMOTE,checkStatusOnUpgrade);
         removeEventListener(VisitorEvent.STAMINA_UPDATE,checkCurrentCondition);
         removeEventListener(ShopFrameEvent.ENTER_SOME_FRAME,checkNewBodyClip);
         removeEventListener(MouseEvent.CLICK,EmployeeOnClick);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
         addEventListener(Event.ADDED_TO_STAGE,addedAgain);
      }
      
      internal function addedAgain(param1:Event) : void
      {
         var _loc2_:* = _world;
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         addEventListener(Event.ENTER_FRAME,WalkingCheck);
         addEventListener(VisitorEvent.AFTER_FLASHING_PROMOTE,checkStatusOnUpgrade);
         addEventListener(VisitorEvent.STAMINA_UPDATE,checkCurrentCondition);
         addEventListener(ShopFrameEvent.ENTER_SOME_FRAME,checkNewBodyClip);
         addEventListener(MouseEvent.CLICK,EmployeeOnClick);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
         removeEventListener(Event.ADDED_TO_STAGE,addedAgain);
      }
      
      internal function EmployeeOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = _world;
         if(_loc2_.buildSymbol == null && _loc2_.hireSymbol == null)
         {
            dispatchEvent(new VisitorEvent(VisitorEvent.VISITOR_CLICK));
         }
      }
      
      internal function checkCurrentCondition(param1:VisitorEvent) : void
      {
         var _loc2_:* = _world;
         if(recovery)
         {
            if(tiredSymbol == null)
            {
               if(_dialogBox == null || _dialogBox == lvUpSymbol)
               {
                  tiredSymbol = new legenddialoguebox();
                  tiredSymbol.iconClip = new LegendTired();
                  tiredSymbol.relation = this;
                  _loc2_.addDialogBox(tiredSymbol);
               }
            }
         }
         else if(tiredSymbol != null)
         {
            if(tiredSymbol.parent != null)
            {
               tiredSymbol.parent.removeChild(tiredSymbol);
            }
            tiredSymbol = null;
         }
      }
      
      internal function checkNewBodyClip(param1:ShopFrameEvent) : void
      {
         setNewBodyClip();
         bodyClip.gotoAndStop(lastFrame);
         this.walk = _walk;
      }
      
      override internal function dialogBoxRemoved(param1:Event) : void
      {
         var _loc3_:* = undefined;
         super.dialogBoxRemoved(param1);
         var _loc2_:* = param1.currentTarget;
         if(_loc2_ != lvUpSymbol)
         {
            if(lvUpSymbol != null)
            {
               lvUpSymbol.relation = this;
               _loc3_ = _world;
               _loc3_.addDialogBox(lvUpSymbol);
            }
            _loc2_.removeEventListener(Event.REMOVED_FROM_STAGE,dialogBoxRemoved);
         }
      }
      
      public function promote() : void
      {
         dispatchEvent(new VisitorEvent(VisitorEvent.BEGIN_PROMOTE));
         if(lvUpSymbol != null)
         {
            if(lvUpSymbol.parent != null)
            {
               lvUpSymbol.parent.removeChild(lvUpSymbol);
            }
            lvUpSymbol = null;
         }
         _onUpgrade = true;
         this.stamina = 100;
         TweenLite.to(this,0.25,{
            "tint":16777215,
            "onComplete":endFlashing
         });
      }
      
      public function fire() : void
      {
         var _loc1_:* = _world;
         _loc1_.removeEventListener(ShopGameEvent.UPDATE,tick);
         _loc1_.removeEventListener(ShopGameEvent.UPDATE,InHomeProgress);
         removeEventListener(Event.ENTER_FRAME,WalkingCheck);
         removeEventListener(VisitorEvent.AFTER_FLASHING_PROMOTE,checkStatusOnUpgrade);
         removeEventListener(MouseEvent.CLICK,EmployeeOnClick);
         dispatchEvent(new VisitorEvent(VisitorEvent.BEGIN_FIRE));
         this.parent.removeChild(this);
      }
      
      internal function endFlashing() : void
      {
         var _loc2_:int = int(_employeeLevel + 1);
         _employeeLevel = _loc2_;
         this.experience = 0;
         dispatchEvent(new VisitorEvent(VisitorEvent.BEFORE_FLASHING_PROMOTE));
         lastLabel = bodyClip.currentLabel;
         lastFrame = bodyClip.body ? Number(bodyClip.body.currentFrame) : 0;
         gotoAndStop(_employeeLevel);
         TweenLite.to(this,0.5,{
            "tint":null,
            "onStart":initFrame,
            "onComplete":completeUpgrade
         });
      }
      
      internal function initFrame() : void
      {
         _onUpgrade = false;
         setNewBodyClip();
         bodyClip.gotoAndStop(lastLabel);
         dispatchEvent(new VisitorEvent(VisitorEvent.AFTER_FLASHING_PROMOTE));
      }
      
      override internal function limitnessMove() : void
      {
         var _loc1_:* = _world;
         if(_loc1_.floorList.length > 0)
         {
            if(_targetPoint == null)
            {
               super.limitnessMove();
            }
         }
         else if(!_goHome && _targetPoint == null)
         {
            if(this.x <= _loc1_.mostLeft + 108)
            {
               this.dirrection = RIGHT;
            }
            if(this.x >= _loc1_.mostRight - 108)
            {
               this.dirrection = LEFT;
            }
         }
      }
      
      public function correctCurrentAnimation() : void
      {
         TweenLite.to(this,0.2,{
            "tint":null,
            "onComplete":initFrame
         });
      }
      
      internal function setNewBodyClip() : void
      {
         bodyClip = getChildByName("body");
      }
      
      internal function completeUpgrade() : void
      {
         dispatchEvent(new VisitorEvent(VisitorEvent.END_PROMOTE));
      }
      
      internal function checkStatusOnUpgrade(param1:VisitorEvent) : void
      {
      }
      
      internal function searchTarget() : void
      {
      }
      
      public function set employeeLevel(param1:int) : void
      {
         _employeeLevel = param1;
         maxExperience = 50 + _employeeLevel * 50;
      }
      
      public function get employeeLevel() : int
      {
         return _employeeLevel;
      }
      
      internal function WalkingCheck(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = _world;
         if(_loc2_ != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.gameSpeed)
            {
               if(!_inHome)
               {
                  if(this is CrewSecurity && !_inHome || !(this is CrewSecurity) && !_goHome)
                  {
                     lookingTargetProgress();
                  }
                  goHomeProgress();
                  lookingTransportProgress();
                  waitingElevatorProgress();
                  movingWhenWalk();
               }
               _loc3_++;
            }
         }
      }
      
      internal function lookingTargetProgress() : void
      {
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         var _loc2_:* = _world;
         if(_loc2_.gameHour == _finishWorkTime && _loc2_.gameMinute == 0)
         {
            needToPaid = true;
         }
         if(!recovery)
         {
            if(!doSomething)
            {
               randomActionWhenNoTarget();
               checkWorkFloor();
               if(!_goHome && _targetPoint == null)
               {
                  searchTarget();
               }
               workTimeCheck();
            }
         }
         checkStamina();
         checkIdleExp();
      }
      
      internal function checkIdleExp() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(!_goHome)
         {
            var _loc4_:Number = idleCtr + 1;
            idleCtr = _loc4_;
            _loc1_ = EXP_GAIN_IDLE;
            _loc2_ = _world;
            if(_loc2_.checkUpgradeByName("Motivation"))
            {
               _loc1_ = Math.round(EXP_GAIN_IDLE / 2);
            }
            if(idleCtr >= _loc1_)
            {
               ++this.experience;
               idleCtr = 0;
            }
         }
      }
      
      internal function InHomeProgress(param1:ShopGameEvent) : void
      {
         var _loc2_:* = _world;
         workTimeCheck();
         checkStamina();
         if(!_inHome)
         {
            this.visible = true;
            _loc2_.removeEventListener(ShopGameEvent.UPDATE,InHomeProgress);
            _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         }
      }
      
      internal function checkStamina() : void
      {
         if(!_inHome)
         {
            if(!recovery)
            {
               if(_walk)
               {
                  if(_running)
                  {
                     stamina -= (Math.random() + 3) / (_employeeLevel * 3);
                  }
                  else if(Calculate.chance(10 / _employeeLevel))
                  {
                     stamina -= Math.random() * 0.5;
                  }
               }
            }
            else if(Calculate.chance(30 + 20 * _employeeLevel))
            {
               stamina += Math.random() * 3 + 5;
            }
         }
         else
         {
            stamina += Math.random() * 0.3 + 0.1;
            if(stamina > recoveryStamina)
            {
               recoveryStamina = Math.min(stamina,80);
            }
         }
      }
      
      internal function homeSafe(param1:VisitorEvent) : void
      {
         var _loc2_:* = _world;
         _inHome = true;
         this.visible = false;
         if(_walk)
         {
            this.walk = false;
         }
         removeEventListener(VisitorEvent.ON_OUT_WORLD,homeSafe);
         _loc2_.removeEventListener(ShopGameEvent.UPDATE,tick);
         _loc2_.addEventListener(ShopGameEvent.UPDATE,InHomeProgress);
      }
      
      internal function workTimeCheck() : void
      {
         var _loc1_:* = _world;
         if(!(_rideElevator || _rideEscalator))
         {
            if(_startWorkTime > _finishWorkTime)
            {
               if(_loc1_.gameHour >= _finishWorkTime && _loc1_.gameHour < _startWorkTime)
               {
                  if(!_arrival)
                  {
                     this.goHome = true;
                  }
               }
               else
               {
                  this.goHome = false;
                  _arrival = false;
                  _inHome = false;
               }
            }
            else if(_startWorkTime < _finishWorkTime)
            {
               if(_loc1_.gameHour >= _startWorkTime && _loc1_.gameHour < _finishWorkTime)
               {
                  this.goHome = false;
                  _arrival = false;
                  _inHome = false;
               }
               else if(!_arrival)
               {
                  this.goHome = true;
               }
            }
            else
            {
               this.goHome = false;
            }
         }
         if(needToPaid)
         {
            payTime();
         }
         var _loc2_:* = _startWorkTime - 1;
         if(_loc2_ < 0)
         {
            _loc2_ = 24 + _loc2_;
         }
         if(_loc2_ > _startWorkTime)
         {
            if(_loc1_.gameHour >= _loc2_)
            {
               if(_inHome)
               {
                  if(Calculate.chance(_loc1_.gameMinute / 60 * 100))
                  {
                     this.goHome = false;
                     _arrival = true;
                     _inHome = false;
                  }
               }
            }
         }
         else if(_loc1_.gameHour >= _loc2_ && _loc1_.gameHour < _startWorkTime)
         {
            if(_inHome)
            {
               if(Calculate.chance(_loc1_.gameMinute / 60 * 100))
               {
                  this.goHome = false;
                  _arrival = true;
                  _inHome = false;
               }
            }
         }
      }
      
      public function getWage() : Number
      {
         var _loc1_:* = VisitorList.compareWageByType(Utility.getClass(this),_employeeLevel - 1);
         var _loc2_:* = 10;
         if(_finishWorkTime > _startWorkTime)
         {
            _loc2_ = _finishWorkTime - _startWorkTime;
         }
         else
         {
            _loc2_ = 24 - _startWorkTime + _finishWorkTime;
         }
         if(_loc2_ >= 20)
         {
            _loc1_ = Math.round(_loc1_ * 0.9) * 2;
         }
         return _loc1_;
      }
      
      public function payTime() : void
      {
         var _loc1_:* = _world;
         var _loc2_:* = getWage();
         var _loc3_:* = _loc1_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y - this.theBody.height)));
         _loc1_.addCash(-_loc2_,_loc3_);
         _paid += _loc2_;
         needToPaid = false;
      }
      
      internal function checkWorkFloor() : void
      {
         var _loc1_:* = undefined;
         if(_currentDestination == null && !doSomething && !_rideElevator && !_rideEscalator && !_goHome)
         {
            if(_workArea != -1)
            {
               if(transportTarget != null)
               {
                  _loc1_ = _world;
                  if(_workArea == 0 && _onFloor == null || _workArea == _loc1_.floorList.indexOf(_onFloor) + 1)
                  {
                     transportTarget == null;
                     waitingElevator = false;
                     if(!_walk)
                     {
                        this.walk = true;
                     }
                  }
               }
            }
         }
      }
      
      internal function randomActionWhenNoTarget() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(transportTarget == null && !doSomething && !(_rideElevator || _rideEscalator) && (_currentDestination == null || _currentDestination != null && _currentDestination.onFloor != _onFloor) && (!_goHome || _goHome && _onFloor != null) && (_targetPoint == null || _targetPoint != null && searchFloorTargetByPoint(_targetPoint) != _onFloor))
         {
            _loc1_ = _world;
            _loc2_ = _loc1_.floorList.indexOf(_onFloor);
            if(_loc2_ + 1 == _workArea || _workArea == -1)
            {
               if(!_walk)
               {
                  this.walk = true;
               }
               if(changeCommandChance < 30)
               {
                  changeCommandChance += Math.floor(Math.random() * 2) + 1;
               }
               if(Calculate.chance(changeCommandChance))
               {
                  changeCommandChance = 0;
                  if(Calculate.chance(40))
                  {
                     if(_dirrection == RIGHT)
                     {
                        this.dirrection = LEFT;
                     }
                     else
                     {
                        this.dirrection = RIGHT;
                     }
                     if(!_walk)
                     {
                        this.walk = true;
                     }
                  }
                  else if(_workArea == -1)
                  {
                     _loc3_ = Math.floor(Math.random() * _loc1_.floorList.length) - 1;
                     if(_loc3_ < 0)
                     {
                        floorTarget = null;
                     }
                     else
                     {
                        floorTarget = _loc1_.floorList[_loc3_];
                     }
                  }
                  else if(!_walk)
                  {
                     this.walk = true;
                  }
               }
            }
            else if(_workArea == 0)
            {
               floorTarget = null;
            }
            else
            {
               floorTarget = _loc1_.floorList[_workArea - 1];
            }
         }
      }
      
      public function get doSomething() : Boolean
      {
         return _doSomething;
      }
      
      override public function set walk(param1:Boolean) : void
      {
         _walk = param1;
         if(_walk && !recovery)
         {
            if(bodyClip.currentLabel != "Walk")
            {
               bodyClip.gotoAndStop("Walk");
            }
         }
         else if(bodyClip.currentLabel != "Standby")
         {
            bodyClip.gotoAndStop("Standby");
         }
      }
      
      public function get onUpgrade() : Boolean
      {
         return _onUpgrade;
      }
      
      public function set workArea(param1:Number) : void
      {
         _workArea = param1;
         var _loc2_:* = _world;
         var _loc3_:* = Math.max(_loc2_.floorList.length - 1,0);
         if(_workArea > _loc3_)
         {
            _workArea = -1;
         }
         else if(_workArea < -1)
         {
            _workArea = _loc3_;
         }
      }
      
      public function get workArea() : Number
      {
         return _workArea;
      }
      
      public function set startWorkTime(param1:Number) : void
      {
         _startWorkTime = param1;
      }
      
      public function get startWorkTime() : Number
      {
         return _startWorkTime;
      }
      
      public function set finishWorkTime(param1:Number) : void
      {
         _finishWorkTime = param1;
      }
      
      public function get finishWorkTime() : Number
      {
         return _finishWorkTime;
      }
      
      override public function set goHome(param1:Boolean) : void
      {
         var _loc2_:* = param1 == _goHome;
         super.goHome = param1;
         if(!_loc2_)
         {
            if(_goHome)
            {
               addEventListener(VisitorEvent.ON_OUT_WORLD,homeSafe);
            }
            else
            {
               removeEventListener(VisitorEvent.ON_OUT_WORLD,homeSafe);
            }
         }
      }
      
      public function set inHome(param1:Boolean) : void
      {
         _inHome = param1;
      }
      
      public function get inHome() : Boolean
      {
         return _inHome;
      }
      
      public function get arrival() : Boolean
      {
         return _arrival;
      }
      
      public function set experience(param1:Number) : void
      {
         var _loc2_:* = undefined;
         if(_employeeLevel < MAX_LEVEL)
         {
            if(param1 >= maxExperience && _experience < maxExperience)
            {
               lvUpSymbol = new legenddialoguebox();
               lvUpSymbol.iconClip = new legendneedtolevelup();
               if(_dialogBox == null)
               {
                  lvUpSymbol.relation = this;
                  _loc2_ = _world;
                  _loc2_.addDialogBox(lvUpSymbol);
               }
            }
         }
         _experience = param1;
         if(_experience > maxExperience)
         {
            _experience = maxExperience;
         }
         dispatchEvent(new VisitorEvent(VisitorEvent.EXP_GAIN));
      }
      
      public function get experience() : Number
      {
         return _experience;
      }
      
      public function showExpSymbol() : void
      {
         var _loc1_:* = undefined;
         lvUpSymbol = new legenddialoguebox();
         lvUpSymbol.iconClip = new legendneedtolevelup();
         if(_dialogBox == null)
         {
            lvUpSymbol.relation = this;
            _loc1_ = _world;
            _loc1_.addDialogBox(lvUpSymbol);
         }
      }
      
      public function expPercentage() : Number
      {
         return _experience / maxExperience;
      }
      
      public function canBePromoted() : Boolean
      {
         return _employeeLevel < MAX_LEVEL && _experience >= maxExperience;
      }
      
      public function clearAllDestination() : void
      {
      }
      
      public function clearDestination() : void
      {
         var _loc1_:* = undefined;
         if(transportTarget != null)
         {
            if(!(_rideElevator || _rideEscalator))
            {
               if(transportTarget is FacilityEscalator)
               {
                  transportTarget.removeVisitorFromList(this);
               }
               else if(transportTarget is FacilityElevator)
               {
                  _loc1_ = transportTarget.visitorList.indexOf(this);
                  if(_loc1_ >= 0)
                  {
                     transportTarget.visitorList.splice(_loc1_,1);
                  }
               }
               waitingElevator = false;
               elevatorRoomTarget = null;
               transportTarget = null;
            }
         }
      }
      
      public function set targetPoint(param1:Point) : void
      {
         var _loc3_:* = undefined;
         _targetPoint = param1;
         if(!(_insideBooth || _rideElevator || _rideEscalator))
         {
            this.clearDestination();
         }
         var _loc2_:* = searchFloorTargetByPoint(_targetPoint);
         if(_loc2_ == null)
         {
            workArea = 0;
         }
         else
         {
            _loc3_ = _world;
            workArea = _loc3_.floorList.indexOf(_loc2_) + 1;
         }
      }
      
      public function get targetPoint() : Point
      {
         return _targetPoint;
      }
      
      public function searchFloorTargetByPoint(param1:Point) : MovieClip
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = null;
         if(_targetPoint != null)
         {
            if(_targetPoint.y != 0)
            {
               _loc3_ = _world;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.floorList.length)
               {
                  _loc5_ = _loc3_.floorList[_loc4_];
                  if(_loc5_.y == _targetPoint.y)
                  {
                     _loc2_ = _loc5_;
                     break;
                  }
                  _loc4_++;
               }
            }
         }
         return _loc2_;
      }
      
      override public function set stamina(param1:Number) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = 0;
         if(param1 < _stamina)
         {
            _loc3_ = _world;
            if(_loc3_.checkUpgradeByName("Super Vitamin"))
            {
               _loc2_ = param1 - _stamina;
               _loc2_ *= 0.8;
            }
         }
         super.stamina = param1 + _loc2_;
      }
      
      public function set paid(param1:Number) : void
      {
         _paid = param1;
      }
      
      public function get paid() : Number
      {
         return _paid;
      }
   }
}

