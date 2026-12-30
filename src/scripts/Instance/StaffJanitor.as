package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class StaffJanitor extends Employee
   {
      
      public var body:MovieClip;
      
      public var hitBody:MovieClip;
      
      public const SPEED_LV:* = [2,2,3];
      
      internal var _cleaning:Boolean;
      
      internal var _trashTarget:MovieClip;
      
      internal var expAdd:Number;
      
      public function StaffJanitor()
      {
         super();
         bodyClip = body;
         theBody = hitBody;
         _cleaning = false;
         _speed = 2;
         _runModifier = 1;
         expAdd = 0;
      }
      
      override internal function Initialize(param1:Event) : void
      {
         _speed = SPEED_LV[_employeeLevel - 1];
         super.Initialize(param1);
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         cleaningProgress();
         super.tick(param1);
      }
      
      override internal function setNewBodyClip() : void
      {
         bodyClip = body;
      }
      
      internal function cleaningProgress() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(_cleaning && !_onUpgrade)
         {
            if(!recovery)
            {
               if(this.body.currentLabel != "Cleaning")
               {
                  this.body.gotoAndStop("Cleaning");
               }
               if(_trashTarget != null)
               {
                  if(_trashTarget.parent != null)
                  {
                     _loc1_ = (Math.random() * 2 + 1) * _employeeLevel * (Math.max(stamina,10) / 100);
                     _loc2_ = _world;
                     if(_loc2_.checkUpgradeByName("Super Mop"))
                     {
                        _loc1_ *= 1.2;
                     }
                     _trashTarget.trashLevel -= _loc1_;
                     if(Calculate.chance(45 / _employeeLevel))
                     {
                        stamina -= Math.random() + 1;
                     }
                     if(trashTarget.trashLevel <= 0)
                     {
                        this.cleaning = false;
                        _trashTarget = null;
                        _currentDestination = null;
                        reachDestination = false;
                        if(_loc2_.checkUpgradeByName("Motivation"))
                        {
                           expAdd *= 1.2;
                        }
                        this.experience += expAdd;
                     }
                  }
               }
            }
            else if(this.body.currentLabel != "Standby")
            {
               this.body.gotoAndStop("Standby");
            }
         }
      }
      
      override internal function searchTarget() : void
      {
         if(_trashTarget == null)
         {
            _trashTarget = searchTrash();
         }
         _currentDestination = _trashTarget;
      }
      
      internal function searchTrash() : MovieClip
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc13_:* = undefined;
         var _loc14_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = _world;
         var _loc3_:* = new Array();
         var _loc4_:* = _loc2_.floorList.indexOf(_onFloor);
         var _loc5_:* = 0;
         while(_loc5_ < _loc2_.trashList.length)
         {
            _loc7_ = _loc2_.trashList[_loc5_];
            if(this.workArea == -1 || this.workArea == 0 && _loc7_.onFloor == null || _loc7_.onFloor == _loc2_.floorList[this.workArea - 1])
            {
               if(_loc7_.trashLevel > 10)
               {
                  _loc3_.push(_loc7_);
               }
            }
            _loc5_++;
         }
         var _loc6_:* = new Array();
         if(_loc3_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc7_ = _loc3_[_loc5_];
               if(_loc7_.janitorOnDuty != null)
               {
                  _loc8_ = _loc7_.janitorOnDuty;
                  if(!_loc8_.cleaning)
                  {
                     if(_onFloor == _loc7_.onFloor)
                     {
                        if(_loc8_.onFloor == _loc7_.onFloor)
                        {
                           if(Math.abs(_loc7_.x - this.x) < Math.abs(_loc7_.x - _loc8_.x))
                           {
                              _loc6_.push(_loc7_);
                           }
                        }
                        else
                        {
                           _loc6_.push(_loc7_);
                        }
                     }
                     else if(_loc8_.onFloor != _loc7_.onFloor)
                     {
                        _loc9_ = _loc2_.floorList.indexOf(_loc8_.onFloor);
                        _loc10_ = _loc2_.floorList.indexOf(_loc7_.onFloor);
                        if(Math.abs(_loc10_ - _loc4_) < Math.abs(_loc10_ - _loc9_))
                        {
                           _loc6_.push(_loc7_);
                        }
                     }
                  }
               }
               else
               {
                  _loc6_.push(_loc7_);
               }
               _loc5_++;
            }
         }
         if(_loc6_.length > 0)
         {
            _loc11_ = null;
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc12_ = _loc6_[_loc5_];
               if(_loc11_ == null)
               {
                  _loc11_ = _loc12_;
               }
               else if(_onFloor == _loc12_.onFloor)
               {
                  if(_onFloor == _loc11_.onFloor)
                  {
                     if(Math.abs(_loc12_.x - this.x) < Math.abs(_loc11_.x - this.x))
                     {
                        _loc11_ = _loc12_;
                     }
                     else if(Math.abs(_loc12_.x - this.x) == Math.abs(_loc11_.x - this.x))
                     {
                        if(Calculate.chance(50))
                        {
                           _loc11_ = _loc12_;
                        }
                     }
                  }
                  else
                  {
                     _loc11_ = _loc12_;
                  }
               }
               else if(_onFloor != _loc11_.onFloor)
               {
                  _loc13_ = _loc2_.floorList.indexOf(_loc12_.onFloor);
                  _loc14_ = _loc2_.floorList.indexOf(_loc11_.onFloor);
                  if(Math.abs(_loc13_ - _loc4_) < Math.abs(_loc14_ - _loc4_))
                  {
                     _loc11_ = _loc12_;
                  }
                  if(Math.abs(_loc13_ - _loc4_) == Math.abs(_loc14_ - _loc4_))
                  {
                     if(Calculate.chance(50))
                     {
                        _loc11_ = _loc12_;
                     }
                  }
               }
               _loc5_++;
            }
            if(_loc11_.janitorOnDuty != null)
            {
               _loc11_.janitorOnDuty.trashTarget = null;
               _loc11_.janitorOnDuty = null;
            }
            _loc1_ = _loc11_;
            _loc1_.janitorOnDuty = this;
         }
         return _loc1_;
      }
      
      override internal function lookingTargetProgress() : void
      {
         var _loc1_:* = _world;
         if(!_goHome)
         {
            if(_targetPoint == null)
            {
               if(!(_rideElevator || _rideEscalator))
               {
                  if(_trashTarget != null)
                  {
                     if(_onFloor == _trashTarget.onFloor)
                     {
                        if(transportTarget != null)
                        {
                           transportTarget = null;
                           waitingElevator = false;
                        }
                        if(_trashTarget.trashHitBody)
                        {
                           if(!theBody.hitTestObject(_trashTarget.trashHitBody))
                           {
                              if(_trashTarget.x < this.x)
                              {
                                 this.dirrection = LEFT;
                              }
                              else if(_trashTarget.x > this.x)
                              {
                                 this.dirrection = RIGHT;
                              }
                              if(!_walk)
                              {
                                 this.walk = true;
                              }
                              reachDestination = false;
                           }
                           else
                           {
                              if(_walk)
                              {
                                 this.walk = false;
                              }
                              if(!reachDestination)
                              {
                                 this.cleaning = true;
                                 reachDestination = true;
                                 expAdd = Math.round(_trashTarget.trashLevel / 5);
                              }
                           }
                        }
                     }
                     if(floorTarget != _trashTarget.onFloor)
                     {
                        floorTarget = _trashTarget.onFloor;
                     }
                  }
               }
            }
            else if(!_cleaning)
            {
               if(_trashTarget != null)
               {
                  _trashTarget.janitorOnDuty = null;
                  _trashTarget = null;
               }
               floorTarget = searchFloorTargetByPoint(_targetPoint);
               if(!(_rideElevator || _rideEscalator))
               {
                  if(floorTarget == _onFloor)
                  {
                     if(this.parent.parent == this.world)
                     {
                        if(Math.abs(this.x - targetPoint.x) > 5)
                        {
                           this.dirrection = this.x < targetPoint.x ? HumanObject.RIGHT : HumanObject.LEFT;
                           if(!_walk)
                           {
                              this.walk = true;
                           }
                        }
                        else
                        {
                           _targetPoint = null;
                        }
                     }
                  }
               }
            }
         }
      }
      
      override protected function movingWhenWalk() : void
      {
         if(!_cleaning)
         {
            super.movingWhenWalk();
         }
      }
      
      internal function set cleaning(param1:Boolean) : void
      {
         _cleaning = param1;
         if(_cleaning)
         {
            this.bodyClip.gotoAndStop("Cleaning");
         }
         else if(_walk)
         {
            this.bodyClip.gotoAndStop("Walk");
         }
         else
         {
            this.bodyClip.gotoAndStop("Standby");
         }
      }
      
      internal function get cleaning() : Boolean
      {
         return _cleaning;
      }
      
      override public function get doSomething() : Boolean
      {
         _doSomething = _cleaning || trashTarget != null;
         return _doSomething;
      }
      
      public function set trashTarget(param1:MovieClip) : void
      {
         _trashTarget = param1;
      }
      
      public function get trashTarget() : MovieClip
      {
         return _trashTarget;
      }
      
      override public function set goHome(param1:Boolean) : void
      {
         super.goHome = param1;
         if(_goHome)
         {
            if(!_cleaning)
            {
               _trashTarget = null;
            }
         }
      }
      
      override internal function checkStatusOnUpgrade(param1:VisitorEvent) : void
      {
         var _loc2_:* = _world;
         _speed = SPEED_LV[_employeeLevel - 1];
      }
      
      override public function clearAllDestination() : void
      {
         _rideEscalator = false;
         _rideElevator = false;
         _insideBooth = false;
         _cleaning = false;
         clearDestination();
      }
      
      override public function clearDestination() : void
      {
         super.clearDestination();
         if(_currentDestination != null)
         {
            _currentDestination = null;
         }
         if(_trashTarget != null)
         {
            if(!_cleaning)
            {
               _trashTarget.janitorOnDuty = null;
               _trashTarget = null;
            }
         }
      }
      
      override public function fire() : void
      {
         if(_trashTarget != null)
         {
            if(_trashTarget.janitorOnDuty == this)
            {
               _trashTarget.janitorOnDuty = null;
            }
         }
         super.fire();
      }
   }
}

