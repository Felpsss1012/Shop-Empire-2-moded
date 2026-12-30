package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3028")]
   public dynamic class UI_DetailBoxVisitor_301 extends MovieClip
   {
      
      public var visitorName:TextField;
      
      public var statificationMeter:MovieClip;
      
      public var currentCashText:TextField;
      
      public var cropContainer:*;
      
      public function UI_DetailBoxVisitor_301()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buttonMode = true;
         tabEnabled = false;
         cropContainer = new MovieClip();
         addChildAt(cropContainer,1);
         visitorName.mouseEnabled = false;
         currentCashText.mouseEnabled = false;
      }
   }
}

