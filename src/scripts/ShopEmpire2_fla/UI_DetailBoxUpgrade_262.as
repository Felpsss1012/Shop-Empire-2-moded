package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3160")]
   public dynamic class UI_DetailBoxUpgrade_262 extends MovieClip
   {
      
      public var upgradeTitle:TextField;
      
      public var upgradeDescription:TextField;
      
      public var purchaseValue:TextField;
      
      public var boothIconPosition:MovieClip;
      
      public var upgradeSymbol:MovieClip;
      
      public var btnPurchase:SimpleButton;
      
      public function UI_DetailBoxUpgrade_262()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         upgradeTitle.mouseEnabled = false;
         upgradeDescription.mouseEnabled = false;
         purchaseValue.mouseEnabled = false;
         btnPurchase.tabEnabled = false;
         upgradeSymbol.stop();
      }
   }
}

