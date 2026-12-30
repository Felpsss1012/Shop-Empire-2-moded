package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import greensock.TweenLite;
   import greensock.easing.*;
   
   public class Elevator extends Booth
   {
      
      public var elevatorRoom:MovieClip;
      
      public var elevatorBody:ElevatorBody;
      
      public var elevatorWire:MovieClip;
      
      internal var _roomList:* = new Array();
      
      internal var _waitingList:* = new Array();
      
      internal var roomTarget:* = new Array();
      
      internal var expandSymbol:MovieClip;
      
      internal var expandList:* = new Array();
      
      internal var expandIsBelow:Boolean;
      
      internal var expandUp:MovieClip;
      
      internal var expandDown:MovieClip;
      
      internal var isDoorOpened:Boolean;
      
      internal var moveUp:Boolean;
      
      internal var openDoorDelay:int;
      
      internal var visitorContainer:MovieClip;
      
      internal var visitorGoingOut:* = new Array();
      
      internal var visitorWillEnter:* = new Array();
      
      internal var inOutExecute:* = uint;
      
      internal var roomStop:* = Object;
      
      public function Elevator()
      {
         super();
         expandSymbol = new ExpandSymbol();
         expandSymbol.alpha = 0.6;
         expandUp = new UI_ExpandElevator();
         expandDown = new UI_ExpandElevator();
         expandDown.scaleY = -1;
         expandIsBelow = false;
         isDoorOpened = false;
         moveUp = false;
         openDoorDelay = 0;
         inOutExecute = 0;
         var _loc1_:* = getChildIndex(elevatorRoom);
         visitorContainer = new MovieClip();
         visitorContainer.x = elevatorRoom.x;
         visitorContainer.y = elevatorRoom.y;
         addChildAt(visitorContainer,_loc1_ + 1);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         addEventListener(MouseEvent.CLICK,super.boothOnClick);
         addEventListener(MouseEvent.MOUSE_DOWN,beginExpand);
         addEventListener(Event.ENTER_FRAME,movingElevator);
         _roomList.push(elevatorBody);
         _waitingList.push(new Array());
         elevatorBody.gotoAndStop(_boothLevel);
         addEventListener(Event.ENTER_FRAME,checkVisitorInOut);
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      public function InitFromLoad() : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         addEventListener(MouseEvent.CLICK,super.boothOnClick);
         addEventListener(MouseEvent.MOUSE_DOWN,beginExpand);
         addEventListener(Event.ENTER_FRAME,movingElevator);
         addEventListener(Event.ENTER_FRAME,checkVisitorInOut);
      }
      
      internal function beginExpand(param1:MouseEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = _loc2_.globalToLocal(localToGlobal(new Point(0,elevatorWire.y)));
         if(_loc3_.y - elevatorWire.height - 12 > -_loc2_.gameHeight)
         {
            _loc4_ = _loc2_.main.mouseContainer.globalToLocal(localToGlobal(new Point(0,elevatorWire.y - elevatorWire.height - 12)));
            expandUp.x = _loc4_.x;
            expandUp.y = _loc4_.y - 10;
            _loc2_.main.mouseContainer.addChild(expandUp);
         }
         if(_loc3_.y < 0)
         {
            _loc4_ = _loc2_.main.mouseContainer.globalToLocal(localToGlobal(new Point(0,elevatorWire.y)));
            expandDown.x = _loc4_.x;
            expandDown.y = _loc4_.y + 10;
            _loc2_.main.mouseContainer.addChild(expandDown);
         }
         _loc2_.addEventListener(ShopGameEvent.POSITION_CHANGE,changeExpandArrow);
         stage.addEventListener(Event.ENTER_FRAME,expandElevator);
         stage.addEventListener(MouseEvent.MOUSE_UP,finishExpand);
      }
      
      internal function changeExpandArrow(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = _world;
         if(expandUp.parent != null)
         {
            _loc3_ = _loc2_.main.mouseContainer.globalToLocal(localToGlobal(new Point(0,elevatorWire.y - elevatorWire.height - 12)));
            expandUp.x = _loc3_.x;
            expandUp.y = _loc3_.y - 10;
         }
         if(expandDown.parent != null)
         {
            _loc3_ = _loc2_.main.mouseContainer.globalToLocal(localToGlobal(new Point(0,elevatorWire.y)));
            expandDown.x = _loc3_.x;
            expandDown.y = _loc3_.y - 10;
         }
      }
      
      internal function expandElevator(param1:Event) : void
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = globalToLocal(new Point(stage.mouseX,stage.mouseY));
         if(_loc3_.y < elevatorWire.y - elevatorWire.height - 12)
         {
            if(expandSymbol.parent == null)
            {
               _loc2_.main.mouseContainer.addChild(expandSymbol);
            }
            _loc6_ = _loc2_.main.mouseContainer.globalToLocal(localToGlobal(new Point(0,elevatorWire.y - elevatorWire.height - 12)));
            expandSymbol.x = _loc6_.x;
            expandSymbol.y = _loc6_.y;
            expandSymbol.wireSymbol.height = Math.round(Math.abs(_loc3_.y - (elevatorWire.y - elevatorWire.height - 12)) / 12) * 12;
            _loc7_ = Math.floor(expandSymbol.wireSymbol.height / 84);
            if(_loc7_ <= 0)
            {
               expandSymbol.transform.colorTransform = new ColorTransform(1,0,0,expandSymbol.alpha,0,0,0,0);
            }
            else
            {
               if(expandList.length < _loc7_)
               {
                  _loc8_ = new ExpandElevatorSymbol();
                  _loc8_.alpha = 0.6;
                  _loc8_.x = 0;
                  _loc8_.y = -84 * expandList.length;
                  _loc8_.gotoAndStop(_boothLevel);
                  expandSymbol.addChild(_loc8_);
                  expandList.push(_loc8_);
               }
               expandSymbol.transform.colorTransform = new ColorTransform(1,1,1,expandSymbol.alpha,0,0,0,0);
            }
            if(expandList.length > _loc7_)
            {
               _loc9_ = expandList.pop();
               _loc9_.parent.removeChild(_loc9_);
            }
            expandIsBelow = false;
         }
         else if(_loc3_.y > elevatorWire.y)
         {
            if(expandSymbol.parent == null)
            {
               _loc2_.main.mouseContainer.addChild(expandSymbol);
            }
            _loc6_ = _loc2_.main.mouseContainer.globalToLocal(localToGlobal(new Point(0,elevatorWire.y)));
            expandSymbol.x = _loc6_.x;
            expandSymbol.y = _loc6_.y;
            expandSymbol.wireSymbol.height = Math.round(Math.abs(Math.min(globalToLocal(_loc2_.localToGlobal(new Point(0,0))).y,_loc3_.y) - elevatorWire.y) / 12) * 12;
            expandSymbol.wireSymbol.scaleY *= -1;
            _loc7_ = Math.floor(expandSymbol.wireSymbol.height / 84);
            if(_loc7_ <= 0)
            {
               expandSymbol.transform.colorTransform = new ColorTransform(1,0,0,expandSymbol.alpha,0,0,0,0);
            }
            else
            {
               if(expandList.length < _loc7_)
               {
                  _loc8_ = new ExpandElevatorSymbol();
                  _loc8_.alpha = 0.6;
                  _loc8_.x = 0;
                  _loc8_.y = 84 * (expandList.length + 1);
                  _loc8_.gotoAndStop(_boothLevel);
                  expandSymbol.addChild(_loc8_);
                  expandList.push(_loc8_);
               }
               expandSymbol.transform.colorTransform = new ColorTransform(1,1,1,expandSymbol.alpha,0,0,0,0);
            }
            if(expandList.length > _loc7_)
            {
               _loc9_ = expandList.pop();
               _loc9_.parent.removeChild(_loc9_);
            }
            expandIsBelow = true;
         }
         else if(expandSymbol.parent != null)
         {
            if(expandSymbol.parent != null)
            {
               expandSymbol.parent.removeChild(expandSymbol);
            }
         }
         var _loc4_:* = false;
         var _loc5_:* = 0;
         while(_loc5_ < expandList.length)
         {
            if(!_loc4_)
            {
               _loc4_ = !_loc2_.collitionCheck(expandList[_loc5_]);
            }
            if(!_loc4_)
            {
               expandList[_loc5_].transform.colorTransform = new ColorTransform(1,1,1,expandList[_loc5_].alpha,0,0,0,0);
            }
            else
            {
               expandList[_loc5_].transform.colorTransform = new ColorTransform(1,0,0,expandList[_loc5_].alpha,0,0,0,0);
            }
            _loc5_++;
         }
      }
      
      internal function finishExpand(param1:MouseEvent) : void
      {
         var _loc7_:* = undefined;
         if(expandSymbol.parent != null)
         {
            expandSymbol.parent.removeChild(expandSymbol);
         }
         var _loc2_:* = _world;
         var _loc3_:* = false;
         var _loc4_:* = false;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         while(_loc6_ < expandList.length)
         {
            if(!_loc4_)
            {
               if(!_loc3_)
               {
                  _loc3_ = !_loc2_.collitionCheck(expandList[_loc6_]);
               }
               if(!_loc3_)
               {
                  _loc7_ = BoothList.getExpandCost(this.boothLevel - 1);
                  if(_loc2_.cash - _loc5_ >= _loc7_)
                  {
                     addBody(expandIsBelow,true);
                     _loc5_ += _loc7_;
                  }
                  else
                  {
                     _loc2_.showNotification(Notice.NOT_ENOUGH_CASH);
                     _loc4_ = true;
                  }
               }
            }
            expandList[_loc6_].parent.removeChild(expandList[_loc6_]);
            _loc6_++;
         }
         expandList = [];
         if(_loc5_ > 0)
         {
            _loc2_.addCash(-_loc5_);
         }
         if(expandUp.parent != null)
         {
            expandUp.parent.removeChild(expandUp);
         }
         if(expandDown.parent != null)
         {
            expandDown.parent.removeChild(expandDown);
         }
         _loc2_.removeEventListener(ShopGameEvent.POSITION_CHANGE,changeExpandArrow);
         stage.removeEventListener(Event.ENTER_FRAME,expandElevator);
         stage.removeEventListener(MouseEvent.MOUSE_UP,finishExpand);
         dispatchEvent(new BoothEvent(BoothEvent.ELEVATOR_EXPANDED));
      }
      
      override internal function endFlashing() : void
      {
         var _loc3_:Number = _boothLevel + 1;
         _boothLevel = _loc3_;
         dispatchEvent(new BoothEvent(BoothEvent.BEFORE_FLASHING_UPGRADE,_boothLevel));
         var _loc1_:* = 0;
         while(_loc1_ < _roomList.length)
         {
            _roomList[_loc1_].gotoAndStop(_boothLevel);
            _loc1_++;
         }
         TweenLite.to(this,0.5,{
            "tint":null,
            "onStart":initFrame,
            "onComplete":super.completeUpgrade
         });
      }
      
      override internal function initFrame() : void
      {
         dispatchEvent(new BoothEvent(BoothEvent.AFTER_FLASHING_UPGRADE,_boothLevel));
         onUpgrade = false;
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
      }
      
      internal function checkVisitorInOut(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.gameSpeed)
         {
            if(inOutExecute > 0)
            {
               var _loc7_:Number = inOutExecute - 1;
               inOutExecute = _loc7_;
            }
            else if(visitorGoingOut.length > 0)
            {
               _loc4_ = visitorGoingOut.pop();
               removeVisitor(_loc4_);
               inOutExecute = 5;
            }
            else if(visitorWillEnter.length > 0)
            {
               if(!this.maxCapacity())
               {
                  _loc4_ = visitorWillEnter.shift();
                  insertVisitor(_loc4_);
                  inOutExecute = 5;
               }
               else
               {
                  _loc5_ = 0;
                  while(_loc5_ < visitorWillEnter.length)
                  {
                     visitorWillEnter[_loc5_].waitingElevatorAgain();
                     _loc5_++;
                  }
                  visitorWillEnter = [];
               }
            }
            _loc3_++;
         }
      }
      
      internal function addBody(param1:Boolean = false, param2:Boolean = false) : *
      {
         var _loc3_:* = new ElevatorBody();
         _loc3_.gotoAndStop(_boothLevel);
         if(!param1)
         {
            _loc3_.y = _roomList[_roomList.length - 1].y - 72 - 12;
            _roomList.push(_loc3_);
            _waitingList.push(new Array());
         }
         else
         {
            _loc3_.y = _roomList[0].y + 72 + 12;
            _roomList.unshift(_loc3_);
            _waitingList.unshift(new Array());
         }
         this.addChild(_loc3_);
         elevatorWire.y = _roomList[0].y;
         elevatorWire.height = this.height;
         var _loc4_:* = _world;
         var _loc5_:* = _loc4_.globalToLocal(localToGlobal(new Point(_loc3_.x,_loc3_.y)));
         var _loc6_:* = new ElevatorBody();
         _loc6_.x = _loc5_.x;
         _loc6_.y = _loc5_.y;
         _loc4_.removeEmptyAndPillar(_loc6_);
         _loc4_.createPillar(_loc6_);
         _loc4_.createFloor(_loc6_);
         if(param2)
         {
            checkRelation(_loc3_);
         }
      }
      
      internal function checkRelation(param1:MovieClip) : void
      {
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
         var _loc2_:* = _world;
         var _loc3_:* = _loc2_.boothList.concat(_loc2_.atmList.concat(_loc2_.restroomList));
         var _loc4_:Array = [];
         var _loc5_:* = 0;
         var _loc6_:* = 2;
         if(_loc2_.hall != null)
         {
            _loc3_.push(_loc2_.hall);
         }
         var _loc7_:* = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc8_ = _loc3_[_loc7_];
            if(_loc8_ != this)
            {
               _loc9_ = _loc2_.globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
               _loc10_ = _loc9_.x;
               _loc11_ = _loc8_.x;
               if(_loc8_.colArea != null)
               {
                  _loc12_ = _loc8_.colArea;
               }
               else if(_loc8_ is Hall)
               {
                  _loc12_ = _loc8_.hallColArea;
               }
               else if(_loc8_ is FacilityRestroom)
               {
                  _loc12_ = _loc8_;
               }
               else
               {
                  _loc12_ = null;
               }
               if(param1.x < _loc8_.x)
               {
                  _loc10_ += this.width / 2;
                  _loc11_ -= _loc12_.width / 2;
               }
               else
               {
                  _loc10_ -= this.width / 2;
                  _loc11_ += _loc12_.width / 2;
               }
               if(Math.abs(_loc10_ - _loc11_) <= 84)
               {
                  if(_loc9_.y == _loc8_.y)
                  {
                     _loc13_ = ComboList.getRelationOf(Utility.getClass(this),Utility.getClass(_loc8_));
                     if(_loc13_ != 0)
                     {
                        if(_loc10_ < _loc11_)
                        {
                           _loc14_ = _loc10_ + Math.abs(_loc10_ - _loc11_) / 2;
                        }
                        else
                        {
                           _loc14_ = _loc11_ + Math.abs(_loc10_ - _loc11_) / 2;
                        }
                        _loc4_.push({
                           "related":_loc8_,
                           "mod":_loc13_,
                           "pos":new Point(_loc14_,_loc8_.y - 36)
                        });
                     }
                     _loc5_++;
                  }
               }
            }
            if(_loc5_ >= _loc6_)
            {
               break;
            }
            _loc7_++;
         }
         while(_loc4_.length > 0)
         {
            _loc15_ = _loc4_.shift();
            if(_loc15_.mod != 0)
            {
               _loc16_ = _loc15_.mod > 0 ? new fxgoodrelation() : new fxbadrelation();
               _loc16_.x = _loc15_.pos.x;
               _loc16_.y = _loc15_.pos.y;
               _loc2_.containerBonus.addChild(_loc16_);
               _loc17_ = _loc16_.y - 50;
               if(_loc15_.mod > 0)
               {
                  TweenLite.to(_loc16_,0.8,{
                     "y":_loc17_,
                     "ease":Linear.easeNone,
                     "onComplete":TweenLite.to,
                     "onCompleteParams":[_loc16_,0.4,{
                        "y":_loc17_ - 25,
                        "alpha":0,
                        "ease":Linear.easeNone,
                        "onComplete":_loc16_.parent.removeChild,
                        "onCompleteParams":[_loc16_]
                     }]
                  });
               }
               else
               {
                  TweenLite.from(_loc16_,0.4,{
                     "y":_loc17_,
                     "onComplete":TweenLite.to,
                     "onCompleteParams":[_loc16_,0.4,{
                        "delay":0.4,
                        "alpha":0,
                        "ease":Linear.easeNone,
                        "onComplete":_loc16_.parent.removeChild,
                        "onCompleteParams":[_loc16_]
                     }]
                  });
               }
            }
            _loc2_.boothPopularity += _loc15_.mod * 0.8;
         }
      }
      
      internal function hitElevatorBody(param1:DisplayObject) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:* = 0;
         while(_loc3_ < _roomList.length)
         {
            if(param1.hitTestObject(_roomList[_loc3_]))
            {
               _loc2_ = true;
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get roomList() : Array
      {
         return _roomList;
      }
      
      public function get waitingList() : Array
      {
         return _waitingList;
      }
      
      internal function movingElevator(param1:Event) : void
      {
         var _loc5_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         if(_loc2_.checkUpgradeByName("Strong Wire"))
         {
            _loc3_ = 1;
         }
         var _loc4_:* = 0;
         while(_loc4_ < _loc2_.gameSpeed)
         {
            if(roomTarget.length > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < _boothLevel + _loc3_)
               {
                  if(!isDoorOpened)
                  {
                     isDoorOpened = checkRoomTarget();
                  }
                  if(isDoorOpened)
                  {
                     break;
                  }
                  if(elevatorRoom.y >= _roomList[0].y)
                  {
                     moveUp = true;
                  }
                  else if(elevatorRoom.y <= _roomList[_roomList.length - 1].y)
                  {
                     moveUp = false;
                  }
                  if(moveUp)
                  {
                     elevatorRoom.y -= 2;
                  }
                  else
                  {
                     elevatorRoom.y += 2;
                  }
                  visitorContainer.y = elevatorRoom.y;
                  _loc5_++;
               }
            }
            _loc4_++;
         }
      }
      
      internal function checkRoomTarget() : Boolean
      {
         var _loc3_:* = undefined;
         var _loc1_:* = false;
         var _loc2_:* = 0;
         while(_loc2_ < roomTarget.length)
         {
            _loc3_ = roomTarget[_loc2_];
            if(elevatorRoom.y == _loc3_.y)
            {
               elevatorDoorOpen(_loc3_);
               _loc1_ = true;
               break;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      internal function elevatorDoorOpen(param1:MovieClip) : void
      {
         param1.addEventListener(Event.ENTER_FRAME,DoorOpenAnimation);
      }
      
      internal function DoorOpenAnimation(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.parent != null)
         {
            _loc3_ = _world;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.gameSpeed * _boothLevel)
            {
               --_loc2_.doorLeft.x;
               ++_loc2_.doorRight.x;
               if(_loc2_.doorLeft.x <= 10 && _loc2_.doorRight.x >= 10)
               {
                  _loc5_ = roomTarget.indexOf(_loc2_);
                  if(_loc5_ >= 0)
                  {
                     _loc6_ = roomTarget.splice(_loc5_,1);
                     roomStop = _loc6_[0];
                  }
                  openDoorDelay = 10;
                  _loc2_.addEventListener(Event.ENTER_FRAME,delayAfterOpen);
                  _loc2_.removeEventListener(Event.ENTER_FRAME,DoorOpenAnimation);
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            _loc2_.removeEventListener(Event.ENTER_FRAME,DoorOpenAnimation);
         }
      }
      
      internal function delayAfterOpen(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.parent != null)
         {
            _loc3_ = _world;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.gameSpeed)
            {
               if(openDoorDelay < 0)
               {
                  roomStop = null;
                  _loc2_.addEventListener(Event.ENTER_FRAME,DoorCloseAnimation);
                  _loc2_.removeEventListener(Event.ENTER_FRAME,delayAfterOpen);
                  break;
               }
               if(canBeEntered())
               {
                  if(visitorGoingOut.length <= 0 && (this.maxCapacity() || visitorWillEnter.length <= 0))
                  {
                     var _loc6_:int = int(openDoorDelay - 1);
                     openDoorDelay = _loc6_;
                  }
               }
               else
               {
                  _loc6_ = int(openDoorDelay - 1);
                  openDoorDelay = _loc6_;
               }
               _loc4_++;
            }
         }
         else
         {
            _loc2_.removeEventListener(Event.ENTER_FRAME,delayAfterOpen);
         }
      }
      
      internal function DoorCloseAnimation(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.parent != null)
         {
            _loc3_ = _world;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.gameSpeed * _boothLevel)
            {
               ++_loc2_.doorLeft.x;
               --_loc2_.doorRight.x;
               if(_loc2_.doorLeft.x >= 0 && _loc2_.doorRight.x <= 0)
               {
                  checkRoomMove();
                  isDoorOpened = false;
                  _loc2_.removeEventListener(Event.ENTER_FRAME,DoorCloseAnimation);
                  dispatchEvent(new BoothEvent(BoothEvent.DOOR_CLOSED));
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            _loc2_.removeEventListener(Event.ENTER_FRAME,DoorOpenAnimation);
         }
      }
      
      internal function checkRoomMove() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(roomTarget.length > 0)
         {
            _loc1_ = elevatorRoom.y > roomTarget[0].y;
            _loc2_ = false;
            _loc3_ = 1;
            while(_loc3_ < roomTarget.length)
            {
               if(elevatorRoom.y > roomTarget[_loc3_].y)
               {
                  if(!_loc1_)
                  {
                     _loc2_ = true;
                     break;
                  }
               }
               else if(elevatorRoom.y < roomTarget[_loc3_].y)
               {
                  if(_loc1_)
                  {
                     _loc2_ = true;
                     break;
                  }
               }
               _loc3_++;
            }
            if(!_loc2_)
            {
               moveUp = _loc1_;
            }
         }
      }
      
      public function applyRoomTarget(param1:MovieClip) : void
      {
         if(param1 != null)
         {
            if(roomTarget.indexOf(param1) < 0)
            {
               if(roomStop != param1)
               {
                  roomTarget.push(param1);
               }
            }
            if(roomTarget.length == 1)
            {
               if(roomTarget[0].y > elevatorRoom.y)
               {
                  moveUp = false;
               }
               else if(roomTarget[0].y < elevatorRoom.y)
               {
                  moveUp = true;
               }
            }
         }
      }
      
      public function roomTargetIsAvailable(param1:MovieClip) : Boolean
      {
         return roomTarget.indexOf(param1) >= 0;
      }
      
      public function canBeEntered() : Boolean
      {
         return openDoorDelay > 0 && openDoorDelay < 10;
      }
      
      public function justOpen() : Boolean
      {
         return openDoorDelay >= 10;
      }
      
      public function insertVisitor(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         param1.x = Math.random() * 10 - 5;
         param1.y = 0;
         _visitorList.push(param1);
         visitorContainer.addChild(param1);
         var _loc2_:* = visitorWillEnter.indexOf(param1);
         if(_loc2_ >= 0)
         {
            visitorWillEnter.splice(_loc2_,1);
         }
         var _loc3_:* = 0;
         while(_loc3_ < _waitingList)
         {
            _loc4_ = _waitingList[_loc3_].indexOf(param1);
            if(_loc4_ in _waitingList)
            {
               _waitingList.splice(_loc4_,1);
            }
            _loc3_++;
         }
         param1.dispatchEvent(new VisitorEvent(VisitorEvent.ENTER_ELEVATOR,this));
         dispatchEvent(new BoothEvent(BoothEvent.VISITOR_UPDATE));
      }
      
      public function visitorExit(param1:MovieClip) : void
      {
         if(visitorGoingOut.indexOf(param1) < 0)
         {
            visitorGoingOut.push(param1);
         }
      }
      
      public function visitorEnter(param1:MovieClip) : void
      {
         if(visitorWillEnter.indexOf(param1) < 0)
         {
            visitorWillEnter.push(param1);
         }
      }
      
      public function cancelInsert(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = visitorWillEnter.indexOf(param1);
         if(_loc2_ >= 0)
         {
            visitorWillEnter.splice(_loc2_,1);
         }
         var _loc3_:* = 0;
         while(_loc3_ < _waitingList)
         {
            _loc4_ = _waitingList[_loc3_].indexOf(param1);
            if(_loc4_ in _waitingList)
            {
               _waitingList.splice(_loc4_,1);
            }
            _loc3_++;
         }
      }
      
      public function removeVisitor(param1:MovieClip) : void
      {
         var _loc2_:* = _world;
         var _loc3_:* = new Point(0,0);
         if(param1.parent != null)
         {
            _loc3_ = _loc2_.globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         }
         param1.x = _loc3_.x;
         param1.y = _loc3_.y;
         var _loc4_:* = null;
         var _loc5_:* = 0;
         while(_loc5_ < _loc2_.floorList.length)
         {
            if(param1.y == _loc2_.floorList[_loc5_].y)
            {
               _loc4_ = _loc2_.floorList[_loc5_];
               break;
            }
            _loc5_++;
         }
         param1.onFloor = _loc4_;
         _loc2_.containerVisitor[_loc2_.floorList.indexOf(param1.onFloor) + 1].addChild(param1);
         var _loc6_:* = _visitorList.indexOf(param1);
         if(_loc6_ >= 0)
         {
            _visitorList.splice(_loc6_,1);
         }
         _loc6_ = visitorGoingOut.indexOf(param1);
         if(_loc6_ >= 0)
         {
            visitorGoingOut.splice(_loc6_,1);
         }
         param1.dispatchEvent(new VisitorEvent(VisitorEvent.OUT_ELEVATOR,this));
         dispatchEvent(new BoothEvent(BoothEvent.VISITOR_UPDATE));
      }
      
      public function getRoomFloorIndex(param1:int) : int
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = new Point(0,0);
         if(_roomList[param1].parent != null)
         {
            _loc3_ = _loc2_.globalToLocal(_roomList[param1].parent.localToGlobal(new Point(_roomList[param1].x,_roomList[param1].y)));
         }
         var _loc4_:* = 0;
         if(_loc3_.y != 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc2_.floorList.length)
            {
               _loc6_ = _loc2_.floorList[_loc5_];
               if(_loc3_.y == _loc6_.y)
               {
                  _loc4_ = _loc5_ + 1;
                  break;
               }
               _loc5_++;
            }
         }
         return _loc4_;
      }
      
      public function canAccessFloor(param1:MovieClip) : Boolean
      {
         var _loc5_:* = undefined;
         var _loc2_:* = false;
         var _loc3_:* = _world;
         var _loc4_:* = 0;
         while(_loc4_ < _roomList.length)
         {
            _loc5_ = _loc3_.globalToLocal(_roomList[_loc4_].parent.localToGlobal(new Point(_roomList[_loc4_].x,_roomList[_loc4_].y)));
            if(param1 == null)
            {
               _loc2_ = _loc5_.y == 0;
            }
            else
            {
               _loc2_ = _loc5_.y == param1.y;
            }
            if(_loc2_)
            {
               break;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      override public function getMaxCapacity() : Number
      {
         var _loc1_:* = _world;
         var _loc2_:* = BoothList.getMaxVisitor(Utility.getClass(this),_boothLevel - 1);
         if(_loc1_.checkUpgradeByName("Deluxe Elevator"))
         {
            _loc2_ *= 2;
         }
         return _loc2_;
      }
      
      public function willBeEnteredBy(param1:Object) : Boolean
      {
         return visitorWillEnter.indexOf(param1) >= 0;
      }
   }
}

