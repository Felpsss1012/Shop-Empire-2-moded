package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import greensock.TweenLite;
   
   public class StaffSecurity extends Employee
   {
      
      public var body:MovieClip;
      
      public var hitBody:MovieClip;
      
      public var sight:MovieClip;
      
      public const SPEED_LV:Array = [2,2,3];
      
      internal const RUN_MOD_LV:Array = [3,4,5];
      
      internal var _banditLocked:Array = new Array();
      
      internal var _banditCapturedFromBooth:Array = new Array();
      
      internal var _action:Boolean;
      
      internal var _examine:Boolean;
      
      internal var _villainDetected:MovieClip;
      
      internal var examineCtr:int;
      
      internal var actionTime:uint;
      
      internal var banditCaptured:MovieClip;
      
      internal var dashTimer:Number;
      
      internal var justHired:Boolean;
      
      public function StaffSecurity()
      {
         super();
         bodyClip = body;
         theBody = hitBody;
         _speed = 2;
         _runModifier = 2;
         _action = false;
         _examine = false;
         justHired = true;
         dashTimer = 0;
         this.sight.visible = false;
         banditCaptured = null;
         actionTime = 0;
         addEventListener(VisitorEvent.BECOMES_ENTER_ELEVATOR,CheckWhenEnterElevator);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = _world;
         _speed = SPEED_LV[_employeeLevel - 1];
         _runModifier = RUN_MOD_LV[_employeeLevel - 1];
         _loc2_.addEventListener(BoothEvent.ALARM_TRIGGERED,checkAlarmTrigger);
         if(_loc2_.alarmTrigger)
         {
            if(!_goHome)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.banditList.length)
               {
                  _loc4_ = _loc2_.banditList[_loc3_];
                  if(_banditLocked.indexOf(_loc4_) < 0)
                  {
                     _banditLocked.push(_loc4_);
                  }
                  _loc3_++;
               }
            }
         }
         super.Initialize(param1);
         addEventListener(Event.ENTER_FRAME,dashCheck);
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         searchVillainProgress();
         chaseProgress();
         examineProgress();
         dashProgress();
         super.tick(param1);
         if(justHired)
         {
            justHired = false;
         }
      }
      
      internal function dashProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:* = _world;
         if(!(_rideElevator || _examine || _goHome))
         {
            if(_banditLocked.length > 0)
            {
               _loc2_ = searchNearestBandit();
               if(_loc2_ != null)
               {
                  if(_loc2_.securityChase.indexOf(this) >= 0)
                  {
                     if(_loc1_.checkUpgradeByName("Super Shoes"))
                     {
                        if(dashTimer <= 0)
                        {
                           if(Calculate.chance(stamina / 100 * 60))
                           {
                              dashTimer = 60;
                           }
                        }
                     }
                  }
                  else
                  {
                     dashTimer = 0;
                  }
               }
               else
               {
                  dashTimer = 0;
               }
            }
            else
            {
               dashTimer = 0;
            }
         }
         else
         {
            dashTimer = 0;
         }
      }
      
      internal function dashCheck(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(_walk && _running)
         {
            if(dashTimer > 0)
            {
               var _loc8_:Number = dashTimer - 1;
               dashTimer = _loc8_;
               _loc2_ = new MovieClip();
               if(this.body)
               {
                  _loc4_ = Utility.crop(this.body,-12,-30,24,30);
                  _loc5_ = localToGlobal(new Point(-1,0)).x;
                  _loc6_ = localToGlobal(new Point(1,0)).x;
                  _loc4_.x = -12;
                  _loc4_.y = -30;
                  _loc2_.addChild(_loc4_);
               }
               _loc2_.alpha = 0.9;
               _loc2_.x = this.x;
               _loc2_.y = this.y;
               _loc2_.scaleX = this.scaleX;
               _loc3_ = this.parent.getChildIndex(this);
               this.parent.addChildAt(_loc2_,_loc3_);
               TweenLite.to(_loc2_,0.5,{
                  "alpha":0,
                  "onComplete":_loc2_.parent.removeChild,
                  "onCompleteParams":[_loc2_]
               });
            }
         }
         if(banditLocked.length <= 0 || stamina <= 0)
         {
            dashTimer = 0;
         }
      }
      
      override internal function checkStamina() : void
      {
         var _loc1_:* = _world;
         if(!_loc1_.checkUpgradeByName("Segway"))
         {
            super.checkStamina();
         }
         else if(!recovery)
         {
            if(!_walk)
            {
               if(!doSomething)
               {
                  stamina += Math.random() * 0.5;
               }
            }
         }
         else if(Calculate.chance(30 + 20 * _employeeLevel))
         {
            stamina += Math.random() * 3 + 5;
         }
         if(!_inHome)
         {
            if(_action)
            {
               stamina -= Math.random() * 2 / (_employeeLevel * 3);
            }
            if(_walk && _running && dashTimer > 0)
            {
               stamina -= Math.random() * 2 / (_employeeLevel * 1.5);
            }
         }
      }
      
      override internal function setNewBodyClip() : void
      {
         bodyClip = body;
      }
      
      override internal function checkStatusOnUpgrade(param1:VisitorEvent) : void
      {
         var _loc2_:* = _world;
         _speed = SPEED_LV[_employeeLevel - 1];
         _runModifier = RUN_MOD_LV[_employeeLevel - 1];
      }
      
      internal function CheckWhenEnterElevator(param1:VisitorEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc2_:* = param1.booth;
         _loc3_ = new Array();
         var _loc4_:* = 0;
         while(_loc4_ < _loc2_.visitorList.length)
         {
            _loc5_ = _loc2_.visitorList[_loc4_];
            if(_loc5_.parent != null)
            {
               if(_loc5_ as Bandit)
               {
                  _loc3_.push(_loc5_);
               }
            }
            _loc4_++;
         }
         if(_loc3_.length > 0)
         {
            waitingElevator = false;
            transportTarget = null;
            doAction(1);
            _loc6_ = 1;
            _loc7_ = _world;
            if(_loc7_.checkUpgradeByName("Motivation"))
            {
               _loc6_ = 1.2;
            }
            _loc8_ = 0;
            while(_loc3_.length > 0)
            {
               _loc5_ = _loc3_.pop();
               _loc2_.removeVisitor(_loc5_);
               _loc5_.arrested = true;
               _loc8_ += _loc5_.experienceCarrier;
            }
            this.experience += _loc8_ * _loc6_;
         }
      }
      
      internal function searchVillainProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(!(_rideElevator || _examine) && _villainDetected == null)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.visitorVillainList.length)
            {
               _loc3_ = _loc1_.visitorVillainList[_loc2_];
               if(Boolean(_loc3_.throwingTrash) && !_loc3_.captured)
               {
                  if(_loc3_.theBody.hitTestObject(this.sight))
                  {
                     _villainDetected = _loc3_;
                     break;
                  }
               }
               _loc2_++;
            }
         }
      }
      
      internal function examineProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = _world;
         if(_examine)
         {
            if(examineCtr in _currentDestination.banditInside)
            {
               if(banditCaptured != null)
               {
                  _loc2_ = _currentDestination.banditInside.indexOf(banditCaptured);
                  if(_loc2_ >= 0)
                  {
                     _banditCapturedFromBooth.push(banditCaptured);
                     _currentDestination.banditInside.splice(_loc2_,1);
                  }
                  banditCaptured = null;
               }
               else if(Calculate.chance(20 * _employeeLevel))
               {
                  _banditCapturedFromBooth.push(_currentDestination.banditInside[examineCtr]);
                  _currentDestination.banditInside.splice(examineCtr,1);
               }
               else
               {
                  var _loc6_:int = int(examineCtr + 1);
                  examineCtr = _loc6_;
               }
            }
            else if(_currentDestination.body != null)
            {
               _loc3_ = _currentDestination.body.enterance;
               _loc4_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               this.x = _loc4_.x;
               this.y = _loc4_.y;
               _currentDestination.addEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
               _currentDestination.openTheDoor();
               _examine = false;
            }
         }
      }
      
      internal function checkAlarmTrigger(param1:BoothEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(!_goHome)
         {
            _loc2_ = _world;
            _loc3_ = 0;
            while(_loc3_ < _loc2_.banditList.length)
            {
               _loc4_ = _loc2_.banditList[_loc3_];
               if(_banditLocked.indexOf(_loc4_) < 0)
               {
                  _banditLocked.push(_loc4_);
               }
               _loc3_++;
            }
         }
      }
      
      internal function chaseProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = _world;
         if(!(_rideElevator || _examine))
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.banditList.length)
            {
               _loc3_ = _loc1_.banditList[_loc2_];
               if(!(Boolean(_loc3_.hiding) || Boolean(_loc3_.insideBooth) || Boolean(_loc3_.arrested) || Boolean(_loc3_.rideElevator)))
               {
                  _loc4_ = _banditLocked.indexOf(_loc3_);
                  if(_loc4_ < 0)
                  {
                     if(_loc3_.theBody.hitTestObject(this.sight))
                     {
                        if(dialogBox == null)
                        {
                           _loc5_ = new legenddialoguebox();
                           _loc5_.iconClip = new legendbanditdetected();
                           _loc5_.relation = this;
                           _loc5_.delay = 7;
                           _loc1_.addDialogBox(_loc5_);
                        }
                        _banditLocked.push(_loc3_);
                     }
                  }
               }
               _loc2_++;
            }
         }
      }
      
      override internal function lookingTargetProgress() : void
      {
         if(!_action)
         {
            lookingBanditProgress();
            lookingVillainProgress();
            checkCollitionBandit();
            if(_targetPoint != null)
            {
               if(!doSomething)
               {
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
      }
      
      internal function checkCollitionBandit() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(!justHired)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.banditList.length)
            {
               _loc3_ = _loc1_.banditList[_loc2_];
               if(!_loc3_.arrested && !_loc3_.hiding && !_loc3_.insideBooth)
               {
                  if(_rideElevator == _loc3_.rideElevator)
                  {
                     if(!_action && Boolean(_loc3_.theBody.hitTestObject(this.theBody)))
                     {
                        catchTheBandit(_loc3_);
                        break;
                     }
                  }
               }
               _loc2_++;
            }
         }
      }
      
      internal function lookingVillainProgress() : void
      {
         if(_villainDetected != null)
         {
            if(Boolean(_villainDetected.captured) || !_villainDetected.insideMall())
            {
               _villainDetected = null;
            }
         }
         if(_villainDetected != null)
         {
            if(!_villainDetected.insideBooth)
            {
               if(!(Boolean(_villainDetected.rideElevator) || Boolean(_villainDetected.rideEscalator)))
               {
                  if(_villainDetected.onFloor == _onFloor)
                  {
                     floorTarget = _villainDetected.onFloor;
                     if(!(_rideEscalator || _rideElevator))
                     {
                        if(transportTarget != null)
                        {
                           transportTarget = null;
                           waitingElevator = false;
                        }
                        if(!this.theBody.hitTestObject(_villainDetected.theBody))
                        {
                           if(_villainDetected.x < this.x)
                           {
                              this.dirrection = LEFT;
                           }
                           else if(_villainDetected.x > this.x)
                           {
                              this.dirrection = RIGHT;
                           }
                           if(!_walk)
                           {
                              this.walk = true;
                           }
                        }
                        else
                        {
                           catchTheVillain(_villainDetected);
                        }
                     }
                  }
                  else
                  {
                     _villainDetected = null;
                  }
               }
               else
               {
                  _villainDetected = null;
               }
            }
            else
            {
               _villainDetected = null;
            }
         }
      }
      
      internal function lookingBanditProgress() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         checkBanditIsOutRange();
         checkBanditInSameElevator();
         if(!(_rideElevator || _examine))
         {
            if(_banditLocked.length > 0)
            {
               _loc1_ = searchNearestBandit();
               if(_loc1_ != null)
               {
                  if(!(Boolean(_loc1_.rideElevator) || Boolean(_loc1_.rideEscalator)))
                  {
                     floorTarget = _loc1_.onFloor;
                     if(_loc1_.onFloor == _onFloor)
                     {
                        if(!_rideEscalator)
                        {
                           if(!_loc1_.insideBooth)
                           {
                              if(!this.theBody.hitTestObject(_loc1_.theBody))
                              {
                                 if(_loc1_.x < this.x)
                                 {
                                    this.dirrection = LEFT;
                                 }
                                 else if(_loc1_.x > this.x)
                                 {
                                    this.dirrection = RIGHT;
                                 }
                                 if(!_walk)
                                 {
                                    this.walk = true;
                                 }
                              }
                              else
                              {
                                 catchTheBandit(_loc1_);
                              }
                           }
                           else if(_loc1_.currentDestination.body != null)
                           {
                              _loc2_ = _loc1_.currentDestination.body.enterance;
                              if(!this.theBody.hitTestObject(_loc2_))
                              {
                                 _loc3_ = _world;
                                 _loc4_ = _loc3_.globalToLocal(_loc2_.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y)));
                                 if(_loc4_.x < this.x)
                                 {
                                    this.dirrection = LEFT;
                                 }
                                 else if(_loc4_.x > this.x)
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
                                    banditCaptured = _loc1_;
                                    _currentDestination = _loc1_.currentDestination;
                                    beginEnterBooth();
                                    reachDestination = true;
                                 }
                              }
                           }
                           if(transportTarget != null)
                           {
                              waitingElevator = false;
                              transportTarget = null;
                           }
                        }
                     }
                  }
                  else
                  {
                     if(_loc1_.rideEscalator)
                     {
                        if(!this.theBody.hitTestObject(_loc1_.theBody))
                        {
                           if(_rideEscalator && _loc1_.transportTarget == transportTarget)
                           {
                              if(_loc1_.x < this.x)
                              {
                                 this.scaleX = -1;
                              }
                              else if(_loc1_.x > this.x)
                              {
                                 this.scaleX = 1;
                              }
                              if(!_walk)
                              {
                                 this.walk = true;
                              }
                           }
                        }
                        else
                        {
                           catchTheBandit(_loc1_);
                        }
                     }
                     if(transportTarget != _loc1_.transportTarget)
                     {
                        _loc5_ = checkLegalTransport(_loc1_.transportTarget);
                        if(_loc5_ != null)
                        {
                           waitingElevator = false;
                           transportTarget = _loc5_;
                        }
                     }
                  }
               }
            }
         }
      }
      
      internal function checkBanditInSameElevator() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(transportTarget != null && transportTarget is FacilityElevator)
         {
            if(_rideElevator)
            {
               _loc1_ = new Array();
               _loc2_ = 0;
               while(_loc2_ < transportTarget.visitorList)
               {
                  _loc6_ = transportTarget.visitorList[_loc2_];
                  if(_loc6_ as Bandit)
                  {
                     _loc1_.push(_loc6_);
                  }
                  _loc2_++;
               }
               if(_loc1_.length > 0)
               {
                  doAction(1);
               }
               _loc3_ = 1;
               _loc4_ = _world;
               if(_loc4_.checkUpgradeByName("Motivation"))
               {
                  _loc3_ = 1.2;
               }
               _loc5_ = 0;
               while(_loc1_.length > 0)
               {
                  _loc6_ = _loc1_.pop();
                  _loc6_.arrested = true;
                  transportTarget.removeVisitor(_loc6_);
                  _loc5_ += _loc6_.experienceCarrier;
               }
               this.experience += _loc5_;
            }
         }
      }
      
      internal function checkBanditIsOutRange() : void
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = new Array();
         var _loc3_:* = new Array();
         var _loc4_:* = new Array();
         var _loc5_:* = 0;
         while(_loc5_ < _banditLocked.length)
         {
            _loc6_ = _banditLocked[_loc5_];
            if(_loc6_.parent == null || _loc1_.banditList.indexOf(_loc6_) < 0)
            {
               _loc3_.push(_loc6_);
            }
            else
            {
               if(!_loc1_.alarmTrigger)
               {
                  _loc7_ = _loc1_.globalToLocal(_loc6_.parent.localToGlobal(new Point(_loc6_.x,_loc6_.y)));
                  _loc8_ = _loc1_.floorList.indexOf(_loc6_);
                  _loc9_ = _loc1_.floorList.indexOf(this);
                  _loc10_ = Math.abs(_loc8_ - _loc9_);
                  _loc11_ = Math.max(Math.abs(_loc7_.x - this.x) - _loc10_ * 50);
                  if(_loc10_ > 1 || _loc11_ >= this.sight.width * 2)
                  {
                     _loc2_.push(_loc6_);
                  }
               }
               if(_loc6_.arrested)
               {
                  _loc4_.push(_loc6_);
               }
            }
            _loc5_++;
         }
         while(_loc3_.length > 0)
         {
            _loc6_ = _loc3_.pop();
            _loc12_ = _banditLocked.indexOf(_loc6_);
            if(_loc12_ >= 0)
            {
               _banditLocked.splice(_loc12_,1);
            }
         }
         while(_loc2_.length > 0)
         {
            _loc6_ = _loc2_.pop();
            _loc12_ = _banditLocked.indexOf(_loc6_);
            if(_loc12_ >= 0)
            {
               _banditLocked.splice(_loc12_,1);
            }
         }
         while(_loc4_.length > 0)
         {
            _loc6_ = _loc4_.pop();
            _loc12_ = _banditLocked.indexOf(_loc6_);
            if(_loc12_ >= 0)
            {
               _banditLocked.splice(_loc12_,1);
            }
         }
      }
      
      override internal function beginEnterBooth() : void
      {
         _insideBooth = true;
         _currentDestination.addEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
         _currentDestination.openTheDoor();
      }
      
      internal function catchTheVillain(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         doAction(5);
         param1.captured = true;
         param1.securityOnDuty = this;
         var _loc2_:* = _world;
         if(_loc2_.checkUpgradeByName("Motivation"))
         {
            this.experience += 9;
         }
         else
         {
            this.experience += 6;
         }
         var _loc3_:* = this.parent;
         if(param1.parent == _loc3_)
         {
            _loc4_ = _loc3_.getChildIndex(this);
            _loc3_.addChildAt(param1,_loc4_);
         }
         _villainDetected = null;
      }
      
      internal function catchTheBandit(param1:MovieClip) : void
      {
         var _loc6_:* = undefined;
         doAction(1);
         param1.arrested = true;
         var _loc2_:* = 1;
         var _loc3_:* = _world;
         if(_loc3_.checkUpgradeByName("Motivation"))
         {
            _loc2_ = 1.4;
         }
         this.experience += param1.experienceCarrier * _loc2_;
         var _loc4_:* = this.parent;
         if(param1.parent == _loc4_)
         {
            _loc6_ = _loc4_.getChildIndex(this);
            _loc4_.addChildAt(param1,_loc6_);
         }
         var _loc5_:* = _banditLocked.indexOf(param1);
         if(_loc5_ >= 0)
         {
            _banditLocked.splice(_loc5_,1);
         }
      }
      
      internal function checkLegalTransport(param1:MovieClip) : MovieClip
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = null;
         var _loc4_:* = false;
         var _loc5_:* = _loc2_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
         if(param1 is FacilityElevator)
         {
            _loc6_ = 0;
            while(_loc6_ < param1.roomList.length)
            {
               _loc7_ = _loc2_.globalToLocal(param1.roomList[_loc6_].parent.localToGlobal(new Point(param1.roomList[_loc6_].x,param1.roomList[_loc6_].y)));
               if(_loc7_.y == _loc5_.y)
               {
                  elevatorRoomTarget = param1.roomList[_loc6_];
                  _loc4_ = true;
                  break;
               }
               _loc6_++;
            }
         }
         else if(param1 is FacilityEscalator)
         {
            _loc8_ = param1.lowerPosition;
            _loc9_ = _loc2_.globalToLocal(_loc8_.parent.localToGlobal(new Point(_loc8_.x,_loc8_.y)));
            _loc10_ = param1.upperPosition;
            _loc11_ = _loc2_.globalToLocal(_loc10_.parent.localToGlobal(new Point(_loc10_.x,_loc10_.y)));
            if(_loc9_.y == _loc5_.y || _loc11_.y == _loc5_.y)
            {
               _loc4_ = true;
            }
         }
         if(_loc4_)
         {
            _loc3_ = param1;
         }
         return _loc3_;
      }
      
      internal function searchNearestBandit() : MovieClip
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = _loc1_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
         var _loc5_:* = _loc1_.floorList.indexOf(_onFloor);
         var _loc6_:* = 0;
         while(_loc6_ < _banditLocked.length)
         {
            _loc7_ = _banditLocked[_loc6_];
            if(_loc7_.parent != null)
            {
               if(_loc3_ == null)
               {
                  _loc3_ = _loc7_;
               }
               else if(_loc3_.onFloor == _onFloor)
               {
                  _loc8_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
                  _loc9_ = _loc1_.globalToLocal(_loc7_.parent.localToGlobal(new Point(_loc7_.x,_loc7_.y)));
                  if(_loc3_.theBody.hitTestObject(this.sight))
                  {
                     if(_loc7_.theBody.hitTestObject(this.sight))
                     {
                        if(Math.abs(_loc4_.x - _loc8_.x) > Math.abs(_loc4_.x - _loc9_.x))
                        {
                           _loc3_ = _loc7_;
                        }
                     }
                  }
                  else if(_loc7_.theBody.hitTestObject(this.sight))
                  {
                     _loc3_ = _loc7_;
                  }
                  else if(Math.abs(_loc4_.x - _loc8_.x) > Math.abs(_loc4_.x - _loc9_.x))
                  {
                     _loc3_ = _loc7_;
                  }
               }
               else if(_loc7_.onFloor == _onFloor)
               {
                  _loc3_ = _loc7_;
               }
               else
               {
                  _loc10_ = _loc1_.floorList.indexOf(_loc10_);
                  _loc11_ = _loc1_.floorList.indexOf(_loc11_);
                  if(Math.abs(_loc11_ - _loc5_) > Math.abs(_loc10_ - _loc5_))
                  {
                     _loc3_ = _loc7_;
                  }
               }
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      override internal function checkIdleExp() : void
      {
         if(!_goHome)
         {
            if(_running && _walk)
            {
               if(dashTimer > 0)
               {
                  idleCtr += 3;
               }
               else
               {
                  idleCtr += 2;
               }
            }
            else
            {
               var _loc2_:Number = idleCtr + 1;
               idleCtr = _loc2_;
            }
            if(idleCtr >= EXP_GAIN_IDLE)
            {
               ++this.experience;
               idleCtr -= EXP_GAIN_IDLE;
            }
         }
      }
      
      override protected function movingWhenWalk() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = _world;
         if(!recovery)
         {
            _running = _banditLocked.length > 0;
            if(!(_rideElevator || reachDestination || _examine || waitingElevator))
            {
               if(_rideEscalator && _banditLocked.length <= 0)
               {
                  if(_walk)
                  {
                     this.walk = false;
                  }
               }
               else if(!_walk)
               {
                  this.walk = true;
               }
            }
            else if(_walk)
            {
               this.walk = false;
            }
         }
         else if(_walk)
         {
            this.walk = false;
         }
         if(_walk && !_action)
         {
            _loc2_ = 0;
            _loc3_ = stamina >= 60 ? 1 : stamina / 60;
            if(_running)
            {
               if(dashTimer > 0)
               {
                  _loc2_ = _runModifier * 2;
               }
               else
               {
                  _loc2_ = _runModifier * _loc3_;
               }
            }
            else
            {
               _loc2_ = -(5 - Math.floor(stamina / (stamina / 3))) / 5;
            }
            _loc4_ = _speed;
            if(_loc1_.checkUpgradeByName("Segway"))
            {
               _loc4_ *= 1.2;
            }
            this.x += this.scaleX * (_loc4_ + _loc2_);
            if(_banditLocked.length <= 0)
            {
               limitnessMove();
            }
            checkEdge();
         }
      }
      
      override protected function goHomeProgress() : void
      {
         if(_banditLocked.length <= 0)
         {
            super.goHomeProgress();
         }
      }
      
      override public function get doSomething() : Boolean
      {
         _doSomething = _banditLocked.length > 0 || _action || _examine || _insideBooth || _villainDetected != null;
         return _doSomething;
      }
      
      internal function doAction(param1:int = 1) : *
      {
         _action = true;
         actionTime = param1;
         this.bodyClip.gotoAndStop("Action");
         addEventListener(Event.ENTER_FRAME,checkActionTime);
      }
      
      internal function EnterTheBooth(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         _examine = true;
         enterBooth(_loc2_);
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
         _loc2_.closeTheDoor();
      }
      
      internal function ExitTheBooth(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         exitBooth(_currentDestination);
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
         var _loc3_:* = param1.target;
         _loc3_.closeTheDoor();
      }
      
      internal function enterBooth(param1:MovieClip) : void
      {
         this.visible = false;
         examineCtr = 0;
         dispatchEvent(new VisitorEvent(VisitorEvent.ENTER_BOOTH,param1));
      }
      
      internal function exitBooth(param1:MovieClip) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         dispatchEvent(new VisitorEvent(VisitorEvent.EXIT_BOOTH,param1));
         var _loc2_:* = _world;
         this.visible = true;
         if(_banditCapturedFromBooth.length > 0)
         {
            doAction(1);
            _loc3_ = 0;
            _loc4_ = 0;
            while(_loc4_ < _banditCapturedFromBooth.length)
            {
               _loc3_ += _banditCapturedFromBooth[_loc4_].experienceCarrier;
               _loc4_++;
            }
            _loc5_ = 1;
            if(_loc2_.checkUpgradeByName("Motivation"))
            {
               _loc5_ = 1.4;
            }
            this.experience += _loc3_ * _loc5_;
         }
         this.walk = true;
         while(_banditCapturedFromBooth.length > 0)
         {
            _loc6_ = _banditCapturedFromBooth.pop();
            _loc6_.insideBooth = false;
            _loc6_.arrested = true;
            _loc6_.visible = true;
            _loc6_.y = this.y;
            _loc6_.x = this.x + (Math.floor(Math.random() * 10) - 5);
            _loc7_ = _banditLocked.indexOf(_loc6_);
            if(_loc7_ >= 0)
            {
               _banditLocked.splice(_loc7_,1);
            }
         }
         _currentDestination = null;
         _insideBooth = false;
         reachDestination = false;
      }
      
      internal function checkActionTime(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(this.parent != null)
         {
            _loc2_ = _world;
            if(actionTime > 0)
            {
               if(this.bodyClip.currentLabel == "Action")
               {
                  if(this.bodyClip.body)
                  {
                     this.bodyClip.body.stop();
                     _loc3_ = 0;
                     while(_loc3_ < _loc2_.gameSpeed)
                     {
                        this.bodyClip.body.nextFrame();
                        if(this.bodyClip.body.currentFrame >= this.bodyClip.body.totalFrames)
                        {
                           this.bodyClip.body.gotoAndStop(1);
                           var _loc5_:Number = actionTime - 1;
                           actionTime = _loc5_;
                           if(actionTime <= 0)
                           {
                              break;
                           }
                        }
                        _loc3_++;
                     }
                  }
               }
            }
            else
            {
               _action = false;
               if(this.parent != null)
               {
                  _walk = !(waitingElevator || _rideElevator || _rideEscalator);
                  if(_walk)
                  {
                     this.bodyClip.gotoAndStop("Walk");
                  }
                  else
                  {
                     this.bodyClip.gotoAndStop("Stanby");
                  }
               }
               dispatchEvent(new VisitorEvent(VisitorEvent.SECURITY_FINISH_ACTION));
               removeEventListener(Event.ENTER_FRAME,checkActionTime);
            }
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,checkActionTime);
         }
      }
      
      override internal function endFlashing() : void
      {
         var _loc1_:* = _world;
         var _loc3_:int = int(_employeeLevel + 1);
         _employeeLevel = _loc3_;
         this.experience = 0;
         dispatchEvent(new VisitorEvent(VisitorEvent.BEFORE_FLASHING_PROMOTE));
         lastLabel = bodyClip.currentLabel;
         if(bodyClip.body)
         {
            lastFrame = bodyClip.body.currentFrame;
         }
         else
         {
            lastFrame = 0;
         }
         if(_loc1_.checkUpgradeByName("Segway"))
         {
            gotoAndStop(_employeeLevel + 3);
         }
         else
         {
            gotoAndStop(_employeeLevel);
         }
         TweenLite.to(this,0.5,{
            "tint":null,
            "onStart":initFrame,
            "onComplete":completeUpgrade
         });
      }
      
      public function checkCurrentAnimation() : void
      {
         lastLabel = bodyClip.currentLabel;
         if(bodyClip.body)
         {
            lastFrame = bodyClip.body.currentFrame;
         }
         else
         {
            lastFrame = 0;
         }
      }
      
      public function set banditLocked(param1:Array) : void
      {
         _banditLocked = param1;
      }
      
      public function get banditLocked() : Array
      {
         return _banditLocked;
      }
      
      public function get examine() : Boolean
      {
         return _examine;
      }
      
      public function get action() : Boolean
      {
         return _action;
      }
      
      override public function set walk(param1:Boolean) : void
      {
         _walk = param1;
         if(!_action)
         {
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
      }
      
      override public function clearAllDestination() : void
      {
         _rideEscalator = false;
         _rideElevator = false;
         _insideBooth = false;
         clearDestination();
      }
      
      override public function clearDestination() : void
      {
         super.clearDestination();
         if(_currentDestination != null)
         {
            _examine = false;
            _banditLocked = [];
            _banditCapturedFromBooth = [];
            _villainDetected = null;
            if(_insideBooth)
            {
               exitBooth(_currentDestination);
            }
            else
            {
               _currentDestination = null;
            }
         }
      }
   }
}

