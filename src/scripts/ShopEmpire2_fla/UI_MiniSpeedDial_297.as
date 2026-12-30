package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3084")]
   public dynamic class UI_MiniSpeedDial_297 extends MovieClip
   {
      
      public var btnUp:SimpleButton;
      
      public var btnDown:SimpleButton;
      
      public function UI_MiniSpeedDial_297()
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

