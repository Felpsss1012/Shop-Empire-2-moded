package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1801")]
   public dynamic class EmptySpace extends MovieClip
   {
      
      public function EmptySpace()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         this.alpha = 0.9;
      }
   }
}

