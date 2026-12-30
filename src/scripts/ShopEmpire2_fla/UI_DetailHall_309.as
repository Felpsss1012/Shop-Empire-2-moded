package ShopEmpire2_fla
{
   import Instance.*;
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3010")]
   public dynamic class UI_DetailHall_309 extends MovieClip
   {
      
      public var eventCost:TextField;
      
      public var star1:MovieClip;
      
      public var star2:MovieClip;
      
      public var costHeader:TextField;
      
      public var btnCancelEvent:SimpleButton;
      
      public var star3:MovieClip;
      
      public var numberDayLeft:TextField;
      
      public var btnNextEvent:SimpleButton;
      
      public var btnClose:SimpleButton;
      
      public var durationHeader:TextField;
      
      public var scheduledEvent:TextField;
      
      public var previewHall:MovieClip;
      
      public var btnDestroy:SimpleButton;
      
      public var btnStartEvent:SimpleButton;
      
      public var currentEvent:TextField;
      
      public var upgradeCost:TextField;
      
      public var btnPrevEvent:SimpleButton;
      
      public var duration:TextField;
      
      public var upgradeEffect:TextField;
      
      public var ticketPrice:TextField;
      
      public var durationSlider:MovieClip;
      
      public var hallName:TextField;
      
      public var btnUpgrade:SimpleButton;
      
      public var starSymbol:*;
      
      public var i:*;
      
      public var temp:*;
      
      public var relation:*;
      
      public function UI_DetailHall_309()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function Initialize(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = root;
         var _loc3_:* = _loc2_.mainProgram;
         hallName.text = _loc3_.playerName.toUpperCase() + "\'S HALL";
         if(relation != null)
         {
            upgradeCost.text = ":" + (relation.boothLevel < relation.MAX_LEVEL ? "$ " + Utility.numberToMoney(BoothList.getUpgradeCost(Utility.getClass(relation),relation.boothLevel - 1)) : " -");
            upgradeEffect.visible = true;
            relation.addEventListener(BoothEvent.END_UPGRADE,updateUpgradeCost);
            if(relation.currentEvent != BoothHall.NONE)
            {
               _loc4_ = 0;
               switch(relation.currentEvent)
               {
                  case BoothHall.ELEC_EXPO:
                     _loc4_ = 0;
                     break;
                  case BoothHall.CAR_SHOW:
                     _loc4_ = 1;
                     break;
                  case BoothHall.LIVE_CONCERT:
                     _loc4_ = 2;
                     break;
                  case BoothHall.ORCHESTRA:
                     _loc4_ = 3;
               }
               if(previewHall.image.currentEvent != _loc4_)
               {
                  previewHall.image.setCurrentEventTo(_loc4_);
               }
            }
         }
         else
         {
            upgradeCost.text = ": -";
            upgradeEffect.visible = false;
         }
      }
      
      public function updateDetail(param1:MovieClip) : void
      {
         if(relation != null)
         {
            relation.removeEventListener(BoothEvent.END_UPGRADE,afterUpgradeCheck);
            relation.removeEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterFlashingUpgradeCheck);
            relation.removeEventListener(BoothEvent.HALL_CHANGE_DAY,changeDayCheck);
            previewHall.removeEventListener(Event.ENTER_FRAME,flashingCheck);
         }
         relation = param1;
         if(relation != null)
         {
            btnUpgrade.enabled = relation.boothLevel < relation.MAX_LEVEL;
            btnDestroy.enabled = true;
            checkCurrentEvent();
            previewHall.visible = true;
            previewHall.image.gotoAndStop(relation.boothLevel);
            relation.addEventListener(BoothEvent.END_UPGRADE,afterUpgradeCheck);
            relation.addEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterFlashingUpgradeCheck);
            relation.addEventListener(BoothEvent.HALL_CHANGE_DAY,changeDayCheck);
            previewHall.addEventListener(Event.ENTER_FRAME,flashingCheck);
            upgradeCost.text = ":" + (relation.boothLevel < relation.MAX_LEVEL ? "$ " + Utility.numberToMoney(BoothList.getUpgradeCost(Utility.getClass(relation),relation.boothLevel - 1)) : " -");
            upgradeEffect.visible = relation.boothLevel < relation.MAX_LEVEL;
            checkScheduledEvent();
         }
         else
         {
            btnUpgrade.enabled = false;
            btnDestroy.enabled = false;
            btnStartEvent.visible = false;
            btnCancelEvent.visible = false;
            currentEvent.text = "";
            ticketPrice.text = ": -";
            numberDayLeft.text = "";
            scheduledEvent.visible = false;
            durationHeader.visible = false;
            costHeader.visible = false;
            duration.visible = false;
            durationSlider.visible = false;
            eventCost.visible = false;
            previewHall.visible = false;
            btnPrevEvent.visible = false;
            btnNextEvent.visible = false;
            upgradeCost.text = ": -";
            upgradeEffect.visible = false;
         }
         checkCurrentLevel();
         if(btnUpgrade.enabled)
         {
            btnUpgrade.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         else
         {
            btnUpgrade.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
         if(btnDestroy.enabled)
         {
            btnDestroy.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         else
         {
            btnDestroy.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
      }
      
      public function updateUpgradeCost(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.target;
         upgradeCost.text = _loc2_.boothLevel < _loc2_.MAX_LEVEL ? "$" + Utility.numberToMoney(BoothList.getUpgradeCost(Utility.getClass(_loc2_),_loc2_.boothLevel - 1)) : "-";
         upgradeEffect.visible = relation.boothLevel < relation.MAX_LEVEL;
      }
      
      public function changeDayCheck(param1:BoothEvent) : void
      {
         checkCurrentEvent();
      }
      
      public function flashingCheck(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.transform.colorTransform = relation.transform.colorTransform;
         var _loc3_:* = durationSlider.getPosition() + 1;
         duration.text = _loc3_ + " day" + (_loc3_ > 1 ? "s" : "");
         updateEventCost();
      }
      
      public function afterUpgradeCheck(param1:BoothEvent) : void
      {
         if(param1.boothLevel < relation.MAX_LEVEL)
         {
            btnUpgrade.enabled = true;
            btnUpgrade.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         btnDestroy.enabled = true;
         btnDestroy.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
      }
      
      public function afterFlashingUpgradeCheck(param1:BoothEvent) : void
      {
         previewHall.image.gotoAndStop(param1.boothLevel);
      }
      
      public function checkScheduledEvent() : void
      {
         var _loc1_:* = previewHall.image.currentEvent;
         switch(_loc1_)
         {
            case 0:
               scheduledEvent.text = BoothHall.ELEC_EXPO;
               break;
            case 1:
               scheduledEvent.text = BoothHall.CAR_SHOW;
               break;
            case 2:
               scheduledEvent.text = BoothHall.LIVE_CONCERT;
               break;
            case 3:
               scheduledEvent.text = BoothHall.ORCHESTRA;
         }
         updateEventCost();
         scheduledEvent.visible = true;
         durationHeader.visible = true;
         costHeader.visible = true;
         duration.visible = true;
         durationSlider.visible = true;
         eventCost.visible = true;
      }
      
      public function checkCurrentLevel() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < starSymbol.length)
         {
            starSymbol[_loc1_].gotoAndStop("Inactive");
            if(relation != null)
            {
               if(_loc1_ < relation.boothLevel)
               {
                  starSymbol[_loc1_].gotoAndStop("Active");
               }
            }
            _loc1_++;
         }
      }
      
      public function checkCurrentEvent() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(relation != null)
         {
            if(relation.currentEvent == BoothHall.NONE)
            {
               currentEvent.text = "No Event";
               ticketPrice.text = ": -";
               numberDayLeft.text = "";
               btnStartEvent.visible = true;
               btnCancelEvent.visible = false;
               if(root != null)
               {
                  _loc1_ = root;
                  _loc2_ = _loc1_.mainProgram;
                  btnPrevEvent.visible = _loc2_.numberCountryData() > 1;
                  btnNextEvent.visible = _loc2_.numberCountryData() > 1;
               }
               durationSlider.enabled = true;
               btnUpgrade.enabled = relation.boothLevel < relation.MAX_LEVEL;
               btnDestroy.enabled = true;
            }
            else
            {
               currentEvent.text = relation.currentEvent;
               ticketPrice.text = ":$ " + Utility.numberToMoney(relation.getTicketPrice());
               if(relation.stillBooking)
               {
                  numberDayLeft.text = "Event will be started tomorrow";
               }
               else
               {
                  numberDayLeft.text = "Event will end in " + relation.dayEventLeft + " day" + (relation.dayEventLeft > 1 ? "s" : "");
               }
               btnStartEvent.visible = false;
               btnCancelEvent.visible = true;
               btnUpgrade.enabled = false;
               btnDestroy.enabled = false;
               btnPrevEvent.visible = false;
               btnNextEvent.visible = false;
               durationSlider.enabled = false;
            }
            if(btnUpgrade.enabled)
            {
               btnUpgrade.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
            }
            else
            {
               btnUpgrade.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
            }
            if(btnDestroy.enabled)
            {
               btnDestroy.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
            }
            else
            {
               btnDestroy.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
            }
            durationSlider.dayIndicator.buttonMode = durationSlider.enabled;
            durationSlider.dayBar.buttonMode = durationSlider.enabled;
            if(durationSlider.enabled)
            {
               durationSlider.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
            }
            else
            {
               durationSlider.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
            }
         }
      }
      
      public function btnPrevEventOnClick(param1:MouseEvent) : void
      {
         if(!previewHall.image.onTween)
         {
            previewHall.image.setCurrentEvent(previewHall.image.currentEvent - 1);
            checkScheduledEvent();
         }
      }
      
      public function btnNextEventOnClick(param1:MouseEvent) : void
      {
         if(!previewHall.image.onTween)
         {
            previewHall.image.setCurrentEvent(previewHall.image.currentEvent + 1);
            checkScheduledEvent();
         }
      }
      
      public function btnUpgradeOnClick(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            if(relation != null)
            {
               _loc3_ = BoothList.getUpgradeCost(Utility.getClass(relation),relation.boothLevel - 1);
               _loc4_ = relation.world;
               if(_loc4_.cash >= _loc3_)
               {
                  starSymbol[relation.boothLevel].gotoAndPlay("Transform");
                  relation.upgradeBooth();
                  _loc4_.addCash(-_loc3_);
                  _loc4_.upgradeReport += _loc3_;
                  btnUpgrade.enabled = false;
                  btnDestroy.enabled = false;
                  btnUpgrade.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
                  btnDestroy.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
               }
               else
               {
                  _loc4_.showNotification(Notice.NOT_ENOUGH_CASH);
               }
            }
         }
      }
      
      public function btnDestroyOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            if(relation != null)
            {
               relation.removeEventListener(BoothEvent.END_UPGRADE,updateUpgradeCost);
               relation.destroy();
            }
         }
      }
      
      public function btnStartEventOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(relation != null)
         {
            _loc2_ = relation.world;
            _loc3_ = getEventPrice();
            if(_loc2_.cash >= _loc3_)
            {
               relation.setCurrentEvent(scheduledEvent.text);
               relation.dayEventLeft = durationSlider.getPosition() + 1;
               checkCurrentEvent();
               relation.addEventCost = _loc3_;
               _loc2_.addCash(-_loc3_);
            }
            else
            {
               _loc2_.showNotification(Notice.NOT_ENOUGH_CASH);
            }
         }
      }
      
      public function btnCancelEventOnClick(param1:MouseEvent) : void
      {
         if(relation != null)
         {
            relation.dayPassEvent = 0;
            relation.setCurrentEvent(BoothHall.NONE);
            checkCurrentEvent();
         }
      }
      
      public function updateEventCost() : void
      {
         var _loc1_:* = undefined;
         if(relation == null)
         {
            eventCost.text = "-";
         }
         else
         {
            _loc1_ = getEventPrice();
            eventCost.text = "$" + Utility.numberToMoney(_loc1_);
         }
      }
      
      public function getEventPrice() : Number
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(relation != null)
         {
            _loc1_ = durationSlider.getPosition() + 1;
            _loc2_ = _loc1_ * relation.getAddEventPrice(scheduledEvent.text);
            _loc3_ = 5 / 100 * (_loc1_ - 1);
            return _loc2_ - Math.round(_loc2_ * _loc3_);
         }
         return 0;
      }
      
      internal function frame1() : *
      {
         starSymbol = new Array(star1,star2,star3);
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
         i = 0;
         while(i < numChildren)
         {
            temp = getChildAt(i);
            if(temp is TextField)
            {
               temp.mouseEnabled = false;
            }
            if(temp is SimpleButton)
            {
               temp.tabEnabled = false;
            }
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
         btnUpgrade.addEventListener(MouseEvent.CLICK,btnUpgradeOnClick);
         btnDestroy.addEventListener(MouseEvent.CLICK,btnDestroyOnClick);
         btnStartEvent.addEventListener(MouseEvent.CLICK,btnStartEventOnClick);
         btnCancelEvent.addEventListener(MouseEvent.CLICK,btnCancelEventOnClick);
         btnPrevEvent.addEventListener(MouseEvent.CLICK,btnPrevEventOnClick);
         btnNextEvent.addEventListener(MouseEvent.CLICK,btnNextEventOnClick);
      }
   }
}

