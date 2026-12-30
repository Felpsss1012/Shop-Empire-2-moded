package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol856")]
   public dynamic class UI_DialButton_949 extends MovieClip
   {
      
      public var btnUp:SimpleButton;
      
      public var btnDown:SimpleButton;
      
      public function UI_DialButton_949()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         btnUp.tabEnabled = false;
         btnDown.tabEnabled = false;
      }
   }
}

