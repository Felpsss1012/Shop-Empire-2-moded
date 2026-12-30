package ShopEmpire2_fla
{
   import Instance.constant.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3314")]
   public dynamic class UI_BudgetPage_269 extends MovieClip
   {
      
      public var incomeList:TextField;
      
      public var totalEarning:TextField;
      
      public var dolarSymbol:TextField;
      
      public var reportCheckBox:UI_CheckBox;
      
      public var expenditureList:TextField;
      
      public var btnClose:SimpleButton;
      
      public var profitList:TextField;
      
      public var maskArea:MovieClip;
      
      public var slideBar:UI_BudgetSlider;
      
      public var visitorList:TextField;
      
      public var descriptionList:TextField;
      
      public var timerToClose:*;
      
      public var relation:*;
      
      public function UI_BudgetPage_269()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function closeThePage(param1:MouseEvent) : void
      {
         if(relation != null)
         {
            if(relation.btnStatistic.isActive)
            {
               relation.btnStatistic.isActive = false;
               relation.btnSelect.isActive = true;
            }
            else
            {
               relation.hideStatistic();
            }
         }
      }
      
      public function sliderBarChangePosition(param1:SliderBarEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         descriptionList.y = maskArea.y - _loc2_.getPosition() * (descriptionList.textHeight / descriptionList.numLines);
         visitorList.y = maskArea.y - _loc2_.getPosition() * (visitorList.textHeight / visitorList.numLines);
         incomeList.y = maskArea.y - _loc2_.getPosition() * (incomeList.textHeight / incomeList.numLines);
         expenditureList.y = maskArea.y - _loc2_.getPosition() * (expenditureList.textHeight / expenditureList.numLines);
         profitList.y = maskArea.y - _loc2_.getPosition() * (profitList.textHeight / profitList.numLines);
      }
      
      public function checkSlideBar() : void
      {
         slideBar.visible = descriptionList.numLines > 12;
         if(slideBar.visible)
         {
            slideBar.grid = descriptionList.numLines - 12;
         }
      }
      
      internal function frame1() : *
      {
         reportCheckBox.isActive = true;
         timerToClose = -1;
         btnClose.tabEnabled = false;
         btnClose.addEventListener(MouseEvent.CLICK,closeThePage);
         descriptionList.autoSize = TextFieldAutoSize.LEFT;
         descriptionList.mouseEnabled = false;
         visitorList.autoSize = TextFieldAutoSize.CENTER;
         visitorList.mouseEnabled = false;
         incomeList.autoSize = TextFieldAutoSize.RIGHT;
         incomeList.mouseEnabled = false;
         expenditureList.autoSize = TextFieldAutoSize.RIGHT;
         expenditureList.mouseEnabled = false;
         profitList.autoSize = TextFieldAutoSize.RIGHT;
         profitList.mouseEnabled = false;
         dolarSymbol.mouseEnabled = false;
         slideBar.addEventListener(SliderBarEvent.CHANGE_POSITION,sliderBarChangePosition);
      }
   }
}

