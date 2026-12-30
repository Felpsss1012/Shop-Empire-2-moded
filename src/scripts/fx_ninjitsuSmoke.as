package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1497")]
   public dynamic class fx_ninjitsuSmoke extends MovieClip
   {
      
      public function fx_ninjitsuSmoke()
      {
         super();
         addFrameScript(7,frame8);
      }
      
      internal function frame8() : *
      {
         this.parent.removeChild(this);
         stop();
      }
   }
}

