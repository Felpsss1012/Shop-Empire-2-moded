package
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol656")]
   public dynamic class UI_ConfirmationOnOverwrite extends MovieClip
   {
      
      public var btnYes:SimpleButton;
      
      public var btnNo:SimpleButton;
      
      public function UI_ConfirmationOnOverwrite()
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

