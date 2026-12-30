package
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol640")]
   public dynamic class UI_MenuInGame extends MovieClip
   {
      
      public var btnClose:SimpleButton;
      
      public var btnExit:SimpleButton;
      
      public var btnResume:SimpleButton;
      
      public var btnSave:SimpleButton;
      
      public var btnOption:SimpleButton;
      
      public function UI_MenuInGame()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         btnResume.tabEnabled = false;
         btnOption.tabEnabled = false;
         btnSave.tabEnabled = false;
         btnExit.tabEnabled = false;
         btnClose.tabEnabled = false;
      }
   }
}

