package
{
   import Instance.ui.SliderBar;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2793")]
   public dynamic class LegendSlider extends SliderBar
   {
      
      public function LegendSlider()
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

