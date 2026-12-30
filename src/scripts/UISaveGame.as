package
{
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
   import greensock.TweenLite;
   import greensock.easing.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol687")]
   public dynamic class UISaveGame extends MovieClip
   {
      
      public var btnClose:SimpleButton;
      
      public var slot1:MovieClip;
      
      public var slot2:MovieClip;
      
      public var slot3:MovieClip;
      
      public var tRoot:*;
      
      public var theRoot:*;
      
      public var slotStored:uint;
      
      public var slotList:*;
      
      public var i:*;
      
      public function UISaveGame()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function firstInit(param1:Event) : void
      {
         var e:Event = param1;
         try
         {
            initSlot();
            removeEventListener(Event.ENTER_FRAME,firstInit);
         }
         catch(e:Error)
         {
         }
      }
      
      public function initSlot() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < slotList.length)
         {
            slotList[_loc1_].enabled = true;
            if(theRoot.saveData[_loc1_].data.playerName)
            {
               slotList[_loc1_].gotoAndStop(1);
               slotList[_loc1_].setTextSlot(theRoot.saveData[_loc1_]);
               slotList[_loc1_].slotNotice.text = "Slot " + (_loc1_ + 1);
            }
            else
            {
               slotList[_loc1_].gotoAndStop(2);
            }
            _loc1_++;
         }
      }
      
      public function closeThisPage(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            TweenLite.to(this,0.5,{
               "scaleX":0,
               "scaleY":0,
               "onComplete":this.parent.removeChild,
               "onCompleteParams":[this]
            });
         }
      }
      
      public function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = new GlowFilter();
            _loc3_.color = 13369497;
            _loc3_.alpha = 0.8;
            _loc3_.blurX = 10;
            _loc3_.blurY = 10;
            _loc3_.strength = 25;
            _loc2_.filters = [_loc3_];
            _loc2_.transform.colorTransform = new ColorTransform(1,1,1,1,204,0,153,0);
            _loc2_.addEventListener(MouseEvent.MOUSE_OUT,onMouseOut);
         }
      }
      
      public function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.filters = [];
         _loc2_.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
      }
      
      public function slotOnClick(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = slotList.indexOf(_loc2_);
            if(_loc3_ in theRoot.saveData)
            {
               if(theRoot.saveData[_loc3_].data.playerName)
               {
                  slotStored = _loc3_;
                  revealWarning();
               }
               else
               {
                  saveTheGame(_loc3_);
               }
            }
         }
      }
      
      public function saveTheGame(param1:int) : void
      {
         theRoot.saveGame(param1);
         slotList[param1].shineSlot.play();
         slotList[param1].gotoAndStop(1);
         slotList[param1].addEventListener(Event.ENTER_FRAME,updateSaveText);
      }
      
      public function updateSaveText(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = slotList.indexOf(_loc2_);
         if(_loc2_.setTextSlot(theRoot.saveData[_loc3_]))
         {
            slotList[_loc3_].slotNotice.text = "Slot " + (_loc3_ + 1);
            _loc2_.removeEventListener(Event.ENTER_FRAME,updateSaveText);
         }
      }
      
      public function revealWarning() : void
      {
         var _loc1_:* = this.parent;
         btnClose.enabled = false;
         var _loc2_:* = 0;
         while(_loc2_ < slotList.length)
         {
            slotList[_loc2_].enabled = false;
            _loc2_++;
         }
         var _loc3_:* = new UI_ConfirmationOnOverwrite();
         _loc3_.x = this.x;
         _loc3_.y = this.y;
         _loc1_.addChild(_loc3_);
         TweenLite.from(_loc3_,0.5,{
            "scaleX":0,
            "scaleY":0,
            "ease":Elastic.easeInOut
         });
         _loc3_.addEventListener(MouseEvent.CLICK,confirmationSave);
         _loc3_.addEventListener(Event.REMOVED_FROM_STAGE,confirmationRemoved);
      }
      
      public function confirmationSave(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = param1.target;
         if(_loc3_ == _loc2_.btnYes)
         {
            saveTheGame(slotStored);
            TweenLite.to(_loc2_,0.5,{
               "scaleX":0,
               "scaleY":0,
               "alpha":0,
               "onComplete":_loc2_.parent.removeChild,
               "onCompleteParams":[_loc2_]
            });
         }
         else if(_loc3_ == _loc2_.btnNo)
         {
            TweenLite.to(_loc2_,0.5,{
               "scaleX":0,
               "scaleY":0,
               "alpha":0,
               "onComplete":_loc2_.parent.removeChild,
               "onCompleteParams":[_loc2_]
            });
         }
      }
      
      public function confirmationRemoved(param1:Event) : void
      {
         btnClose.enabled = true;
         var _loc2_:* = 0;
         while(_loc2_ < slotList.length)
         {
            slotList[_loc2_].enabled = true;
            _loc2_++;
         }
      }
      
      internal function frame1() : *
      {
         tRoot = this.root;
         theRoot = tRoot.mainProgram;
         slotList = [slot1,slot2,slot3];
         i = 0;
         while(i < slotList.length)
         {
            slotList[i].stop();
            slotList[i].addEventListener(MouseEvent.MOUSE_OVER,onMouseOver);
            slotList[i].addEventListener(MouseEvent.CLICK,slotOnClick);
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
         addEventListener(Event.ENTER_FRAME,firstInit);
         btnClose.addEventListener(MouseEvent.CLICK,closeThisPage);
      }
   }
}

