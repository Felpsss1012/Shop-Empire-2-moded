package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol44")]
   public dynamic class Preloader_9 extends MovieClip
   {
      
      public var body:MovieClip;
      
      public function Preloader_9()
      {
         super();
         addFrameScript(2,frame3);
      }
      
      public function backToFrameOne(param1:Event) : void
      {
         if(body)
         {
            if(body.currentFrame >= body.totalFrames)
            {
               removeEventListener(Event.ENTER_FRAME,backToFrameOne);
               this.gotoAndStop(1);
            }
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,backToFrameOne);
         }
      }
      
      internal function frame3() : *
      {
         addEventListener(Event.ENTER_FRAME,backToFrameOne);
      }
   }
}

