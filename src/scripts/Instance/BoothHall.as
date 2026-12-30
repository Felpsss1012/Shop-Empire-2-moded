package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.MovieClip;
   import flash.events.*;
   import flash.geom.*;
   import greensock.TweenLite;
   
   public class BoothHall extends Booth
   {
      
      public static const NONE:* = "none";
      
      public static const CAR_SHOW:* = "Car Show";
      
      public static const ELEC_EXPO:* = "Electronic Expo";
      
      public static const LIVE_CONCERT:* = "Live Concert";
      
      public static const ORCHESTRA:* = "Orchestra";
      
      public var hallEmpty:MovieClip;
      
      public var hallColArea:MovieClip;
      
      public var hallBody:MovieClip;
      
      internal var _currentEvent:String;
      
      internal var _dayEventLeft:int;
      
      internal var _stillBooking:Boolean;
      
      internal var _addEventCost:Number;
      
      internal var _dayPassEvent:int;
      
      internal var clipEvent:MovieClip;
      
      public function BoothHall()
      {
         super();
         _currentEvent = NONE;
         _dayEventLeft = 0;
         _boothOpen = false;
         _stillBooking = false;
         _addEventCost = 0;
         _dayPassEvent = 0;
         clipEvent = null;
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         var _loc3_:* = _world;
         gotoAndStop(_boothLevel);
         addEventListener(Event.ENTER_FRAME,firstInit);
         _loc3_.addEventListener(ShopGameEvent.UPDATE,tick);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      override internal function firstInit(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(hallBody != null && hallEmpty != null && hallColArea != null)
         {
            hallBody.mouseEnabled = false;
            hallBody.mouseChildren = false;
            hallEmpty.mouseEnabled = false;
            hallEmpty.mouseChildren = false;
            hallColArea.addEventListener(MouseEvent.CLICK,super.boothOnClick);
            setDisplayEvent(false);
            _loc2_ = _world;
            _loc3_ = _loc2_.main;
            if(_boothOpen)
            {
               if(_loc3_.runningMission != null)
               {
                  if(_loc3_.runningMission.condition.substr(0,"runEvent".length) == "runEvent")
                  {
                     var _loc8_:int = int(_dayPassEvent + 1);
                     _dayPassEvent = _loc8_;
                  }
               }
               _loc4_ = BGMList.getMusicAt(_currentEvent,true);
               if(_loc4_ != null)
               {
                  theRoot.bgm = new _loc4_();
               }
               else
               {
                  theRoot.bgm = null;
               }
               TweenLite.to(theRoot,1,{
                  "bgmEnvirontment":0,
                  "onUpdate":_loc3_.correctSoundChannel,
                  "onComplete":_loc3_.changeSound,
                  "onCompleteParams":[_loc4_]
               });
            }
            if(clipEvent != null)
            {
               _loc5_ = 0;
               while(_loc5_ < clipEvent.numChildren)
               {
                  _loc6_ = clipEvent.getChildAt(_loc5_);
                  if(_loc6_ as MovieClip)
                  {
                     if(_loc6_ != clipEvent.closedSymbol)
                     {
                        if(_boothOpen)
                        {
                           _loc6_.visible = true;
                           _loc6_.alpha = 1;
                        }
                        else
                        {
                           _loc6_.visible = false;
                           _loc6_.alpha = 0;
                        }
                     }
                     else if(_boothOpen)
                     {
                        _loc6_.visible = false;
                        _loc6_.alpha = 0;
                     }
                     else
                     {
                        _loc6_.visible = true;
                        _loc6_.alpha = 1;
                     }
                  }
                  _loc5_++;
               }
            }
            addChild(_extraContainer);
            removeEventListener(Event.ENTER_FRAME,firstInit);
         }
      }
      
      override internal function removed(param1:Event) : void
      {
         var _loc2_:* = _world;
         removeEventListener(Event.ENTER_FRAME,firstInit);
         _loc2_.removeEventListener(ShopGameEvent.UPDATE,tick);
         hallColArea.removeEventListener(MouseEvent.CLICK,super.boothOnClick);
      }
      
      internal function setDisplayEvent(param1:Boolean = true) : void
      {
         if(_currentEvent == NONE)
         {
            hallBody.visible = false;
            clipEvent = null;
         }
         else
         {
            hallBody.visible = true;
            hallBody.carShow.visible = _currentEvent == CAR_SHOW;
            hallBody.electronicExpo.visible = _currentEvent == ELEC_EXPO;
            hallBody.liveConcert.visible = _currentEvent == LIVE_CONCERT;
            hallBody.orchestra.visible = _currentEvent == ORCHESTRA;
            if(_currentEvent == CAR_SHOW)
            {
               clipEvent = hallBody.carShow;
            }
            else if(_currentEvent == ELEC_EXPO)
            {
               clipEvent = hallBody.electronicExpo;
            }
            else if(_currentEvent == LIVE_CONCERT)
            {
               clipEvent = hallBody.liveConcert;
            }
            else if(_currentEvent == ORCHESTRA)
            {
               clipEvent = hallBody.orchestra;
            }
            checkCurrentDayTime(param1);
         }
      }
      
      internal function checkCurrentDayTime(param1:Boolean = true) : void
      {
         var _loc2_:* = undefined;
         if(param1)
         {
            _loc2_ = _world;
            _stillBooking = _loc2_.gameHour >= 15;
            if(_loc2_.gameHour >= 15)
            {
               if(param1)
               {
                  _loc2_.showNotification("Event will be started tomorow.");
               }
               boothOpen = false;
            }
            else if(_loc2_.gameHour < 12)
            {
               if(param1)
               {
                  _loc2_.showNotification("Event will begin soon");
               }
               boothOpen = false;
            }
            else
            {
               startTheEvent(true);
            }
         }
      }
      
      override internal function initFrame() : void
      {
         hallBody.mouseEnabled = false;
         hallBody.mouseChildren = false;
         hallEmpty.mouseEnabled = false;
         hallEmpty.mouseChildren = false;
         setDisplayEvent();
         dispatchEvent(new BoothEvent(BoothEvent.AFTER_FLASHING_UPGRADE,_boothLevel));
         onUpgrade = false;
         addChild(_extraContainer);
      }
      
      public function setCurrentEvent(param1:String) : void
      {
         var _loc2_:* = _world;
         var _loc3_:* = _loc2_.main;
         _currentEvent = param1;
         if(_currentEvent != NONE)
         {
            setDisplayEvent();
            hallBody.alpha = 1;
            TweenLite.from(hallBody,0.5,{"alpha":0});
         }
         else
         {
            if(_boothOpen)
            {
               TweenLite.to(theRoot,1,{
                  "bgmEnvirontment":0,
                  "onUpdate":_loc3_.correctSoundChannel,
                  "onComplete":_loc3_.changeSound,
                  "onCompleteParams":[null]
               });
            }
            _boothOpen = false;
            hallBody.alpha = 1;
            TweenLite.to(hallBody,0.5,{
               "alpha":0,
               "onComplete":setDisplayEvent
            });
         }
      }
      
      override public function openTheDoor() : void
      {
         dispatchEvent(new BoothEvent(BoothEvent.DOOR_OPENED));
      }
      
      override public function closeTheDoor() : void
      {
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         var _loc2_:* = undefined;
         if(currentEvent != NONE)
         {
            _loc2_ = _world;
            if(!_stillBooking)
            {
               if(_boothOpen)
               {
                  if(_loc2_.gameHour >= 19)
                  {
                     startTheEvent(false);
                  }
               }
               else if(_loc2_.gameHour >= 12 && _loc2_.gameHour < 15)
               {
                  startTheEvent(true);
               }
               if(_loc2_.gameHour == 0 && _loc2_.gameMinute == 0)
               {
                  var _loc4_:int = int(_dayEventLeft - 1);
                  _dayEventLeft = _loc4_;
                  if(_dayEventLeft <= 0)
                  {
                     setCurrentEvent(NONE);
                  }
                  dispatchEvent(new BoothEvent(BoothEvent.HALL_CHANGE_DAY));
               }
            }
            else if(_loc2_.gameHour == 0 && _loc2_.gameMinute == 0)
            {
               _stillBooking = false;
               dispatchEvent(new BoothEvent(BoothEvent.HALL_CHANGE_DAY));
            }
         }
      }
      
      public function set currentEvent(param1:String) : void
      {
         _currentEvent = param1;
      }
      
      public function get currentEvent() : String
      {
         return _currentEvent;
      }
      
      public function set dayEventLeft(param1:int) : void
      {
         _dayEventLeft = param1;
      }
      
      public function get dayEventLeft() : int
      {
         return _dayEventLeft;
      }
      
      public function set dayPassEvent(param1:int) : void
      {
         _dayPassEvent = param1;
      }
      
      public function get dayPassEvent() : int
      {
         return _dayPassEvent;
      }
      
      public function set stillBooking(param1:Boolean) : void
      {
         _stillBooking = param1;
      }
      
      public function get stillBooking() : Boolean
      {
         return _stillBooking;
      }
      
      public function startTheEvent(param1:Boolean) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = _loc2_.main;
         if(_currentEvent != NONE)
         {
            _boothOpen = param1;
            if(_boothOpen)
            {
               if(_loc3_.runningMission != null)
               {
                  if(_loc3_.runningMission.condition.substr(0,"runEvent".length) == "runEvent")
                  {
                     var _loc8_:int = int(_dayPassEvent + 1);
                     _dayPassEvent = _loc8_;
                  }
               }
               _loc4_ = BGMList.getMusicAt(_currentEvent,true);
               if(_loc4_ != null)
               {
                  theRoot.bgm = new _loc4_();
               }
               else
               {
                  theRoot.bgm = null;
               }
               TweenLite.to(theRoot,1,{
                  "bgmEnvirontment":0,
                  "onUpdate":_loc3_.correctSoundChannel,
                  "onComplete":_loc3_.changeSound,
                  "onCompleteParams":[_loc4_]
               });
            }
            else
            {
               TweenLite.to(theRoot,1,{
                  "bgmEnvirontment":0,
                  "onUpdate":_loc3_.correctSoundChannel,
                  "onComplete":_loc3_.changeSound,
                  "onCompleteParams":[null]
               });
            }
            if(clipEvent != null)
            {
               _loc5_ = 0;
               while(_loc5_ < clipEvent.numChildren)
               {
                  _loc6_ = clipEvent.getChildAt(_loc5_);
                  if(_loc6_ as MovieClip)
                  {
                     if(_loc6_ != clipEvent.closedSymbol)
                     {
                        if(_boothOpen)
                        {
                           _loc6_.visible = true;
                           _loc6_.alpha = 1;
                           TweenLite.from(_loc6_,1,{"alpha":0});
                        }
                        else
                        {
                           TweenLite.to(_loc6_,1,{"autoAlpha":0});
                        }
                     }
                     else if(_boothOpen)
                     {
                        TweenLite.to(_loc6_,1,{"autoAlpha":0});
                     }
                     else
                     {
                        _loc6_.visible = true;
                        _loc6_.alpha = 1;
                        TweenLite.from(_loc6_,1,{"alpha":0});
                     }
                  }
                  _loc5_++;
               }
            }
         }
         else
         {
            _boothOpen = false;
            TweenLite.to(theRoot,1,{
               "bgmEnvirontment":0,
               "onUpdate":_loc3_.correctSoundChannel,
               "onComplete":_loc3_.changeSound,
               "onCompleteParams":[null]
            });
         }
      }
      
      override public function set boothOpen(param1:Boolean) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _boothOpen = param1;
         if(clipEvent != null)
         {
            _loc2_ = 0;
            while(_loc2_ < clipEvent.numChildren)
            {
               _loc3_ = clipEvent.getChildAt(_loc2_);
               if(_loc3_ as MovieClip)
               {
                  if(_loc3_ != clipEvent.closedSymbol)
                  {
                     _loc3_.visible = _boothOpen;
                  }
                  else
                  {
                     _loc3_.visible = !_boothOpen;
                  }
               }
               _loc2_++;
            }
         }
      }
      
      public function getItemPrice() : Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = BoothList.getHallItemPrice(_currentEvent);
         if(_loc2_.length > 0)
         {
            _loc1_ = _loc2_[_boothLevel - 1];
            if(_currentEvent == CAR_SHOW)
            {
               _loc1_ += Math.round(Math.random() * _loc1_ / 20 - _loc1_ / 40);
            }
            else if(_currentEvent == ELEC_EXPO)
            {
               _loc1_ += Math.round(Math.random() * _loc1_ / 10 - _loc1_ / 20);
            }
         }
         return _loc1_;
      }
      
      public function getTicketPrice() : Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = BoothList.getHallTicketPrice(_currentEvent);
         if(_loc2_.length > 0)
         {
            _loc1_ = _loc2_[_boothLevel - 1];
         }
         return _loc1_;
      }
      
      public function getAddEventPrice(param1:String) : Number
      {
         var _loc2_:* = 0;
         var _loc3_:* = BoothList.getHallAddEventPrice(param1);
         if(_loc3_.length > 0)
         {
            _loc2_ = _loc3_[_boothLevel - 1];
         }
         return _loc2_;
      }
      
      public function set addEventCost(param1:Number) : void
      {
         _addEventCost = param1;
      }
      
      public function get addEventCost() : Number
      {
         return _addEventCost;
      }
      
      override public function maxCapacity() : Boolean
      {
         return false;
      }
   }
}

