package
{
   import Instance.ui.SliderBar;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3088")]
   public dynamic class UI_TipsSlider extends SliderBar
   {
      
      public function UI_TipsSlider()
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

