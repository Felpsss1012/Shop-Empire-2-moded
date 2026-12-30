package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3518")]
   public dynamic class UI_LegendBox_390 extends MovieClip
   {
      
      public var btnNextPage:SimpleButton;
      
      public var specialVisitorPage:MovieClip;
      
      public var nextPageInfo:TextField;
      
      public var btnClose:SimpleButton;
      
      public var legendHeader:TextField;
      
      public var dialogBoxPage:MovieClip;
      
      public var onTween:*;
      
      public function UI_LegendBox_390()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function setOnTween(param1:Boolean) : void
      {
         onTween = param1;
      }
      
      public function removed(param1:Event) : void
      {
         onTween = false;
      }
      
      public function Initialize(param1:Event) : void
      {
         if(!getChildByName(dialogBoxPage.name))
         {
            addChild(dialogBoxPage);
         }
         if(getChildByName(specialVisitorPage.name))
         {
            removeChild(specialVisitorPage);
         }
         correctHeaderAndPageButton();
      }
      
      public function gotoNextPage(param1:MouseEvent) : void
      {
         if(getChildByName(dialogBoxPage.name))
         {
            removeChild(dialogBoxPage);
            addChild(specialVisitorPage);
         }
         else if(getChildByName(specialVisitorPage.name))
         {
            removeChild(specialVisitorPage);
            addChild(dialogBoxPage);
         }
         correctHeaderAndPageButton();
      }
      
      public function correctHeaderAndPageButton() : void
      {
         if(getChildByName(dialogBoxPage.name))
         {
            legendHeader.text = "DIALOUGE BOX INFORMATION";
            nextPageInfo.text = "Special Visitor List";
         }
         else if(getChildByName(specialVisitorPage.name))
         {
            legendHeader.text = "SPECIAL VISITOR LIST";
            nextPageInfo.text = "Dialog Box Info";
         }
      }
      
      internal function frame1() : *
      {
         onTween = false;
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
         btnClose.tabEnabled = false;
         btnNextPage.tabEnabled = false;
         legendHeader.mouseEnabled = false;
         nextPageInfo.mouseEnabled = false;
         btnNextPage.addEventListener(MouseEvent.CLICK,gotoNextPage);
      }
   }
}

