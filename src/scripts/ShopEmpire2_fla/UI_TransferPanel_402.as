package ShopEmpire2_fla
{
   import Instance.constant.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3531")]
   public dynamic class UI_TransferPanel_402 extends MovieClip
   {
      
      public var btnDecreaseAmount:SimpleButton;
      
      public var btnSend:SimpleButton;
      
      public var flagSymbol:MovieClip;
      
      public var transferAmountInfo:TextField;
      
      public var btnIncreaseAmount:SimpleButton;
      
      public var btnNextCountry:SimpleButton;
      
      public var btnPrevCountry:SimpleButton;
      
      public var theRoot:*;
      
      public var onTween:*;
      
      public var maxTransfer:*;
      
      public var transferAmount:*;
      
      public function UI_TransferPanel_402()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function Initialize(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         checkCountry();
         if(theRoot.cityUnlocked.length <= 2)
         {
            btnNextCountry.visible = false;
            btnPrevCountry.visible = false;
         }
         else
         {
            _loc3_ = theRoot.numberCountryData();
            btnNextCountry.visible = _loc3_ > 2;
            btnPrevCountry.visible = _loc3_ > 2;
         }
         if(theRoot.cityUnlocked.length > 3)
         {
            maxTransfer = 100000;
         }
         else
         {
            maxTransfer = 50000;
         }
         onTween = true;
         btnNextCountry.addEventListener(MouseEvent.CLICK,btnNextCountryOnClick);
         btnPrevCountry.addEventListener(MouseEvent.CLICK,btnPrevCountryOnClick);
         btnIncreaseAmount.addEventListener(MouseEvent.CLICK,increaseAmount);
         btnDecreaseAmount.addEventListener(MouseEvent.CLICK,decreaseAmount);
         btnSend.addEventListener(MouseEvent.CLICK,sendProgress);
         setSetting();
         addEventListener(Event.REMOVED_FROM_STAGE,removedCheck);
      }
      
      public function removedCheck(param1:Event) : void
      {
         onTween = false;
         btnNextCountry.removeEventListener(MouseEvent.CLICK,btnNextCountryOnClick);
         btnPrevCountry.removeEventListener(MouseEvent.CLICK,btnPrevCountryOnClick);
         btnIncreaseAmount.removeEventListener(MouseEvent.CLICK,increaseAmount);
         btnDecreaseAmount.removeEventListener(MouseEvent.CLICK,decreaseAmount);
         btnSend.removeEventListener(MouseEvent.CLICK,sendProgress);
         removeEventListener(Event.REMOVED_FROM_STAGE,removedCheck);
      }
      
      public function checkCountry(param1:Boolean = false) : void
      {
         var _loc2_:* = undefined;
         if(theRoot.cityUnlocked.length > 1)
         {
            _loc2_ = theRoot.currentGameplay.main;
            while(_loc2_.country == flagSymbol.currentLabel || theRoot.cityUnlocked.indexOf(flagSymbol.currentLabel) < 0)
            {
               if(param1)
               {
                  if(flagSymbol.currentFrame > 1)
                  {
                     flagSymbol.prevFrame();
                  }
                  else
                  {
                     flagSymbol.gotoAndStop(flagSymbol.totalFrames);
                  }
               }
               else if(flagSymbol.currentFrame < flagSymbol.totalFrames)
               {
                  flagSymbol.nextFrame();
               }
               else
               {
                  flagSymbol.gotoAndStop(1);
               }
            }
         }
         else if(_loc2_.country == flagSymbol.currentLabel)
         {
            if(param1)
            {
               if(flagSymbol.currentFrame > 1)
               {
                  flagSymbol.prevFrame();
               }
               else
               {
                  flagSymbol.gotoAndStop(flagSymbol.totalFrames);
               }
            }
            else if(flagSymbol.currentFrame < flagSymbol.totalFrames)
            {
               flagSymbol.nextFrame();
            }
            else
            {
               flagSymbol.gotoAndStop(1);
            }
         }
      }
      
      public function btnNextCountryOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            flagSymbol.nextFrame();
            checkCountry();
         }
      }
      
      public function btnPrevCountryOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            flagSymbol.prevFrame();
            checkCountry(true);
         }
      }
      
      public function increaseAmount(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            transferAmount += 1000;
            if(transferAmount > maxTransfer)
            {
               transferAmount = 0;
            }
            setSetting();
         }
      }
      
      public function decreaseAmount(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            transferAmount -= 1000;
            if(transferAmount < 0)
            {
               transferAmount = maxTransfer;
            }
            setSetting();
         }
      }
      
      public function disableTab() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:* = 0;
         while(_loc1_ < numChildren)
         {
            _loc2_ = getChildAt(_loc1_);
            if(_loc2_ as SimpleButton)
            {
               _loc2_.tabEnabled = false;
            }
            _loc1_++;
         }
      }
      
      public function setSetting() : void
      {
         transferAmountInfo.text = Utility.numberToMoney(transferAmount);
         btnSend.enabled = transferAmount > 0;
         if(btnSend.enabled)
         {
            btnSend.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         else
         {
            btnSend.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
      }
      
      public function setOnTween(param1:Boolean) : void
      {
         onTween = param1;
      }
      
      public function sendProgress(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.target;
         if(_loc2_.enabled)
         {
            _loc3_ = theRoot.currentGameplay.main;
            if(theRoot.currentGameplay.cash >= transferAmount)
            {
               theRoot.currentGameplay.transferOutReport += transferAmount;
               _loc3_.addCash(-transferAmount);
               _loc3_.GameInterface.closeTransfer();
               _loc3_.GameInterface.btnTransfer.enabled = false;
               _loc3_.GameInterface.btnTransfer.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
               theRoot.transferData = {
                  "fromCountry":_loc3_.country,
                  "targetCountry":flagSymbol.currentLabel,
                  "amount":transferAmount,
                  "transDelay":36
               };
               theRoot.transferCountdown = 7;
               theRoot.currentGameplay.showNotification("Transfer will be arrived in 36 hours.");
            }
            else
            {
               theRoot.currentGameplay.showNotification(Notice.NOT_ENOUGH_CASH);
            }
         }
      }
      
      internal function frame1() : *
      {
         onTween = false;
         maxTransfer = 50000;
         flagSymbol.stop();
         transferAmountInfo.mouseEnabled = false;
         disableTab();
         transferAmount = 0;
         setSetting();
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
   }
}

