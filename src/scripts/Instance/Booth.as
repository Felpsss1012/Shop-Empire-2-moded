package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.MovieClip;
   import flash.events.*;
   import flash.geom.*;
   import flash.media.*;
   import greensock.TweenLite;
   
   public class Booth extends ShopEmpireObject
   {
      
      public var body:MovieClip;
      
      public var colArea:MovieClip;
      
      public const MAX_LEVEL:* = 3;
      
      public const TOTAL_LOCKED:* = 10;
      
      protected var _boothOpen:Boolean = true;
      
      protected var _boothBroken:Number = 0;
      
      protected var _doorOpen:Boolean = false;
      
      protected var _brokenTreshold:Number = 70;
      
      protected var _boothName:String = "";
      
      protected var _boothLevel:uint = 1;
      
      protected var _boothIsBroken:Boolean;
      
      protected var _visitorList:Array = new Array();
      
      protected var _banditList:Array = new Array();
      
      protected var _banditInside:Array = new Array();
      
      protected var _onFloor:MovieClip;
      
      protected var _lockedDoor:uint;
      
      protected var toLongHold:Boolean;
      
      protected var _alarmTrigger:Boolean = false;
      
      protected var alarmDisfunction:MovieClip;
      
      protected var _visitorVisit:Number = 0;
      
      protected var _revenue:Number = 0;
      protected var _priceModifier:Number = 1;  // 9.10 et.3: modificador de preco (1 = normal, salvo no save)
      
      protected var _upgradeAble:Boolean = true;
      
      internal var _technicianDuty:MovieClip;
      
      internal var _serveTime:Number = 10;
      
      internal var holdCounter:int;
      
      internal var onUpgrade:Boolean;
      
      protected var _extraContainer:MovieClip = new MovieClip();
      
      internal var closeDoorIsOpen:Boolean;
      
      internal var closeDoorIsClose:Boolean;
      
      internal var _hasConversation:Boolean;
      
      internal var openDoorStat:Boolean;
      
      internal var closeDoorStat:Boolean;
      
      internal var alarmChannel:SoundChannel = new SoundChannel();
      
      internal var alarmTransform:SoundTransform = new SoundTransform();
      
      internal var theRoot:Object;
      
      public function Booth()
      {
         stop();
         addChild(_extraContainer);
         holdCounter = 0;
         toLongHold = false;
         onUpgrade = false;
         closeDoorIsOpen = false;
         closeDoorIsClose = false;
         openDoorStat = false;
         closeDoorStat = false;
         addEventListener(MouseEvent.MOUSE_DOWN,boothOnMouseDown);
         alarmDisfunction = new legendalarmdisfunction();
         super();
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         var _loc3_:* = _world;
         colArea.addEventListener(MouseEvent.CLICK,boothOnClick);
         gotoAndStop(_boothLevel);
         addEventListener(Event.ENTER_FRAME,firstInit);
         _loc3_.addEventListener(ShopGameEvent.UPDATE,tick);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      internal function firstInit(param1:Event) : void
      {
         if(body != null)
         {
            body.mouseEnabled = false;
            body.mouseChildren = false;
            if(_boothOpen)
            {
               body.gotoAndStop("Open");
            }
            else
            {
               body.gotoAndStop("Close");
            }
            addChild(_extraContainer);
            removeEventListener(Event.ENTER_FRAME,firstInit);
         }
      }
      
      internal function removed(param1:Event) : void
      {
         var _loc2_:* = _world;
         colArea.removeEventListener(MouseEvent.CLICK,boothOnClick);
         removeEventListener(Event.ENTER_FRAME,firstInit);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         if(alarmDisfunction.parent != null)
         {
            alarmDisfunction.parent.removeChild(alarmDisfunction);
         }
         stopAlarm();
      }
      
      internal function boothOnMouseDown(param1:MouseEvent) : void
      {
         addEventListener(Event.ENTER_FRAME,countToLong);
         stage.addEventListener(MouseEvent.MOUSE_UP,resetToLong);
      }
      
      internal function countToLong(param1:Event) : void
      {
         var _loc3_:int = int(holdCounter + 1);
         holdCounter = _loc3_;
         if(holdCounter > 7)
         {
            toLongHold = true;
            removeEventListener(Event.ENTER_FRAME,countToLong);
         }
      }
      
      internal function resetToLong(param1:MouseEvent) : void
      {
         addEventListener(Event.ENTER_FRAME,countDownToLong);
         removeEventListener(Event.ENTER_FRAME,countToLong);
         stage.removeEventListener(MouseEvent.MOUSE_UP,resetToLong);
      }
      
      internal function countDownToLong(param1:Event) : void
      {
         var _loc3_:int = int(holdCounter - 1);
         holdCounter = _loc3_;
         if(holdCounter <= 0)
         {
            holdCounter = 0;
            toLongHold = false;
            removeEventListener(Event.ENTER_FRAME,countDownToLong);
         }
      }
      
      public function openTheDoor() : void
      {
         if(!openDoorStat)
         {
            openDoorStat = true;
            addEventListener(Event.ENTER_FRAME,CheckDoorOpen);
         }
      }
      
      internal function CheckDoorOpen(param1:Event) : void
      {
         if(body)
         {
            if(_boothOpen)
            {
               if(body.door)
               {
                  body.door.openTheDoor();
               }
               else
               {
                  dispatchEvent(new BoothEvent(BoothEvent.DOOR_OPENED));
               }
            }
            else if(this is BoothSushi || this.body.closedDoor != null)
            {
               addEventListener(Event.ENTER_FRAME,ClosedDoorOnOpen);
            }
            else if(body.door)
            {
               body.door.openTheDoor();
            }
            else
            {
               dispatchEvent(new BoothEvent(BoothEvent.DOOR_OPENED));
            }
            openDoorStat = false;
            addEventListener(BoothEvent.DOOR_OPENED,DoorOnOpen);
            removeEventListener(Event.ENTER_FRAME,CheckDoorOpen);
         }
      }
      
      internal function ClosedDoorOnOpen(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.gameSpeed)
         {
            closeDoorIsOpen = true;
            if(this is BoothSushi)
            {
               _loc4_ = this.body.OPEN_RIGHT_POS - this.body.CLOSE_RIGHT_POS;
               _loc5_ = this.body.OPEN_LEFT_POS - this.body.CLOSE_LEFT_POS;
               this.body.rightDoor.x += _loc4_ / 12;
               this.body.leftDoor.x += _loc5_ / 12;
               if(this.body.rightDoor.x >= this.body.OPEN_RIGHT_POS && this.body.leftDoor.x <= this.body.OPEN_LEFT_POS)
               {
                  this.body.rightDoor.x = this.body.OPEN_RIGHT_POS;
                  this.body.leftDoor.x = this.body.OPEN_LEFT_POS;
                  removeEventListener(Event.ENTER_FRAME,ClosedDoorOnOpen);
                  closeDoorIsOpen = false;
                  dispatchEvent(new BoothEvent(BoothEvent.DOOR_OPENED));
                  break;
               }
            }
            else if(this.body.closedDoor != null)
            {
               _loc6_ = this.body.OPEN_POS;
               this.body.closedDoor.y += _loc6_ / 12;
               if(this.body.closedDoor.y <= this.body.OPEN_POS)
               {
                  this.body.closedDoor.y = this.body.OPEN_POS;
                  removeEventListener(Event.ENTER_FRAME,ClosedDoorOnOpen);
                  closeDoorIsOpen = false;
                  dispatchEvent(new BoothEvent(BoothEvent.DOOR_OPENED));
                  break;
               }
            }
            _loc3_++;
         }
      }
      
      internal function ClosedDoorOnClose(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.gameSpeed)
         {
            if(!closeDoorIsOpen)
            {
               closeDoorIsClose = true;
               if(this is BoothSushi)
               {
                  _loc4_ = this.body.OPEN_RIGHT_POS - this.body.CLOSE_RIGHT_POS;
                  _loc5_ = this.body.OPEN_LEFT_POS - this.body.CLOSE_LEFT_POS;
                  this.body.rightDoor.x -= _loc4_ / 12;
                  this.body.leftDoor.x -= _loc5_ / 12;
                  if(this.body.rightDoor.x <= this.body.CLOSE_RIGHT_POS && this.body.leftDoor.x >= this.body.CLOSE_LEFT_POS)
                  {
                     this.body.rightDoor.x = this.body.CLOSE_RIGHT_POS;
                     this.body.leftDoor.x = this.body.CLOSE_LEFT_POS;
                     removeEventListener(Event.ENTER_FRAME,ClosedDoorOnClose);
                     closeDoorIsClose = false;
                     break;
                  }
               }
               else if(this.body.closedDoor != null)
               {
                  _loc6_ = this.body.OPEN_POS;
                  this.body.closedDoor.y -= _loc6_ / 12;
                  if(this.body.closedDoor.y >= 0)
                  {
                     this.body.closedDoor.y = 0;
                     removeEventListener(Event.ENTER_FRAME,ClosedDoorOnClose);
                     closeDoorIsClose = false;
                     break;
                  }
               }
            }
            _loc3_++;
         }
      }
      
      internal function closedDoorOpened() : void
      {
         dispatchEvent(new BoothEvent(BoothEvent.DOOR_OPENED));
      }
      
      public function closeTheDoor() : void
      {
         if(!closeDoorStat)
         {
            closeDoorStat = true;
            addEventListener(Event.ENTER_FRAME,CheckDoorClose);
         }
      }
      
      internal function CheckDoorClose(param1:Event) : void
      {
         if(body)
         {
            if(_boothOpen)
            {
               if(body.door)
               {
                  body.door.closeTheDoor();
               }
               else
               {
                  dispatchEvent(new BoothEvent(BoothEvent.DOOR_CLOSED));
               }
            }
            else if(this is BoothSushi || this.body.closedDoor != null)
            {
               addEventListener(Event.ENTER_FRAME,ClosedDoorOnClose);
            }
            else if(body.door)
            {
               body.door.closeTheDoor();
            }
            closeDoorStat = false;
            addEventListener(BoothEvent.DOOR_CLOSED,DoorOnClose);
            removeEventListener(Event.ENTER_FRAME,CheckDoorClose);
         }
      }
      
      internal function DoorOnOpen(param1:BoothEvent) : void
      {
         removeEventListener(BoothEvent.DOOR_OPENED,DoorOnOpen);
      }
      
      internal function DoorOnClose(param1:BoothEvent) : void
      {
         removeEventListener(BoothEvent.DOOR_CLOSED,DoorOnClose);
      }
      
      internal function boothOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         if(!toLongHold)
         {
            _loc2_ = _world;
            if(_loc2_.buildSymbol == null && _loc2_.hireSymbol == null)
            {
               dispatchEvent(new BoothEvent(BoothEvent.BOOTH_CLICK));
            }
         }
      }
      
      public function upgradeBooth() : void
      {
         dispatchEvent(new BoothEvent(BoothEvent.BEGIN_UPGRADE,_boothLevel));
         onUpgrade = true;
         TweenLite.to(this,0.25,{
            "tint":16777215,
            "onComplete":endFlashing
         });
      }
      
      internal function endFlashing() : void
      {
         var _loc2_:Number = _boothLevel + 1;
         _boothLevel = _loc2_;
         dispatchEvent(new BoothEvent(BoothEvent.BEFORE_FLASHING_UPGRADE,_boothLevel));
         gotoAndStop(_boothLevel);
         TweenLite.to(this,0.5,{
            "tint":null,
            "onStart":initFrame,
            "onComplete":completeUpgrade
         });
      }
      
      internal function initFrame() : void
      {
         body.mouseEnabled = false;
         body.mouseChildren = false;
         dispatchEvent(new BoothEvent(BoothEvent.AFTER_FLASHING_UPGRADE,_boothLevel));
         onUpgrade = false;
         if(_boothOpen)
         {
            if(_boothIsBroken)
            {
               body.gotoAndPlay("Broken");
            }
            else
            {
               body.gotoAndStop("Open");
            }
         }
         else
         {
            body.gotoAndStop("Close");
         }
         if(_alarmTrigger)
         {
            ShopFilter.flashing(this.body);
         }
         addChild(_extraContainer);
      }
      
      internal function completeUpgrade() : void
      {
         dispatchEvent(new BoothEvent(BoothEvent.END_UPGRADE,_boothLevel));
      }
      
      internal function tick(param1:ShopGameEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = _world;
         if(!(this is FacilityTerrace))
         {
            if(!onUpgrade)
            {
               if(_boothOpen)
               {
                  if(theRoot.dayPass > 7)
                  {
                     _loc3_ = (Math.random() * 5 + 5) / (50 * _boothLevel) * (0.3 * theRoot.numberCountryData());
                     if(_loc2_.checkUpgradeByName("Generator Set"))
                     {
                        _loc3_ *= 0.75;
                     }
                     boothBroken += _loc3_;
                  }
               }
               if(_loc2_.gameHour >= DefaultSetting.HOUR_CLOSE || _loc2_.gameHour < DefaultSetting.HOUR_OPEN)
               {
                  if(_boothOpen)
                  {
                     if(_visitorList.length <= 0)
                     {
                        _boothOpen = false;
                        body.gotoAndStop("Close");
                     }
                  }
               }
               else if(!_boothOpen)
               {
                  if(_loc2_.gameHour >= DefaultSetting.HOUR_OPEN + 1 || Calculate.chance(_loc2_.gameMinute / 60 * 100))
                  {
                     _boothOpen = true;
                     body.gotoAndStop("Open");
                  }
               }
               checkIceCreamServe();
            }
            if(!_boothOpen)
            {
               if(_banditList.length <= 0)
               {
                  if(lockedDoor < TOTAL_LOCKED)
                  {
                     if(Calculate.chance(50))
                     {
                        var _loc5_:Number = _lockedDoor + 1;
                        _lockedDoor = _loc5_;
                     }
                  }
               }
            }
            checkAlarmDisfunction();
         }
      }
      
      internal function checkAlarmDisfunction() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(boothIsBroken && !_boothOpen)
         {
            if(alarmDisfunction.parent == null)
            {
               _loc1_ = _world;
               _loc2_ = new Point();
               if(body)
               {
                  _loc2_ = _loc1_.globalToLocal(body.localToGlobal(new Point(body.enterance.x,body.enterance.y - body.enterance.height)));
               }
               alarmDisfunction.x = _loc2_.x;
               alarmDisfunction.y = _loc2_.y;
               _loc1_.containerLegend.addChild(alarmDisfunction);
            }
         }
         else if(alarmDisfunction.parent != null)
         {
            alarmDisfunction.parent.removeChild(alarmDisfunction);
         }
      }
      
      internal function checkIceCreamServe() : void
      {
         if(this is BoothIceCream)
         {
            if(_visitorList.length > 0)
            {
               if(_serveTime > 0)
               {
                  _serveTime -= Math.random() * _boothLevel + 1;
               }
               else
               {
                  dispatchEvent(new BoothEvent(BoothEvent.ICE_CREAM_SERVE,_boothLevel));
               }
            }
         }
      }
      
      public function destroy() : Boolean
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = true;
         if(this is FacilityEscalator)
         {
            _loc3_ = this.parent;
            _loc4_ = _loc1_.containerBEscalator.indexOf(_loc3_) >= 0;
            if(_loc4_)
            {
               _loc2_ = _loc3_.numChildren > 1;
            }
         }
         if(_loc2_)
         {
            _loc5_ = 0;
            while(_loc5_ < _visitorList.length)
            {
               if(_visitorList[_loc5_].visible)
               {
                  if(_visitorList[_loc5_].parent != null)
                  {
                     _loc6_ = _loc1_.globalToLocal(_visitorList[_loc5_].parent.localToGlobal(new Point(_visitorList[_loc5_].x,_visitorList[_loc5_].y)));
                     _visitorList[_loc5_].x = _loc6_.x;
                     _visitorList[_loc5_].y = _loc6_.y;
                     _visitorList[_loc5_].correctFloor();
                     _loc1_.containerVisitor[_loc1_.floorList.indexOf(_onFloor) + 1].addChild(_visitorList[_loc5_]);
                  }
               }
               else if(_visitorList[_loc5_].parent != null)
               {
                  _loc6_ = _loc1_.globalToLocal(_visitorList[_loc5_].parent.localToGlobal(new Point(_visitorList[_loc5_].x,_visitorList[_loc5_].y)));
                  _visitorList[_loc5_].x = _loc6_.x;
                  _visitorList[_loc5_].y = _loc6_.y;
                  _visitorList[_loc5_].correctFloor();
                  _visitorList[_loc5_].x = this.x + Math.round(Math.random() * this.colArea.width - this.colArea.width / 2);
                  _loc1_.containerVisitor[_loc1_.floorList.indexOf(_onFloor) + 1].addChild(_visitorList[_loc5_]);
               }
               _loc5_++;
            }
            _visitorList = [];
            dispatchEvent(new BoothEvent(BoothEvent.DESTROYED));
            _loc1_.miscInReport += _revenue;
            this.parent.removeChild(this);
         }
         else
         {
            _loc1_.showNotification(Notice.CANT_DESTROY);
         }
         return _loc2_;
      }
      
      public function needToRepair() : Boolean
      {
         return _boothBroken >= _brokenTreshold - 10;
      }
      
      public function set boothBroken(param1:Number) : void
      {
         _boothBroken = Math.min(100,param1);
         _boothIsBroken = _boothBroken >= _brokenTreshold;
         if(_boothBroken >= _brokenTreshold)
         {
            if(body)
            {
               if(body.currentLabel == "Open")
               {
                  body.gotoAndPlay("Broken");
               }
            }
         }
         else if(_boothOpen)
         {
            if(body)
            {
               if(body.currentLabel != "Open")
               {
                  body.gotoAndStop("Open");
               }
            }
         }
      }
      
      public function get boothBroken() : Number
      {
         return _boothBroken;
      }
      
      public function set visitorList(param1:Array) : void
      {
         _visitorList = param1;
      }
      
      public function get visitorList() : Array
      {
         return _visitorList;
      }
      
      public function set banditList(param1:Array) : void
      {
         _banditList = param1;
      }
      
      public function get banditList() : Array
      {
         return _banditList;
      }
      
      public function set banditInside(param1:Array) : void
      {
         _banditInside = param1;
      }
      
      public function get banditInside() : Array
      {
         return _banditInside;
      }
      
      public function set boothLevel(param1:uint) : void
      {
         if(param1 <= 0)
         {
            _boothLevel = 1;
         }
         else
         {
            _boothLevel = param1;
         }
      }
      
      public function get boothLevel() : uint
      {
         return _boothLevel;
      }
      
      public function get boothIsBroken() : Boolean
      {
         return _boothIsBroken;
      }
      
      public function set boothOpen(param1:Boolean) : void
      {
         _boothOpen = param1;
         if(_boothOpen)
         {
            lockedDoor = 0;
            body.gotoAndStop("Open");
         }
         else
         {
            lockedDoor = TOTAL_LOCKED;
            body.gotoAndStop("Close");
         }
      }
      
      public function get boothOpen() : Boolean
      {
         return _boothOpen;
      }
      
      public function set onFloor(param1:MovieClip) : void
      {
         _onFloor = param1;
      }
      
      public function get onFloor() : MovieClip
      {
         return _onFloor;
      }
      
      public function set extraContainer(param1:MovieClip) : void
      {
         _extraContainer = param1;
      }
      
      public function get extraContainer() : MovieClip
      {
         return _extraContainer;
      }
      
      public function set technicianDuty(param1:MovieClip) : void
      {
         _technicianDuty = param1;
      }
      
      public function get technicianDuty() : MovieClip
      {
         return _technicianDuty;
      }
      
      public function set lockedDoor(param1:uint) : void
      {
         _lockedDoor = param1;
      }
      
      public function get lockedDoor() : uint
      {
         return _lockedDoor;
      }
      
      public function set alarmTrigger(param1:Boolean) : void
      {
         if(param1 && !_alarmTrigger)
         {
            ShopFilter.flashing(this.body);
            playAlarm();
         }
         _alarmTrigger = param1;
         if(!_alarmTrigger)
         {
            ShopFilter.stopFlashing(this.body);
            stopAlarm();
         }
      }
      
      internal function playAlarm() : void
      {
         _world.removeEventListener(ShopGameEvent.POSITION_CHANGE,posAlarmChange);
         alarmChannel.removeEventListener(Event.SOUND_COMPLETE,alarmCompleteCheck);
         var _loc1_:* = new SFXAlarm();
         var _loc2_:* = getDistanceMod();
         alarmTransform.volume = theRoot.sfxVolume * _loc2_;
         alarmChannel = _loc1_.play(0,0,alarmTransform);
         alarmChannel.addEventListener(Event.SOUND_COMPLETE,alarmCompleteCheck);
         _world.addEventListener(ShopGameEvent.POSITION_CHANGE,posAlarmChange);
         theRoot.addEventListener(ShopGameEvent.SFX_VOLUME_CHANGE,changeVolume);
      }
      
      internal function changeVolume(param1:ShopGameEvent) : void
      {
         var _loc2_:* = getDistanceMod();
         alarmTransform.volume = theRoot.sfxVolume * _loc2_;
         alarmChannel.soundTransform = alarmTransform;
      }
      
      internal function stopAlarm() : void
      {
         theRoot.removeEventListener(ShopGameEvent.SFX_VOLUME_CHANGE,changeVolume);
         _world.removeEventListener(ShopGameEvent.POSITION_CHANGE,posAlarmChange);
         alarmChannel.removeEventListener(Event.SOUND_COMPLETE,alarmCompleteCheck);
         alarmChannel.stop();
      }
      
      internal function posAlarmChange(param1:ShopGameEvent) : void
      {
         var _loc2_:* = getDistanceMod();
         alarmTransform.volume = theRoot.sfxVolume * _loc2_;
         alarmChannel.soundTransform = alarmTransform;
      }
      
      internal function alarmCompleteCheck(param1:Event) : void
      {
         playAlarm();
      }
      
      internal function getDistanceMod() : Number
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = 1;
         if(theRoot != null)
         {
            _loc2_ = localToGlobal(new Point(this.x,this.y));
            _loc3_ = _loc2_.x - theRoot.centerPoint.x;
            _loc4_ = _loc2_.y - theRoot.centerPoint.y;
            _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
            if(_loc5_ > 300)
            {
               _loc1_ = 300 / _loc5_;
               if(_loc1_ < 0.2)
               {
                  _loc1_ = 0;
               }
            }
         }
         return _loc1_;
      }
      
      public function get alarmTrigger() : Boolean
      {
         return _alarmTrigger;
      }
      
      public function set boothName(param1:String) : void
      {
         _boothName = param1;
      }
      
      public function get boothName() : String
      {
         return _boothName;
      }
      
      public function set serveTime(param1:Number) : void
      {
         _serveTime = param1;
      }
      
      public function maxCapacity() : Boolean
      {
         var _loc1_:* = false;
         var _loc2_:* = getMaxCapacity();
         if(_loc2_ > 0)
         {
            _loc1_ = _visitorList.length >= _loc2_;
         }
         return _loc1_;
      }
      
      public function getMaxCapacity() : Number
      {
         return BoothList.getMaxVisitor(Utility.getClass(this),_boothLevel - 1);
      }
      
      public function set visitorVisit(param1:Number) : void
      {
         _visitorVisit = param1;
      }
      
      public function get visitorVisit() : Number
      {
         return _visitorVisit;
      }
      
      public function get priceModifier() : Number
      {
         return _priceModifier;
      }
      
      public function set priceModifier(param1:Number) : void
      {
         _priceModifier = param1;
      }
      
      public function set revenue(param1:Number) : void
      {
         _revenue = param1;
      }
      
      public function get revenue() : Number
      {
         return _revenue;
      }
      
      public function set upgradeAble(param1:Boolean) : void
      {
         _upgradeAble = param1;
      }
      
      public function get upgradeAble() : Boolean
      {
         return _upgradeAble;
      }
      
      public function set hasConversation(param1:Boolean) : void
      {
         _hasConversation = param1;
      }
      
      public function get hasConversation() : Boolean
      {
         return _hasConversation;
      }
   }
}
