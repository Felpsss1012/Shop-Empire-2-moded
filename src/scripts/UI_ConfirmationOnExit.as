package
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol661")]
   public dynamic class UI_ConfirmationOnExit extends MovieClip
   {
      
      public var btnYes:SimpleButton;
      
      public var btnNo:SimpleButton;
      
      public function UI_ConfirmationOnExit()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         btnYes.tabEnabled = false;
         btnNo.tabEnabled = false;
      }
   }
}

