package
{
   import Instance.ui.SliderBar;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol818")]
   public dynamic class UI_BoothInfoSlider extends SliderBar
   {
      
      public function UI_BoothInfoSlider()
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

