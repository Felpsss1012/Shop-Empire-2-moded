package
{
   import Instance.ui.SliderBar;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol783")]
   public dynamic class UI_VisitorInfoSlider extends SliderBar
   {
      
      public function UI_VisitorInfoSlider()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         this.slideMode = this.VERTICAL;
      }
   }
}

