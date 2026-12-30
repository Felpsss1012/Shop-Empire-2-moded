package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class StaffElectrician extends Employee
   {
      
      public var body:MovieClip;
      
      public var hitBody:MovieClip;
      
      public const SPEED_LV:* = [2,2,3];
      
      internal var _repairing:Boolean;
      
      internal var repairTime:int;
      
      internal var repairSymbol:MovieClip;
      
      internal var repairedBooth:MovieClip;
      
      public function StaffElectrician()
      {
         super();
         bodyClip = body;
         theBody = hitBody;
         repairTime = 15;
         _repairing = false;
         _speed = 2;
         _runModifier = 1;
      }
      
      override internal function Initialize(param1:Event) : void
      {
         _speed = SPEED_LV[_employeeLevel - 1];
         super.Initialize(param1);
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         repairingProgress();
         super.tick(param1);
      }
      
      override internal function setNewBodyClip() : void
      {
         bodyClip = body;
      }
      
      internal function repairingProgress() : void
      {
         var theWorld:* = undefined;
         var chanceRepair:* = undefined;
         var eClip:* = undefined;
         var pExit:* = undefined;
         try
         {
            theWorld = _world;
            if(_repairing && repairedBooth != null)
            {
               if(repairTime > 0)
               {
                  if(!recovery)
                  {
                     chanceRepair = (35 + 20 * _employeeLevel) * (Math.max(stamina,10) / 100);
                     if(theWorld.checkUpgradeByName("Fine Battery"))
                     {
                        chanceRepair *= 1.2;
                     }
                     if(Calculate.chance(chanceRepair))
                     {
                        var _loc3_:int = int(repairTime - 1);
                        repairTime = _loc3_;
                     }
                     if(Calculate.chance(60 / _employeeLevel))
                     {
                        stamina -= Math.random() + 0.5;
                     }
                  }
               }
               else if(repairedBooth.body != null)
               {
                  _repairing = false;
                  repairedBooth.boothBroken = 0;
                  if((repairedBooth is BoothCafe || repairedBooth is FacilityATM) && Boolean(repairedBooth.boothOpen))
                  {
                     exitBooth(repairedBooth);
                  }
                  else
                  {
                     eClip = repairedBooth.body.enterance;
                     pExit = theWorld.globalToLocal(eClip.parent.localToGlobal(new Point(eClip.x,eClip.y)));
                     this.x = pExit.x;
                     this.y = pExit.y;
                     repairedBooth.addEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
                     repairedBooth.openTheDoor();
                  }
               }
            }
         }
         catch(e:Error)
         {
            trace("------------Error-------------");
            trace(_repairing);
            trace(repairTime);
            trace(_currentDestination);
            trace(_currentDestination.body.enterance);
         }
      }
      
      override internal function searchTarget() : void
      {
         if(_currentDestination == null)
         {
            if(!(_rideElevator || _rideEscalator || _repairing || _insideBooth))
            {
               _currentDestination = searchBrokenBooth();
            }
         }
      }
      
      internal function searchBrokenBooth() : MovieClip
      {
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc13_:* = undefined;
         var _loc14_:* = undefined;
         var _loc15_:* = undefined;
         var _loc16_:* = undefined;
         var _loc17_:* = undefined;
         var _loc18_:* = undefined;
         var _loc19_:* = undefined;
         var _loc20_:* = undefined;
         var _loc21_:* = undefined;
         var _loc22_:* = undefined;
         var _loc23_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = _world;
         var _loc3_:* = _loc2_.boothList.concat(_loc2_.atmList);
         var _loc4_:* = new Array();
         var _loc5_:* = _loc2_.floorList.indexOf(_onFloor);
         var _loc6_:* = _loc2_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
         var _loc7_:* = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc9_ = _loc3_[_loc7_];
            if(this.workArea == -1 || this.workArea == 0 && _loc9_.onFloor == null || _loc9_.onFloor == _loc2_.floorList[this.workArea - 1])
            {
               if(_loc9_.needToRepair())
               {
                  _loc4_.push(_loc9_);
               }
            }
            _loc7_++;
         }
         var _loc8_:* = new Array();
         if(_loc4_.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc9_ = _loc4_[_loc7_];
               if(_loc9_.body == null)
               {
                  _loc8_ = [];
                  break;
               }
               if(_loc9_.technicianDuty != null)
               {
                  _loc10_ = _loc9_.technicianDuty;
                  if(!_loc10_.insideBooth)
                  {
                     if(_onFloor == _loc9_.onFloor)
                     {
                        if(_loc10_.onFloor == _loc9_.onFloor)
                        {
                           _loc11_ = _loc9_.body.enterance;
                           _loc12_ = _loc2_.globalToLocal(_loc11_.parent.localToGlobal(new Point(_loc11_.x,_loc11_.y)));
                           _loc13_ = _loc2_.globalToLocal(_loc10_.parent.localToGlobal(new Point(_loc10_.x,_loc10_.y)));
                           if(Math.abs(_loc12_.x - _loc6_.x) < Math.abs(_loc12_.x - _loc10_.x))
                           {
                              _loc8_.push(_loc9_);
                           }
                        }
                        else
                        {
                           _loc8_.push(_loc9_);
                        }
                     }
                     else if(_loc10_.onFloor != _loc9_.onFloor)
                     {
                        _loc14_ = _loc2_.floorList.indexOf(_loc10_.onFloor);
                        _loc15_ = _loc2_.floorList.indexOf(_loc9_.onFloor);
                        if(Math.abs(_loc15_ - _loc5_) < Math.abs(_loc15_ - _loc14_))
                        {
                           _loc8_.push(_loc9_);
                        }
                     }
                  }
               }
               else
               {
                  _loc8_.push(_loc9_);
               }
               _loc7_++;
            }
         }
         if(_loc8_.length > 0)
         {
            _loc16_ = null;
            _loc7_ = 0;
            while(_loc7_ < _loc8_.length)
            {
               _loc17_ = _loc8_[_loc7_];
               if(_loc16_ == null)
               {
                  _loc16_ = _loc17_;
               }
               else if(_onFloor == _loc17_.onFloor)
               {
                  if(_onFloor == _loc16_.onFloor)
                  {
                     _loc18_ = _loc17_.body.enterance;
                     _loc19_ = _loc16_.body.enterance;
                     _loc20_ = _loc2_.globalToLocal(_loc18_.parent.localToGlobal(new Point(_loc18_.x,_loc18_.y)));
                     _loc21_ = _loc2_.globalToLocal(_loc19_.parent.localToGlobal(new Point(_loc19_.x,_loc19_.y)));
                     if(Math.abs(_loc20_.x - this.x) < Math.abs(_loc21_.y - this.x))
                     {
                        _loc16_ = _loc17_;
                     }
                     else if(Math.abs(_loc20_.x - this.x) == Math.abs(_loc21_.y - this.x))
                     {
                        if(Calculate.chance(50))
                        {
                           _loc16_ = _loc17_;
                        }
                     }
                  }
                  else
                  {
                     _loc16_ = _loc17_;
                  }
               }
               else if(_onFloor != _loc16_.onFloor)
               {
                  _loc22_ = _loc2_.floorList.indexOf(_loc17_.onFloor);
                  _loc23_ = _loc2_.floorList.indexOf(_loc16_.onFloor);
                  if(Math.abs(_loc22_ - _loc5_) < Math.abs(_loc23_ - _loc5_))
                  {
                     _loc16_ = _loc17_;
                  }
                  if(Math.abs(_loc22_ - _loc5_) == Math.abs(_loc23_ - _loc5_))
                  {
                     if(Calculate.chance(50))
                     {
                        _loc16_ = _loc17_;
                     }
                  }
               }
               _loc7_++;
            }
            if(_loc16_.technicianDuty != null)
            {
               _loc16_.technicianDuty.currentDestination = null;
               _loc16_.technicianDuty = null;
            }
            _loc1_ = _loc16_;
            _loc1_.technicianDuty = this;
         }
         return _loc1_;
      }
      
      override internal function lookingTargetProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = _world;
         if(!_goHome)
         {
            if(_targetPoint == null)
            {
               if(!(_rideElevator || _rideEscalator))
               {
                  if(_currentDestination != null)
                  {
                     if(_onFloor == _currentDestination.onFloor)
                     {
                        if(transportTarget != null)
                        {
                           transportTarget = null;
                           waitingElevator = false;
                        }
                        if(_currentDestination.body)
                        {
                           if(_currentDestination.body.enterance)
                           {
                              if(!_insideBooth)
                              {
                                 if(!theBody.hitTestObject(_currentDestination.body.enterance))
                                 {
                                    _loc2_ = _loc1_.globalToLocal(_currentDestination.body.localToGlobal(new Point(_currentDestination.body.enterance.x,_currentDestination.body.enterance.y)));
                                    if(_loc2_.x < this.x)
                                    {
                                       this.dirrection = LEFT;
                                    }
                                    else if(_loc2_.x > this.x)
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
                                       beginEnterBooth();
                                       reachDestination = true;
                                    }
                                 }
                              }
                              else if(!this.visible)
                              {
                                 _loc3_ = _currentDestination.body.enterance;
                                 _loc4_ = this.parent.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
                                 this.x = _loc4_.x;
                                 this.y = _loc4_.y;
                              }
                           }
                        }
                     }
                     if(floorTarget != _currentDestination.onFloor)
                     {
                        floorTarget = _currentDestination.onFloor;
                     }
                  }
               }
            }
            else if(!(_repairing || _insideBooth))
            {
               if(_currentDestination != null)
               {
                  _currentDestination.technicianDuty = null;
                  _currentDestination = null;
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
         else if(!(_repairing || _insideBooth))
         {
            if(_currentDestination != null)
            {
               _currentDestination.techincianDuty = null;
               _currentDestination = null;
            }
         }
         if(_currentDestination == null || _rideElevator || _rideEscalator)
         {
            reachDestination = false;
         }
      }
      
      override public function fire() : void
      {
         if(_currentDestination != null)
         {
            if(_currentDestination.techincianDuty == this)
            {
               _currentDestination.techincianDuty = null;
            }
         }
         super.fire();
      }
      
      internal function checkOpenCloseCafeOrAtm(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(_insideBooth)
         {
            _loc2_ = _world;
            if(_currentDestination is BoothCafe || _currentDestination is FacilityATM)
            {
               if(_currentDestination.boothOpen)
               {
                  if(!this.visible)
                  {
                     _loc3_ = _currentDestination.extraContainer.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
                     this.x = _loc3_.x;
                     this.y = _loc3_.y;
                     _currentDestination.extraContainer.addChild(this);
                     this.visible = true;
                  }
               }
               else
               {
                  if(this.visible)
                  {
                     _loc4_ = _loc2_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
                     this.x = _loc4_.x;
                     this.y = _loc4_.y;
                     _loc2_.containerVisitor[_loc2_.floorList.indexOf(_onFloor) + 1].addChild(this);
                     this.visible = false;
                  }
                  removeEventListener(Event.ENTER_FRAME,checkOnCafeOrAtm);
               }
            }
         }
      }
      
      internal function checkOnCafeOrAtm(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(_repairing)
         {
            _loc2_ = _world;
            if(repairTime > 0)
            {
               if(repairedBooth is BoothCafe || repairedBooth is FacilityATM)
               {
                  _loc3_ = repairedBooth.body.enterance;
                  _loc4_ = 0;
                  while(_loc4_ < _loc2_.gameSpeed)
                  {
                     if(Math.abs(this.x - _loc3_.x) > 3)
                     {
                        if(this.x < _loc3_.x)
                        {
                           this.dirrection = RIGHT;
                        }
                        else if(this.x > _loc3_.x)
                        {
                           this.dirrection = LEFT;
                        }
                        if(this.body.currentLabel != "Walk")
                        {
                           this.body.gotoAndStop("Walk");
                        }
                        repairTime = 15 + (repairedBooth.boothLevel - 1) * 2;
                     }
                     else if(this.body.currentLabel != "Standby")
                     {
                        this.body.gotoAndStop("Standby");
                        removeEventListener(Event.ENTER_FRAME,checkOnCafeOrAtm);
                        break;
                     }
                     if(this.body.currentLabel == "Walk")
                     {
                        this.x += this.scaleX * _speed;
                     }
                     _loc4_++;
                  }
               }
            }
         }
      }
      
      override internal function beginEnterBooth() : void
      {
         _currentDestination.addEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
         _currentDestination.openTheDoor();
      }
      
      internal function EnterTheBooth(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         enterBooth(_loc2_);
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
         _loc2_.closeTheDoor();
      }
      
      override internal function checkStatusOnUpgrade(param1:VisitorEvent) : void
      {
         var _loc2_:* = _world;
         _speed = SPEED_LV[_employeeLevel - 1];
      }
      
      internal function ExitTheBooth(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         exitBooth(_loc2_);
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
         _loc2_.closeTheDoor();
      }
      
      internal function exitBooth(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         removeEventListener(Event.ENTER_FRAME,checkOpenCloseCafeOrAtm);
         var _loc2_:* = _world;
         this.visible = true;
         this.walk = true;
         if(param1 is BoothCafe || param1 is FacilityATM)
         {
            if(param1.boothOpen)
            {
               _loc4_ = _loc2_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
               this.x = _loc4_.x;
               this.y = _loc4_.y;
               _loc2_.containerVisitor[_loc2_.floorList.indexOf(_onFloor) + 1].addChild(this);
            }
         }
         var _loc3_:* = 5 + param1.boothLevel * 5;
         if(_loc2_.checkUpgradeByName("Motivation"))
         {
            _loc3_ *= 1.2;
         }
         this.experience += _loc3_;
         if(repairSymbol != null)
         {
            if(repairSymbol.parent != null)
            {
               repairSymbol.parent.removeChild(repairSymbol);
            }
            repairSymbol = null;
         }
         _insideBooth = false;
         if(repairedBooth != null)
         {
            repairedBooth.technicianDuty = null;
            repairedBooth = null;
         }
         currentDestination = null;
      }
      
      override internal function dialogBoxRemoved(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(repairSymbol == null)
         {
            super.dialogBoxRemoved(param1);
         }
         else if(_loc2_ == repairSymbol)
         {
            super.dialogBoxRemoved(param1);
         }
         else
         {
            _dialogBox = null;
            repairSymbol.relation = this;
            _loc3_ = _world;
            _loc3_.addDialogBox(repairSymbol);
            _loc2_.removeEventListener(Event.REMOVED_FROM_STAGE,dialogBoxRemoved);
         }
      }
      
      override internal function checkCurrentCondition(param1:VisitorEvent) : void
      {
         var _loc2_:* = undefined;
         if(recovery)
         {
            if(tiredSymbol == null)
            {
               if(_dialogBox == null || _dialogBox == lvUpSymbol || _dialogBox == repairSymbol)
               {
                  tiredSymbol = new legenddialoguebox();
                  tiredSymbol.iconClip = new LegendTired();
                  tiredSymbol.relation = this;
                  _loc2_ = _world;
                  _loc2_.addDialogBox(tiredSymbol);
               }
            }
         }
         else if(tiredSymbol != null)
         {
            tiredSymbol.parent.removeChild(tiredSymbol);
            tiredSymbol = null;
         }
      }
      
      internal function enterBooth(param1:MovieClip) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(!_goHome)
         {
            if(!(param1 is BoothCafe || param1 is FacilityATM))
            {
               this.visible = false;
            }
            else if(!param1.boothOpen)
            {
               this.visible = false;
            }
            repairedBooth = param1;
            _insideBooth = true;
            _repairing = true;
            repairSymbol = new legenddialoguebox();
            repairSymbol.iconClip = new legendunderconstruction();
            if(lvUpSymbol != null && lvUpSymbol.parent != null)
            {
               lvUpSymbol.parent.removeChild(lvUpSymbol);
            }
            if(_dialogBox == null)
            {
               repairSymbol.relation = this;
               _loc2_ = _world;
               _loc2_.addDialogBox(repairSymbol);
            }
            repairTime = 15 + (param1.boothLevel - 1) * 3;
            if(param1 is BoothCafe || param1 is FacilityATM)
            {
               if(param1.boothOpen)
               {
                  _loc3_ = param1.extraContainer.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
                  this.x = _loc3_.x;
                  this.y = _loc3_.y;
                  param1.extraContainer.addChild(this);
                  addEventListener(Event.ENTER_FRAME,checkOnCafeOrAtm);
               }
               addEventListener(Event.ENTER_FRAME,checkOpenCloseCafeOrAtm);
            }
            dispatchEvent(new VisitorEvent(VisitorEvent.ENTER_BOOTH,param1));
         }
      }
      
      internal function get repairing() : Boolean
      {
         return _repairing;
      }
      
      override public function get doSomething() : Boolean
      {
         _doSomething = _repairing || _insideBooth;
         return _doSomething;
      }
      
      override public function clearAllDestination() : void
      {
         _rideEscalator = false;
         _rideElevator = false;
         _insideBooth = false;
         _repairing = false;
         clearDestination();
      }
      
      override public function clearDestination() : void
      {
         super.clearDestination();
         if(!_insideBooth)
         {
            if(_currentDestination != null)
            {
               _currentDestination.technicianDuty = null;
               _currentDestination = null;
            }
         }
      }
   }
}

