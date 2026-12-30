package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   
   public class HumanObject extends ShopEmpireObject
   {
      
      public static const RIGHT:* = "right";
      
      public static const LEFT:* = "left";
      
      protected var debugStat:*;
      
      protected var _walk:Boolean;
      
      protected var _running:Boolean;
      
      protected var _dirrection:String;
      
      protected var _speed:Number;
      
      protected var _runModifier:Number;
      
      protected var _mood:Number;
      
      protected var lastMood:Number;
      
      protected var _rideElevator:Boolean;
      
      protected var _rideEscalator:Boolean;
      
      protected var _goHome:Boolean;
      
      protected var _rideCar:Boolean;
      
      protected var _car:MovieClip;
      
      protected var _destinationTargetList:Array;
      
      protected var _currentDestination:MovieClip;
      
      protected var _onFloor:MovieClip;
      
      protected var _insideBooth:Boolean;
      
      protected var _forcedExit:Boolean;
      
      protected var floorTarget:MovieClip;
      
      protected var _transportTarget:MovieClip;
      
      protected var elevatorRoomTarget:MovieClip;
      
      protected var waitingElevator:Boolean;
      
      protected var waitingTreshold:Number;
      
      protected var _theBody:Object;
      
      protected var reachDestination:Boolean;
      
      protected var _stamina:Number;
      
      protected var recovery:Boolean;
      
      protected var _recoveryStamina:Number;
      
      protected var _dialogBox:MovieClip;
      
      public function HumanObject()
      {
         super();
         _walk = false;
         _dirrection = RIGHT;
         _onFloor = null;
         transportTarget = null;
         waitingElevator = false;
         _rideElevator = false;
         _rideEscalator = false;
         _goHome = false;
         _running = false;
         _insideBooth = false;
         _forcedExit = false;
         _dialogBox = null;
         _stamina = 100;
         _car = null;
         _rideCar = false;
         _recoveryStamina = 80;
         recovery = false;
         reachDestination = false;
         waitingTreshold = 500;
         addEventListener(VisitorEvent.OUT_ESCALATOR,outFromEscalator);
         addEventListener(VisitorEvent.OUT_ELEVATOR,outFromElevator);
         addEventListener(VisitorEvent.ENTER_ELEVATOR,enteringElevator);
         addEventListener(Event.ADDED_TO_STAGE,InitWorld);
      }
      
      internal function InitWorld(param1:Event) : void
      {
         var _loc2_:* = _world;
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         _loc2_.addEventListener(Event.REMOVED_FROM_STAGE,checkRemoved);
      }
      
      internal function checkRemoved(param1:Event) : void
      {
         var _loc2_:* = _world;
         _loc2_.removeEventListener(ShopGameEvent.UPDATE,tick);
         _loc2_.removeEventListener(Event.REMOVED_FROM_STAGE,checkRemoved);
      }
      
      protected function removeTick(param1:VisitorEvent) : void
      {
         var _loc2_:* = _world;
         _loc2_.removeEventListener(ShopGameEvent.UPDATE,tick);
      }
      
      internal function tick(param1:ShopGameEvent) : void
      {
      }
      
      internal function lookingBoothProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(!(_goHome || _insideBooth))
         {
            if(_currentDestination != null)
            {
               if(_onFloor == _currentDestination.onFloor)
               {
                  if(!(_rideElevator || _rideEscalator))
                  {
                     if(!(_currentDestination is Hall))
                     {
                        if(_currentDestination.body)
                        {
                           _loc2_ = _currentDestination.body.enterance;
                        }
                     }
                     else if(_currentDestination.hallBody)
                     {
                        _loc2_ = _currentDestination.hallBody.enterance;
                     }
                     if(_loc2_)
                     {
                        if(!theBody.hitTestObject(_loc2_))
                        {
                           _loc3_ = _loc1_.globalToLocal(_loc2_.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y)));
                           if(_loc3_.x < this.x)
                           {
                              this.dirrection = LEFT;
                           }
                           else if(_loc3_.x > this.x)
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
                  }
               }
               else if(floorTarget != _currentDestination.onFloor)
               {
                  floorTarget = _currentDestination.onFloor;
               }
            }
         }
      }
      
      internal function transportTargetIsDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_ is FacilityElevator)
         {
            _rideElevator = false;
            waitingElevator = false;
         }
         else if(_loc2_ is FacilityEscalator)
         {
            _rideEscalator = false;
            _loc2_.removeVisitorFromList(this);
         }
         reachDestination = false;
         correctFloor();
         this.transportTarget = null;
         if(!_walk)
         {
            this.walk = true;
         }
      }
      
      public function correctFloor() : *
      {
         var _loc5_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = Math.abs(this.y);
         var _loc3_:* = null;
         var _loc4_:* = 0;
         while(_loc4_ < _loc1_.floorList.length - 1)
         {
            _loc5_ = Math.abs(_loc1_.floorList[_loc4_].y - this.y);
            if(_loc5_ >= _loc2_)
            {
               break;
            }
            _loc2_ = _loc5_;
            _loc3_ = _loc1_.floorList[_loc4_];
            if(_loc2_ == 0)
            {
               break;
            }
            _loc4_++;
         }
         if(_loc3_ == null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.basementList.length)
            {
               _loc5_ = Math.abs(_loc1_.basementList[_loc4_].y - this.y);
               if(_loc5_ >= _loc2_)
               {
                  break;
               }
               _loc2_ = _loc5_;
               _loc3_ = _loc1_.basementList[_loc4_];
               if(_loc2_ == 0)
               {
                  break;
               }
               _loc4_++;
            }
         }
         _onFloor = _loc3_;
         if(_loc3_ != null)
         {
            this.y = _loc3_.y;
         }
         else
         {
            this.y = 0;
         }
      }
      
      internal function limitnessMove() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(_transportTarget == null && !_rideElevator && !(_goHome && _onFloor == null))
         {
            _loc2_ = null;
            if(_onFloor == null)
            {
               _loc2_ = _loc1_.floorList[0];
            }
            else
            {
               _loc3_ = _loc1_.floorList.indexOf(_onFloor);
               if(_loc3_ >= 0)
               {
                  if(_loc3_ + 1 in _loc1_.floorList)
                  {
                     _loc2_ = _loc1_.floorList[_loc3_ + 1];
                  }
               }
            }
            if(_loc2_ != null)
            {
               if(this.x <= _loc2_.x - _loc2_.width / 2)
               {
                  this.dirrection = RIGHT;
               }
               else if(this.x >= _loc2_.x + _loc2_.width / 2)
               {
                  this.dirrection = LEFT;
               }
            }
         }
      }
      
      internal function beginEnterBooth() : void
      {
      }
      
      public function insideMall() : Boolean
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = null;
         var _loc3_:* = false;
         if(!_rideCar)
         {
            if(_onFloor == null)
            {
               _loc2_ = _loc1_.floorList[0];
            }
            else
            {
               _loc4_ = _loc1_.floorList.indexOf(_onFloor);
               if(_loc4_ >= 0)
               {
                  if(_loc4_ + 1 in _loc1_.floorList)
                  {
                     _loc2_ = _loc1_.floorList[_loc4_ + 1];
                  }
               }
            }
            if(_loc2_ != null && this.parent != null)
            {
               _loc5_ = _loc1_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
               _loc3_ = _loc5_.x > _loc2_.x - _loc2_.width / 2 && _loc5_.x < _loc2_.x + _loc2_.width / 2;
            }
         }
         return _loc3_;
      }
      
      protected function goHomeProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:* = _world;
         if(!(_rideElevator || _rideEscalator))
         {
            if(_goHome)
            {
               if(!_insideBooth)
               {
                  if(_currentDestination != null)
                  {
                     if(_currentDestination.technicianOnDuty == this)
                     {
                        _currentDestination.technicianOnDuty = null;
                     }
                     _currentDestination = null;
                  }
               }
               if(car == null)
               {
                  floorTarget = null;
                  if(_onFloor == null)
                  {
                     if(_transportTarget != null)
                     {
                        _transportTarget.removeEventListener(BoothEvent.DESTROYED,transportTargetIsDestroyed);
                        transportTarget = null;
                     }
                     if(!_walk)
                     {
                        this.walk = true;
                     }
                  }
               }
               else
               {
                  floorTarget = car.onFloor;
                  if(_onFloor == car.onFloor)
                  {
                     if(_transportTarget != null)
                     {
                        _transportTarget.removeEventListener(BoothEvent.DESTROYED,transportTargetIsDestroyed);
                        transportTarget = null;
                        waitingElevator = false;
                     }
                     _loc2_ = _loc1_.globalToLocal(car.parent.localToGlobal(new Point(car.x,car.y)));
                     if(Math.abs(this.x - _loc2_.x) > 5)
                     {
                        this.dirrection = _loc2_.x < this.x ? LEFT : RIGHT;
                        if(!_walk)
                        {
                           this.walk = true;
                        }
                     }
                     else
                     {
                        car.rideToGoHome(this);
                     }
                  }
                  else if(_onFloor == null)
                  {
                     if(_transportTarget != null && _transportTarget is FacilityElevator)
                     {
                        _transportTarget.removeEventListener(BoothEvent.DESTROYED,transportTargetIsDestroyed);
                        transportTarget = null;
                        waitingElevator = false;
                     }
                  }
               }
            }
         }
      }
      
      protected function lookingTransportProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         if(!(_rideElevator || _rideEscalator))
         {
            if(_onFloor != floorTarget)
            {
               if(_transportTarget == null)
               {
                  this.transportTarget = searchTransport();
               }
            }
            else
            {
               this.transportTarget = null;
               waitingElevator = false;
            }
         }
         if(_transportTarget != null)
         {
            if(_transportTarget is FacilityElevator)
            {
               if(!(_rideElevator || _rideEscalator))
               {
                  if(!theBody.hitTestObject(elevatorRoomTarget.enterance))
                  {
                     _loc2_ = _loc1_.globalToLocal(elevatorRoomTarget.localToGlobal(new Point(elevatorRoomTarget.enterance.x,elevatorRoomTarget.enterance.y)));
                     if(_loc2_.y == this.y)
                     {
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
                     }
                     else
                     {
                        if(_transportTarget != null)
                        {
                           _transportTarget.removeEventListener(BoothEvent.DESTROYED,transportTargetIsDestroyed);
                        }
                        transportTarget = null;
                        waitingElevator = false;
                     }
                  }
                  else if(!waitingElevator)
                  {
                     this.walk = false;
                     _loc3_ = _transportTarget.roomList.indexOf(elevatorRoomTarget);
                     if(_loc3_ in _transportTarget.waitingList)
                     {
                        _transportTarget.waitingList[_loc3_].push(this);
                     }
                     _transportTarget.applyRoomTarget(elevatorRoomTarget);
                     waitingElevator = true;
                     waitingTreshold = 500;
                  }
               }
               else
               {
                  if(_walk)
                  {
                     this.walk = false;
                  }
                  if(_transportTarget != null)
                  {
                     if(!_transportTarget.roomTargetIsAvailable(elevatorRoomTarget))
                     {
                        _transportTarget.applyRoomTarget(elevatorRoomTarget);
                     }
                     if(elevatorRoomTarget == null || elevatorRoomTarget != null && _transportTarget.elevatorRoom.y == elevatorRoomTarget.y || _forcedExit)
                     {
                        if(_transportTarget.justOpen())
                        {
                           dispatchEvent(new VisitorEvent(VisitorEvent.BECOMES_EXIT_ELEVATOR,_transportTarget));
                        }
                        else if(_transportTarget.canBeEntered())
                        {
                           if(_forcedExit)
                           {
                              _transportTarget.removeVisitor(this);
                           }
                           else
                           {
                              _transportTarget.visitorExit(this);
                           }
                        }
                     }
                  }
               }
            }
            else if(_transportTarget is FacilityEscalator)
            {
               _loc4_ = 0;
               _loc5_ = 0;
               if(_onFloor != null)
               {
                  _loc4_ = _onFloor.y;
               }
               if(floorTarget != null)
               {
                  _loc5_ = floorTarget.y;
               }
               _loc6_ = _loc4_ > _loc5_;
               if(!(_rideEscalator || _rideElevator))
               {
                  _loc7_ = _transportTarget.upperPosition;
                  if(_loc6_)
                  {
                     _loc7_ = _transportTarget.lowerPosition;
                  }
                  if(!theBody.hitTestObject(_loc7_))
                  {
                     _loc2_ = _loc1_.globalToLocal(_loc7_.parent.localToGlobal(new Point(_loc7_.x,_loc7_.y)));
                     if(_loc2_.y == this.y)
                     {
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
                     }
                     else
                     {
                        this.transportTarget = null;
                        waitingElevator = false;
                     }
                  }
                  else
                  {
                     if(_walk)
                     {
                        this.walk = false;
                     }
                     _transportTarget.addVisitor(this,_loc6_);
                     _rideEscalator = true;
                  }
               }
            }
         }
      }
      
      internal function outFromEscalator(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.booth;
         _loc2_.removeVisitor(this);
         _rideEscalator = false;
         this.transportTarget = null;
         reachDestination = false;
      }
      
      internal function outFromElevator(param1:VisitorEvent) : void
      {
         this.transportTarget = null;
         _rideElevator = false;
         this.walk = true;
         reachDestination = false;
         if(_forcedExit)
         {
            floorTarget = _onFloor;
         }
         _forcedExit = false;
      }
      
      internal function enteringElevator(param1:VisitorEvent) : void
      {
         var _loc2_:* = undefined;
         _loc2_ = param1.booth;
         _rideElevator = true;
         waitingElevator = false;
         reachDestination = false;
         elevatorRoomTarget = searchElevatorRoomTarget(_loc2_);
         _loc2_.applyRoomTarget(elevatorRoomTarget);
      }
      
      internal function waitingElevatorProgress() : void
      {
         if(waitingElevator)
         {
            if(_transportTarget != null)
            {
               if(_transportTarget is FacilityElevator)
               {
                  if(_walk)
                  {
                     this.walk = false;
                  }
                  if(!_transportTarget.roomTargetIsAvailable(elevatorRoomTarget) && !_transportTarget.maxCapacity())
                  {
                     _transportTarget.applyRoomTarget(elevatorRoomTarget);
                  }
                  if(_transportTarget.elevatorRoom.y == elevatorRoomTarget.y)
                  {
                     if(_transportTarget.justOpen())
                     {
                        dispatchEvent(new VisitorEvent(VisitorEvent.BECOMES_ENTER_ELEVATOR,_transportTarget));
                     }
                     else if(_transportTarget.canBeEntered())
                     {
                        _transportTarget.visitorEnter(this);
                     }
                  }
               }
            }
         }
      }
      
      protected function searchElevatorRoomTarget(param1:Object) : MovieClip
      {
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc2_:* = null;
         var _loc3_:* = _world;
         var _loc4_:Array = new Array();
         var _loc5_:* = param1;
         var _loc6_:* = 0;
         if(floorTarget != null && _loc3_.floorList.indexOf(floorTarget) >= 0)
         {
            _loc6_ = floorTarget.y;
         }
         var _loc7_:* = _loc3_.floorList.indexOf(_onFloor);
         var _loc8_:* = _loc3_.floorList.indexOf(floorTarget);
         var _loc9_:* = 0;
         while(_loc9_ < _loc5_.roomList.length)
         {
            _loc10_ = _loc3_.globalToLocal(_loc5_.roomList[_loc9_].parent.localToGlobal(new Point(_loc5_.roomList[_loc9_].x,_loc5_.roomList[_loc9_].y)));
            if(_loc10_.y == _loc6_)
            {
               _loc2_ = _loc5_.roomList[_loc9_];
               break;
            }
            if(_loc2_ != elevatorRoomTarget)
            {
               if(_loc7_ > _loc8_)
               {
                  if(_loc10_.y < _loc6_)
                  {
                     _loc4_.push(_loc5_.roomList[_loc9_]);
                  }
               }
               else if(_loc7_ < _loc8_)
               {
                  if(_loc10_.y > _loc6_)
                  {
                     _loc4_.push(_loc5_.roomList[_loc9_]);
                  }
               }
            }
            _loc9_++;
         }
         if(_loc2_ == null)
         {
            if(_loc4_.length > 0)
            {
               _loc11_ = Math.floor(Math.random() * _loc4_.length);
               _loc2_ = _loc4_[_loc11_];
            }
         }
         return _loc2_;
      }
      
      protected function searchTransport() : MovieClip
      {
         var _loc5_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = _world;
         var _loc3_:* = _loc2_.floorList.indexOf(_onFloor);
         var _loc4_:* = _loc2_.floorList.indexOf(floorTarget) - (_loc2_.basementList.indexOf(floorTarget) + 1);
         if(!(this as Employee))
         {
            if(Math.abs(_loc4_ - _loc3_) - 1 == 0)
            {
               _loc5_ = 80;
            }
            else if(waitingTreshold <= 0)
            {
               _loc5_ = 90;
            }
            else
            {
               _loc5_ = 40;
            }
         }
         else
         {
            _loc5_ = 90;
         }
         if(_loc2_.basementList.indexOf(_onFloor) < 0)
         {
            if(Calculate.chance(_loc5_))
            {
               _loc1_ = searchEscalator();
               if(_loc1_ == null)
               {
                  _loc1_ = searchElevator();
               }
            }
            else
            {
               _loc1_ = searchElevator();
               if(_loc1_ == null)
               {
                  _loc1_ = searchEscalator();
               }
            }
         }
         else
         {
            _loc1_ = searchEscalator();
         }
         return _loc1_;
      }
      
      internal function searchElevator() : MovieClip
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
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
         var _loc1_:* = null;
         var _loc2_:* = _world;
         var _loc3_:Array = new Array();
         var _loc4_:Array = new Array();
         var _loc5_:Array = new Array();
         var _loc6_:* = 0;
         while(_loc6_ < _loc2_.elevatorList.length)
         {
            _loc7_ = _loc2_.elevatorList[_loc6_];
            _loc8_ = 0;
            while(_loc8_ < _loc7_.roomList.length)
            {
               _loc9_ = _loc2_.globalToLocal(_loc7_.roomList[_loc8_].parent.localToGlobal(new Point(_loc7_.roomList[_loc8_].x,_loc7_.roomList[_loc8_].y)));
               if(_loc9_.y == this.y)
               {
                  _loc3_.push(_loc7_);
                  _loc4_.push(_loc7_.roomList[_loc8_]);
                  _loc5_.push(_loc7_.waitingList[_loc8_]);
                  break;
               }
               _loc8_++;
            }
            _loc6_++;
         }
         if(_loc3_.length > 0)
         {
            _loc10_ = new Array();
            _loc11_ = new Array();
            _loc12_ = new Array();
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc7_ = _loc3_[_loc6_];
               _loc13_ = false;
               _loc8_ = 0;
               while(_loc8_ < _loc7_.roomList.length)
               {
                  _loc9_ = _loc2_.globalToLocal(_loc7_.roomList[_loc8_].parent.localToGlobal(new Point(_loc7_.roomList[_loc8_].x,_loc7_.roomList[_loc8_].y)));
                  _loc14_ = 0;
                  if(floorTarget != null)
                  {
                     _loc14_ = floorTarget.y;
                  }
                  if(_loc9_.y == _loc14_)
                  {
                     _loc13_ = true;
                     _loc11_.push(_loc7_);
                     _loc12_.push(_loc7_.waitingList[_loc8_]);
                     break;
                  }
                  _loc8_++;
               }
               if(!_loc13_)
               {
                  _loc10_.push(_loc7_);
               }
               _loc6_++;
            }
            if(_loc11_.length > 0)
            {
               _loc15_ = _loc12_[0];
               _loc16_ = 0;
               _loc6_ = 1;
               while(_loc6_ < _loc12_.length)
               {
                  _loc17_ = _loc12_[_loc6_];
                  if(_loc15_.length > _loc17_.length)
                  {
                     _loc15_ = _loc17_;
                     _loc16_ = _loc6_;
                  }
                  else if(_loc15_.length == _loc17_.length)
                  {
                     if(Calculate.chance(50))
                     {
                        _loc15_ = _loc17_;
                        _loc16_ = _loc6_;
                     }
                  }
                  _loc6_++;
               }
            }
            else
            {
               _loc18_ = _loc2_.floorList.indexOf(_onFloor);
               _loc19_ = _loc2_.floorList.indexOf(floorTarget);
               _loc6_ = 0;
               while(_loc6_ < _loc10_.length)
               {
                  _loc7_ = _loc10_[_loc6_];
                  _loc20_ = _loc3_.indexOf(_loc7_);
                  _loc21_ = _loc3_[_loc20_].roomList.indexOf(_loc4_[_loc20_]);
                  if(_loc19_ < _loc18_)
                  {
                     if(_loc21_ <= 0)
                     {
                        _loc3_.splice(_loc20_,1);
                        _loc4_.splice(_loc20_,1);
                     }
                  }
                  else if(_loc19_ > _loc18_)
                  {
                     if(_loc21_ >= _loc3_[_loc20_].roomList.length - 1)
                     {
                        _loc3_.splice(_loc20_,1);
                        _loc4_.splice(_loc20_,1);
                     }
                  }
                  _loc6_++;
               }
               if(_loc3_.length > 0)
               {
                  _loc16_ = Math.floor(Math.random() * _loc3_.length);
               }
            }
            if(_loc16_ in _loc3_)
            {
               _loc1_ = _loc3_[_loc16_];
               elevatorRoomTarget = _loc4_[_loc16_];
            }
         }
         return _loc1_;
      }
      
      internal function searchEscalator() : MovieClip
      {
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc13_:* = undefined;
         var _loc14_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = _world;
         var _loc3_:Array = new Array();
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         if(_onFloor != null)
         {
            _loc4_ = _onFloor.y;
         }
         if(floorTarget != null)
         {
            _loc5_ = floorTarget.y;
         }
         var _loc6_:* = _loc4_ > _loc5_;
         var _loc7_:* = 0;
         while(_loc7_ < _loc2_.escalatorList.length)
         {
            _loc8_ = _loc2_.escalatorList[_loc7_];
            _loc9_ = _loc8_.upperPosition;
            if(_loc6_)
            {
               _loc9_ = _loc8_.lowerPosition;
            }
            _loc10_ = _loc2_.globalToLocal(_loc9_.parent.localToGlobal(new Point(_loc9_.x,_loc9_.y)));
            if(_loc10_.y == this.y)
            {
               _loc3_.push(_loc8_);
            }
            _loc7_++;
         }
         if(_loc3_.length > 0)
         {
            _loc1_ = _loc3_[0];
            _loc7_ = 1;
            while(_loc7_ < _loc3_.length)
            {
               _loc11_ = _loc3_[_loc7_].upperPosition;
               _loc12_ = _loc1_.upperPosition;
               if(_loc6_)
               {
                  _loc11_ = _loc3_[_loc7_].lowerPosition;
                  _loc12_ = _loc1_.lowerPosition;
               }
               _loc13_ = _loc2_.globalToLocal(_loc11_.parent.localToGlobal(new Point(_loc11_.x,_loc11_.y)));
               _loc14_ = _loc2_.globalToLocal(_loc12_.parent.localToGlobal(new Point(_loc12_.x,_loc12_.y)));
               if(Math.abs(this.x - _loc14_.x) > Math.abs(this.x - _loc13_.x))
               {
                  _loc1_ = _loc3_[_loc7_];
               }
               else if(Math.abs(this.x - _loc14_.x) == Math.abs(this.x - _loc13_.x))
               {
                  if(Calculate.chance(50))
                  {
                     _loc1_ = _loc3_[_loc7_];
                  }
               }
               _loc7_++;
            }
         }
         return _loc1_;
      }
      
      protected function movingWhenWalk() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(_walk && !recovery && !_rideCar)
         {
            _loc1_ = 0;
            _loc2_ = stamina >= 60 ? 1 : stamina / 60;
            if(_running)
            {
               _loc1_ = _runModifier * _loc2_;
            }
            else
            {
               _loc1_ = -(5 - Math.floor(stamina / (stamina / 3))) / 5;
            }
            this.x += this.scaleX * (_speed + _loc1_);
            limitnessMove();
            checkEdge();
         }
      }
      
      protected function checkEdge() : void
      {
         var _loc1_:* = _world;
         if(_onFloor != null)
         {
            if(this.parent.parent == _loc1_)
            {
               if(this.x > _onFloor.x + _onFloor.width / 2)
               {
                  this.x = _onFloor.x + _onFloor.width / 2;
                  dispatchEvent(new VisitorEvent(VisitorEvent.REACH_EDGE));
               }
               if(this.x < _onFloor.x - _onFloor.width / 2)
               {
                  this.x = _onFloor.x - _onFloor.width / 2;
                  dispatchEvent(new VisitorEvent(VisitorEvent.REACH_EDGE));
               }
            }
         }
      }
      
      public function waitingElevatorAgain() : void
      {
         if(_transportTarget is FacilityElevator)
         {
            _transportTarget.addEventListener(BoothEvent.VISITOR_UPDATE,waitMore);
         }
      }
      
      internal function waitMore(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_ is FacilityElevator)
         {
            if(!_loc2_.maxCapacity())
            {
               _loc2_.applyRoomTarget(elevatorRoomTarget);
               _loc2_.removeEventListener(BoothEvent.VISITOR_UPDATE,waitMore);
            }
         }
      }
      
      public function set walk(param1:Boolean) : void
      {
         _walk = param1;
         if(_walk)
         {
            gotoAndStop("Walk");
         }
         else
         {
            gotoAndStop("Standby");
         }
      }
      
      public function get walk() : Boolean
      {
         return _walk;
      }
      
      public function set dirrection(param1:String) : void
      {
         _dirrection = param1;
         if(_dirrection == RIGHT)
         {
            this.scaleX = 1;
         }
         else if(_dirrection == LEFT)
         {
            this.scaleX = -1;
         }
      }
      
      override public function set x(param1:Number) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         super.x = param1;
         if(_world)
         {
            _loc2_ = _world;
            if(!_rideCar)
            {
               if(this.parent != null && this.parent.parent == _loc2_)
               {
                  _loc3_ = _loc2_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
                  if(_loc3_.x < _loc2_.mostLeft - 10 || _loc3_.x > _loc2_.mostRight + 10)
                  {
                     dispatchEvent(new VisitorEvent(VisitorEvent.ON_OUT_WORLD));
                  }
               }
            }
         }
      }
      
      public function set rideElevator(param1:Boolean) : void
      {
         _rideElevator = param1;
      }
      
      public function get rideElevator() : Boolean
      {
         return _rideElevator;
      }
      
      public function set rideEscalator(param1:Boolean) : void
      {
         _rideEscalator = param1;
      }
      
      public function get rideEscalator() : Boolean
      {
         return _rideEscalator;
      }
      
      public function set onFloor(param1:MovieClip) : void
      {
         _onFloor = param1;
      }
      
      public function get onFloor() : MovieClip
      {
         return _onFloor;
      }
      
      public function set runModifier(param1:Number) : void
      {
         _runModifier = param1;
      }
      
      public function get runModifier() : Number
      {
         return _runModifier;
      }
      
      public function set running(param1:Boolean) : void
      {
         _running = param1;
      }
      
      public function get running() : Boolean
      {
         return _running;
      }
      
      public function set currentDestination(param1:MovieClip) : void
      {
         _currentDestination = param1;
      }
      
      public function get currentDestination() : MovieClip
      {
         return _currentDestination;
      }
      
      public function set transportTarget(param1:MovieClip) : void
      {
         var _loc2_:* = _transportTarget == param1;
         if(!_loc2_)
         {
            if(_transportTarget != null)
            {
               if(_transportTarget is FacilityElevator)
               {
                  _transportTarget.cancelInsert(this);
               }
               _transportTarget.removeEventListener(BoothEvent.DESTROYED,transportTargetIsDestroyed);
            }
         }
         _transportTarget = param1;
         if(!_loc2_)
         {
            if(_transportTarget != null)
            {
               _transportTarget.addEventListener(BoothEvent.DESTROYED,transportTargetIsDestroyed);
            }
         }
      }
      
      public function get transportTarget() : MovieClip
      {
         return _transportTarget;
      }
      
      public function set insideBooth(param1:Boolean) : void
      {
         _insideBooth = param1;
      }
      
      public function get insideBooth() : Boolean
      {
         return _insideBooth;
      }
      
      public function resetFloorTarget() : void
      {
         floorTarget = _onFloor;
      }
      
      public function set forcedExit(param1:Boolean) : void
      {
         _forcedExit = param1;
      }
      
      public function set goHome(param1:Boolean) : void
      {
         _goHome = param1;
         dispatchEvent(new VisitorEvent(VisitorEvent.GO_HOME_UPDATE));
      }
      
      public function get goHome() : Boolean
      {
         return _goHome;
      }
      
      internal function dialogBoxRemoved(param1:Event) : void
      {
         _dialogBox = null;
      }
      
      public function set dialogBox(param1:MovieClip) : void
      {
         _dialogBox = param1;
         if(_dialogBox != null)
         {
            _dialogBox.addEventListener(Event.REMOVED_FROM_STAGE,dialogBoxRemoved);
         }
      }
      
      public function get dialogBox() : MovieClip
      {
         return _dialogBox;
      }
      
      public function set theBody(param1:Object) : void
      {
         _theBody = param1;
      }
      
      public function get theBody() : Object
      {
         return _theBody;
      }
      
      public function set stamina(param1:Number) : void
      {
         _stamina = Math.max(Math.min(param1,100),0);
         if(_stamina <= 0)
         {
            recovery = true;
            recoveryStamina -= Math.random() * 5 + 10;
            recoveryStamina = Math.max(recoveryStamina,30);
         }
         else if(_stamina >= recoveryStamina)
         {
            recovery = false;
         }
         dispatchEvent(new VisitorEvent(VisitorEvent.STAMINA_UPDATE));
      }
      
      public function get stamina() : Number
      {
         return _stamina;
      }
      
      public function set recoveryStamina(param1:Number) : void
      {
         _recoveryStamina = param1;
      }
      
      public function get recoveryStamina() : Number
      {
         return _recoveryStamina;
      }
      
      public function set mood(param1:Number) : void
      {
         _mood = Math.min(Math.max(param1,0),100);
         dispatchEvent(new VisitorEvent(VisitorEvent.MOOD_UPDATE));
         lastMood = _mood;
      }
      
      public function get mood() : Number
      {
         return _mood;
      }
      
      public function set rideCar(param1:Boolean) : void
      {
         _rideCar = param1;
      }
      
      public function get rideCar() : Boolean
      {
         return _rideCar;
      }
      
      public function set car(param1:MovieClip) : void
      {
         _car = param1;
      }
      
      public function get car() : MovieClip
      {
         return _car;
      }
   }
}

