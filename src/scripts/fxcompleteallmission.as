package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1543")]
   public dynamic class fxcompleteallmission extends MovieClip
   {
      
      public function fxcompleteallmission()
      {
         super();
         addFrameScript(110,frame111);
      }
      
      internal function frame111() : *
      {
         stop();
         if(this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
   }
}

