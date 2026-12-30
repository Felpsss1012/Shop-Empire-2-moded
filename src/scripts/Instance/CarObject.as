package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class CarObject extends ShopEmpireObject
   {
      
      public var body:MovieClip;
      
      public var wheel:MovieClip;
      
      internal const MAX_SPEED:* = 5;
      
      internal var _carType:String;
      
      internal var _carTypeList:Array = new Array();
      
      internal var _containerDriver:MovieClip;
      
      internal var _parking:MovieClip;
      
      internal var _onFloor:MovieClip;
      
      internal var parkingAngle:Boolean;
      
      internal var beginParkingAngle:Boolean;
      
      internal var moveSpeed:Number;
      
      internal var targetPoint:Point;
      
      internal var targetAngleClip:MovieClip;
      
      internal var angleMotion:Number;
      
      internal var scaleShouldBe:Number;
      
      internal var angleRad:Number;
      
      internal var _dirrecttion:String;
      
      internal var driverExitDelay:int;
      
      internal var _colorCode:uint;
      
      internal var _carHeight:Number;
      
      internal var justEnter:Boolean;
      
      public function CarObject()
      {
         super();
         _carType = "random";
         var _loc1_:* = 0;
         while(_loc1_ < this.body.totalFrames)
         {
            _carTypeList.push(this.body.currentLabel);
            this.body.nextFrame();
            _loc1_++;
         }
         _containerDriver = new MovieClip();
         addChildAt(_containerDriver,0);
         _containerDriver.visible = false;
         _carHeight = this.height;
         moveSpeed = 5;
         parkingAngle = false;
         targetPoint = null;
         driverExitDelay = 12;
      }
      
      override internal function Initialize(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         if(_carTypeList.indexOf(_carType) < 0)
         {
            this.body.gotoAndStop(Math.ceil(Math.random() * this.body.totalFrames));
            this.wheel.gotoAndStop(this.body.currentFrame);
            _carType = this.body.currentLabel;
         }
         else
         {
            this.body.gotoAndStop(_carType);
            this.wheel.gotoAndStop(this.body.currentFrame);
         }
         _carHeight = this.height;
         if(_carType == "Ferari")
         {
            _containerDriver.visible = true;
            _containerDriver.y = -12;
         }
         searchParkingArea();
         if(_parking != null)
         {
            initEnterance();
            justEnter = true;
            parkingAngle = true;
            beginParkingAngle = true;
            _parking.addEventListener(BoothEvent.DESTROYED,checkDestroyed);
         }
         addEventListener(Event.ENTER_FRAME,MovingCar);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
         addEventListener(Event.ADDED_TO_STAGE,addAgain);
         addEventListener(MouseEvent.CLICK,carOnClick);
      }
      
      internal function initEnterance() : void
      {
         var _loc1_:* = _parking.enteranceContainer.globalToLocal(_parking.localToGlobal(new Point(_parking.upperEnterance.x,_parking.upperEnterance.y)));
         var _loc2_:* = _parking.enteranceContainer.globalToLocal(_parking.localToGlobal(new Point(_parking.lowerEnterance.x,_parking.lowerEnterance.y)));
         var _loc3_:* = _loc1_.x - _loc2_.x;
         var _loc4_:* = _loc1_.y - _loc2_.y;
         var _loc5_:* = Math.atan2(_loc4_,_loc3_);
         this.x = _loc1_.x + Math.cos(_loc5_) * this.width;
         this.y = _loc1_.y + Math.sin(_loc5_) * this.width;
         this.rotation = _loc5_ * 180 / Math.PI;
         this.scaleX = -1;
         this.onFloor = parking.onFloor;
         _parking.enteranceContainer.addChild(this);
      }
      
      internal function MovingCar(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.gameSpeed)
         {
            if(_containerDriver.numChildren > 0)
            {
               _loc4_ = _containerDriver.getChildAt(0);
               _loc4_.scaleX = 1;
               checkEnteringParking();
               checkExitParking();
               spinTheWheel();
            }
            _loc3_++;
         }
      }
      
      internal function spinTheWheel() : void
      {
         var _loc1_:* = this.wheel.fWheel;
         var _loc2_:* = this.wheel.bWheel;
         var _loc3_:* = Math.abs(_loc1_.y);
         var _loc4_:* = Math.abs(_loc2_.y);
         var _loc5_:* = Math.PI * (_loc3_ * 2);
         var _loc6_:* = Math.PI * (_loc4_ * 2);
         _loc1_.rotation += 360 * (moveSpeed / _loc5_);
         _loc2_.rotation += 360 * (moveSpeed / _loc6_);
      }
      
      internal function searchParkingArea() : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = [];
         var _loc3_:* = 0;
         while(_loc3_ < _loc1_.parkingList.length)
         {
            _loc4_ = true;
            _loc5_ = 0;
            while(_loc5_ < _loc1_.parkingList[_loc3_].carQueue.length)
            {
               if(_loc1_.parkingList[_loc3_].carQueue[_loc5_] == null)
               {
                  _loc4_ = false;
                  break;
               }
               _loc5_++;
            }
            if(!_loc4_)
            {
               _loc2_.push(_loc1_.parkingList[_loc3_]);
            }
            _loc3_++;
         }
         if(_loc2_.length > 0)
         {
            _loc6_ = _loc2_[Math.floor(Math.random() * _loc2_.length)];
            _loc7_ = [];
            _loc3_ = 0;
            while(_loc3_ < _loc6_.carQueue.length)
            {
               if(_loc6_.carQueue[_loc3_] == null)
               {
                  _loc7_.push(_loc3_);
               }
               _loc3_++;
            }
            _loc6_.carQueue[_loc7_[Math.floor(Math.random() * _loc7_.length)]] = this;
            this.parking = _loc6_;
         }
      }
      
      internal function checkEnteringParking() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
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
         var _loc22_:* = undefined;
         var _loc23_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = null;
         if(this.containerDriver.numChildren > 0)
         {
            _loc2_ = this.containerDriver.getChildAt(0);
         }
         if(_loc2_ != null && !_loc2_.goHome)
         {
            if(!justEnter)
            {
               if(_parking != null)
               {
                  if(parking.parkingBody != null)
                  {
                     if(!parkingAngle)
                     {
                        this.rotation = 0;
                        _loc3_ = parking.carQueue.indexOf(this);
                        if(_loc3_ in parking.carQueue)
                        {
                           _loc4_ = parking.parkingBody.getChildByName("parking" + _loc3_);
                        }
                        this.x += moveSpeed;
                        if(this.x <= _loc4_.x)
                        {
                           if(Math.abs(this.x - _loc4_.x) <= 15)
                           {
                              if(Math.abs(this.x - _loc4_.x) <= 5)
                              {
                                 this.x = _loc4_.x;
                                 moveSpeed = 0;
                                 arriveParking();
                              }
                              else
                              {
                                 var _loc25_:Number = moveSpeed - 1;
                                 moveSpeed = _loc25_;
                                 moveSpeed = Math.min(MAX_SPEED,Math.max(1,moveSpeed));
                              }
                           }
                        }
                        else
                        {
                           _loc25_ = moveSpeed - 1;
                           moveSpeed = _loc25_;
                           moveSpeed = Math.max(-MAX_SPEED,moveSpeed);
                        }
                     }
                     else
                     {
                        _loc5_ = _parking.globalToLocal(_parking.parkingBody.localToGlobal(new Point(_parking.parkingBody.enterPosUpper.x,_parking.parkingBody.enterPosUpper.y)));
                        _loc6_ = _parking.globalToLocal(_parking.parkingBody.localToGlobal(new Point(_parking.parkingBody.enterPos.x,_parking.parkingBody.enterPos.y)));
                        _loc7_ = _loc6_.x - _loc5_.x;
                        _loc8_ = _loc6_.y - _loc5_.y;
                        _loc9_ = Math.atan2(_loc8_,_loc7_);
                        _loc10_ = this.x - _loc6_.x;
                        _loc11_ = this.y - _loc6_.y;
                        if(beginParkingAngle)
                        {
                           _loc12_ = Math.sqrt(_loc10_ * _loc10_ + _loc11_ * _loc11_);
                           this.x = _loc6_.x - Math.cos(_loc9_) * _loc12_;
                           this.y = _loc6_.y - Math.sin(_loc9_) * _loc12_;
                           this.rotation = _loc9_ * 180 / Math.PI;
                           beginParkingAngle = false;
                        }
                        else
                        {
                           _loc25_ = moveSpeed + 1;
                           moveSpeed = _loc25_;
                           moveSpeed = Math.min(MAX_SPEED,Math.max(1,moveSpeed));
                           this.x += Math.cos(_loc9_) * moveSpeed;
                           this.y += Math.sin(_loc9_) * moveSpeed;
                           _loc13_ = this.wheel.fWheel;
                           _loc14_ = _parking.globalToLocal(_loc13_.parent.localToGlobal(new Point(_loc13_.x,0)));
                           _loc15_ = this.wheel.bWheel;
                           _loc16_ = _parking.globalToLocal(_loc15_.parent.localToGlobal(new Point(_loc15_.x,0)));
                           if(_loc16_.x < _loc6_.x)
                           {
                              if(_loc14_.y > _loc6_.y)
                              {
                                 _loc17_ = Math.abs(_loc13_.x - _loc15_.x);
                                 _loc18_ = _loc6_.y - _loc16_.y;
                                 _loc19_ = Math.sqrt(_loc17_ * _loc17_ - _loc18_ * _loc18_);
                                 _loc20_ = Math.atan2(_loc18_,_loc19_);
                                 _loc21_ = _loc20_ * 180 / Math.PI;
                                 Utility.rotateByPoint(this,_loc21_,this.globalToLocal(this.wheel.localToGlobal(new Point(_loc15_.x,0))));
                              }
                           }
                           else
                           {
                              parkingAngle = false;
                              this.rotation = 0;
                              this.y = 0;
                           }
                        }
                     }
                  }
               }
            }
            else
            {
               _loc22_ = this.rotation * Math.PI / 180;
               this.x -= Math.cos(_loc22_) * moveSpeed;
               this.y -= Math.sin(_loc22_) * moveSpeed;
               _loc23_ = _parking.enteranceContainer.globalToLocal(_parking.localToGlobal(new Point(_parking.lowerEnterance.x,_parking.lowerEnterance.y)));
               if(this.x < _loc23_.x - this.width)
               {
                  this.x = -_parking.width / 2 - this.width;
                  this.y = 0;
                  this.rotation = 0;
                  this.scaleX = 1;
                  _parking.extraContainer.addChild(this);
                  justEnter = false;
               }
            }
         }
      }
      
      internal function checkExitParking() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = null;
         if(this.containerDriver.numChildren > 0)
         {
            _loc2_ = this.containerDriver.getChildAt(0);
         }
         if(_loc2_ != null && Boolean(_loc2_.goHome))
         {
            if(!justEnter)
            {
               if(parking != null)
               {
                  var _loc6_:Number = moveSpeed + 1;
                  moveSpeed = _loc6_;
                  moveSpeed = Math.min(MAX_SPEED,Math.max(1,moveSpeed));
                  this.x += moveSpeed;
                  if(this.x > _parking.width / 2 + this.width / 2)
                  {
                     leaveMall();
                  }
               }
            }
            else
            {
               _loc3_ = this.rotation * Math.PI / 180;
               this.x += Math.cos(_loc3_) * moveSpeed;
               this.y += Math.sin(_loc3_) * moveSpeed;
               _loc4_ = _parking.enteranceContainer.globalToLocal(_parking.localToGlobal(new Point(_parking.upperEnterance.x,_parking.upperEnterance.y)));
               if(this.x > _loc4_.x + this.width)
               {
                  leaveWorld();
               }
            }
         }
      }
      
      internal function arriveParking() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = _world;
         if(driverExitDelay-- <= 0)
         {
            if(_containerDriver.numChildren > 0)
            {
               _loc2_ = _containerDriver.getChildAt(0);
               _loc3_ = _loc1_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
               _loc2_.x = _loc3_.x;
               _loc2_.y = _loc3_.y;
               _loc2_.onFloor = parking.onFloor;
               _loc4_ = _loc1_.basementList.indexOf(_loc2_.onFloor);
               _loc1_.containerBVisitor[_loc4_].addChild(_loc2_);
               _loc2_.rideCar = false;
               targetPoint = null;
               targetAngleClip = null;
               parking.carList.push(this);
               parking.parkingContainer.addChild(this);
               _loc5_ = parking.getParkingCost();
               _loc2_.payTime(_loc5_);
               _loc1_.miscInReport += _loc5_;
            }
            driverExitDelay = 12;
         }
      }
      
      public function rideToGoHome(param1:MovieClip) : void
      {
         var _loc2_:* = _world;
         param1.rideCar = true;
         param1.walk = false;
         param1.x = 0;
         param1.y = 0;
         param1.scaleX = 1;
         _containerDriver.addChild(param1);
         var _loc3_:* = parking.carQueue.indexOf(this);
         if(_loc3_ in parking.carQueue)
         {
            parking.carQueue[_loc3_] = null;
         }
         var _loc4_:* = parking.carList.indexOf(this);
         if(_loc4_ in parking.carList)
         {
            parking.carList.splice(_loc4_,1);
         }
         parking.extraContainer.addChild(this);
      }
      
      internal function leaveMall() : void
      {
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = _parking.enteranceContainer.globalToLocal(_parking.localToGlobal(new Point(_parking.upperEnterance.x,_parking.upperEnterance.y)));
         var _loc3_:* = _parking.enteranceContainer.globalToLocal(_parking.localToGlobal(new Point(_parking.lowerEnterance.x,_parking.lowerEnterance.y)));
         var _loc4_:* = _loc2_.x - _loc3_.x;
         var _loc5_:* = _loc2_.y - _loc3_.y;
         var _loc6_:* = Math.atan2(_loc5_,_loc4_);
         this.x = _loc3_.x;
         this.y = _loc3_.y;
         this.rotation = _loc6_ * 180 / Math.PI;
         this.scaleX = 1;
         this.onFloor = parking.onFloor;
         _parking.enteranceContainer.addChild(this);
         justEnter = true;
         if(_containerDriver.numChildren > 0)
         {
            _loc7_ = _containerDriver.getChildAt(0);
            _loc7_.dispatchEvent(new VisitorEvent(VisitorEvent.OUT_BY_CAR));
         }
      }
      
      internal function leaveWorld() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(_containerDriver.numChildren > 0)
         {
            _loc2_ = _containerDriver.getChildAt(0);
            _loc3_ = _loc1_.carList.indexOf(this);
            if(_loc3_ in _loc1_.carList)
            {
               _loc1_.carList.splice(_loc3_,1);
            }
            if(_loc2_ != null)
            {
               _loc2_.dispatchEvent(new VisitorEvent(VisitorEvent.ON_OUT_WORLD));
            }
            this.parent.removeChild(this);
         }
      }
      
      internal function addAgain(param1:Event) : void
      {
         addEventListener(Event.ENTER_FRAME,MovingCar);
      }
      
      internal function removed(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,MovingCar);
      }
      
      internal function carOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         if(_containerDriver.numChildren > 0)
         {
            _loc2_ = _containerDriver.getChildAt(0);
            if(_loc2_ != null)
            {
               _loc2_.dispatchEvent(new VisitorEvent(VisitorEvent.VISITOR_CLICK));
            }
         }
      }
      
      internal function checkDestroyed(param1:BoothEvent) : void
      {
         leaveWorld();
         if(this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
      
      public function set carType(param1:String) : void
      {
         _carType = param1;
      }
      
      public function get carType() : String
      {
         return _carType;
      }
      
      public function get containerDriver() : MovieClip
      {
         return _containerDriver;
      }
      
      public function set parking(param1:MovieClip) : void
      {
         _parking = param1;
      }
      
      public function get parking() : MovieClip
      {
         return _parking;
      }
      
      public function set onFloor(param1:MovieClip) : void
      {
         _onFloor = param1;
      }
      
      public function get onFloor() : MovieClip
      {
         return _onFloor;
      }
      
      public function set colorCode(param1:uint) : void
      {
         _colorCode = param1;
      }
      
      public function get colorCode() : uint
      {
         return _colorCode;
      }
      
      public function get carHeight() : Number
      {
         return _carHeight;
      }
   }
}

