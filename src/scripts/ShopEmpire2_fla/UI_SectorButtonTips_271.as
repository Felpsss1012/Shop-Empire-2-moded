package ShopEmpire2_fla
{
   import Instance.constant.*;
   import Instance.events.SliderBarEvent;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3338")]
   public dynamic class UI_SectorButtonTips_271 extends MovieClip
   {
      
      public var prevPageButton:SimpleButton;
      
      public var pageNumber:TextField;
      
      public var btnClose:SimpleButton;
      
      public var nextPageButton:SimpleButton;
      
      public var maskInfo:MovieClip;
      
      public var sliderBar:UI_TipsSlider;
      
      public var newTips:MovieClip;
      
      public var tipsHeader:TextField;
      
      public var tipsInfo:TextField;
      
      public var page:*;
      
      public var relation:*;
      
      public function UI_SectorButtonTips_271()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function Initialize(param1:Event) : void
      {
         page = 1;
         readCategory();
      }
      
      public function readCategory() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = TipsList.TIPS_AVAILABLE[page - 1];
         if(_loc1_ != null)
         {
            _loc2_ = root;
            _loc3_ = _loc2_.mainProgram;
            if(_loc3_.tipsGain.indexOf(_loc1_.tipsCode) < 0 && _loc3_.newTips.indexOf(_loc1_.tipsCode) < 0)
            {
               tipsHeader.text = "?????";
               tipsInfo.text = "?????";
               newTips.visible = false;
            }
            else
            {
               if(_loc3_.newTips.indexOf(_loc1_.tipsCode) >= 0)
               {
                  _loc3_.tipsGain.push(_loc1_.tipsCode);
                  _loc3_.newTips.splice(_loc3_.newTips.indexOf(_loc1_.tipsCode,1));
                  newTips.visible = true;
               }
               else
               {
                  newTips.visible = false;
               }
               tipsHeader.text = _loc1_.header;
               tipsInfo.text = _loc1_.info;
            }
         }
         pageNumber.text = "(" + page + "/" + TipsList.TIPS_AVAILABLE.length + ")";
         sliderBar.setPosition(0);
         sliderBar.visible = tipsInfo.height > maskInfo.height;
      }
      
      public function prevPageButtonOnClick(param1:MouseEvent) : void
      {
         var _loc3_:Number = page - 1;
         page = _loc3_;
         if(page <= 0)
         {
            page = TipsList.TIPS_AVAILABLE.length;
         }
         readCategory();
      }
      
      public function nextPageButtonOnClick(param1:MouseEvent) : void
      {
         var _loc3_:Number = page + 1;
         page = _loc3_;
         if(page > TipsList.TIPS_AVAILABLE.length)
         {
            page = 1;
         }
         readCategory();
      }
      
      public function closingPage(param1:MouseEvent) : void
      {
         relation.btnMailBox.isActive = false;
         relation.btnSelect.isActive = true;
      }
      
      public function sliderBarChangePosition(param1:SliderBarEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         tipsInfo.y = maskInfo.y - _loc2_.getPosition() * (tipsInfo.height - maskInfo.height);
      }
      
      internal function frame1() : *
      {
         page = 1;
         tipsHeader.mouseEnabled = false;
         tipsInfo.mouseEnabled = false;
         tipsInfo.autoSize = TextFieldAutoSize.LEFT;
         pageNumber.mouseEnabled = false;
         pageNumber.autoSize = TextFieldAutoSize.CENTER;
         newTips.mouseEnabled = false;
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
         prevPageButton.addEventListener(MouseEvent.CLICK,prevPageButtonOnClick);
         nextPageButton.addEventListener(MouseEvent.CLICK,nextPageButtonOnClick);
         btnClose.addEventListener(MouseEvent.CLICK,closingPage);
         sliderBar.addEventListener(SliderBarEvent.CHANGE_POSITION,sliderBarChangePosition);
      }
   }
}

