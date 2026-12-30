package ShopEmpire2_fla
{
   import Instance.events.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3723")]
   public dynamic class Menu_136 extends MovieClip
   {
      
      public var btnClose:SimpleButton;
      
      public var slot1:MovieClip;
      
      public var slot2:MovieClip;
      
      public var slot3:MovieClip;
      
      public var autoSaveSlot:MovieClip;
      
      public var tRoot:*;
      
      public var theRoot:*;
      
      public var slotList:*;
      
      public var i:*;
      
      public var loadData:*;
      
      public function Menu_136()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function initSlot() : void
      {
         if(theRoot.autoSaveData.data.playerName)
         {
            autoSaveSlot.gotoAndStop(1);
            autoSaveSlot.enabled = true;
            autoSaveSlot.setTextSlot(theRoot.autoSaveData);
         }
         else
         {
            autoSaveSlot.gotoAndStop(2);
            autoSaveSlot.enabled = false;
         }
         var _loc1_:* = 0;
         while(_loc1_ < slotList.length)
         {
            if(theRoot.saveData[_loc1_].data.playerName)
            {
               slotList[_loc1_].gotoAndStop(1);
               slotList[_loc1_].enabled = true;
               slotList[_loc1_].setTextSlot(theRoot.saveData[_loc1_]);
            }
            else
            {
               slotList[_loc1_].gotoAndStop(2);
               slotList[_loc1_].enabled = false;
            }
            _loc1_++;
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
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            if(slotList.indexOf(_loc2_) in theRoot.saveData)
            {
               loadData = theRoot.saveData[slotList.indexOf(_loc2_)];
            }
            else
            {
               loadData = theRoot.autoSaveData;
            }
            revealConfirmation();
         }
      }
      
      public function revealConfirmation() : void
      {
         var _loc1_:* = this.parent;
         btnClose.enabled = false;
         autoSaveSlot.enabled = false;
         var _loc2_:* = 0;
         while(_loc2_ < slotList.length)
         {
            slotList[_loc2_].enabled = false;
            _loc2_++;
         }
         var _loc3_:* = new UI_ConfirmationOnLoad();
         _loc3_.x = _loc1_.drawArea.width / 2;
         _loc3_.y = _loc1_.drawArea.height / 2;
         _loc1_.addChild(_loc3_);
         TweenLite.from(_loc3_,0.5,{
            "scaleX":0,
            "scaleY":0,
            "ease":Elastic.easeInOut
         });
         _loc3_.addEventListener(MouseEvent.CLICK,confirmationLoad);
         _loc3_.addEventListener(Event.REMOVED_FROM_STAGE,confirmationRemoved);
      }
      
      public function confirmationLoad(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = param1.target;
         if(_loc3_ == _loc2_.btnYes)
         {
            theRoot.loadGame(loadData);
            dispatchEvent(new ShopGameEvent(ShopGameEvent.BEGIN_LOAD_GAME));
         }
         else if(_loc3_ == _loc2_.btnNo)
         {
            TweenLite.to(_loc2_,0.5,{
               "scaleX":0,
               "scaleY":0,
               "onComplete":_loc2_.parent.removeChild,
               "onCompleteParams":[_loc2_]
            });
         }
      }
      
      public function confirmationRemoved(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         btnClose.enabled = true;
         if(autoSaveSlot.currentFrame == 1)
         {
            autoSaveSlot.enabled = true;
         }
         var _loc3_:* = 0;
         while(_loc3_ < slotList.length)
         {
            if(slotList[_loc3_].currentFrame == 1)
            {
               slotList[_loc3_].enabled = true;
            }
            _loc3_++;
         }
         _loc2_.removeEventListener(MouseEvent.CLICK,confirmationLoad);
         _loc2_.removeEventListener(Event.REMOVED_FROM_STAGE,confirmationRemoved);
      }
      
      internal function frame1() : *
      {
         tRoot = this.root;
         theRoot = tRoot.mainProgram;
         autoSaveSlot.slotNotice.text = "Auto Save";
         slot1.slotNotice.text = "Slot 1";
         slot2.slotNotice.text = "Slot 2";
         slot3.slotNotice.text = "Slot 3";
         autoSaveSlot.stop();
         autoSaveSlot.addEventListener(MouseEvent.MOUSE_OVER,onMouseOver);
         autoSaveSlot.addEventListener(MouseEvent.CLICK,onMouseClick);
         slotList = [slot1,slot2,slot3];
         i = 0;
         while(i < slotList.length)
         {
            slotList[i].stop();
            slotList[i].addEventListener(MouseEvent.MOUSE_OVER,onMouseOver);
            slotList[i].addEventListener(MouseEvent.CLICK,onMouseClick);
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
         initSlot();
      }
   }
}

