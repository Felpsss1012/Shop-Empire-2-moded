package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3072")]
   public dynamic class UIParameterDetailStaffButton_289 extends MovieClip
   {
      
      public var promoteButton:SimpleButton;
      
      public var fireButton:SimpleButton;
      
      public function UIParameterDetailStaffButton_289()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         promoteButton.tabEnabled = false;
         fireButton.tabEnabled = false;
      }
   }
}

