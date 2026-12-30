package
{
   import Instance.events.ShopGameEvent;
   import flash.display.MovieClip;
   import greensock.TweenLite;
   import greensock.easing.Linear;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol901")]
   public dynamic class UImissionsuccess extends MovieClip
   {
      
      public function UImissionsuccess()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function blinkThis(param1:uint) : void
      {
         if(param1 > 0)
         {
            TweenLite.to(this,0.2,{
               "tint":16777215,
               "ease":Linear.easeNone,
               "onComplete":unblinkThis,
               "onCompleteParams":[param1]
            });
         }
         else
         {
            disapearThis();
         }
      }
      
      public function unblinkThis(param1:uint) : void
      {
         if(param1 > 0)
         {
            TweenLite.to(this,0.2,{
               "tint":null,
               "ease":Linear.easeNone,
               "onComplete":blinkThis,
               "onCompleteParams":[param1 - 1]
            });
         }
         else
         {
            disapearThis();
         }
      }
      
      public function disapearThis() : void
      {
         TweenLite.to(this,0.5,{
            "y":this.y - 30,
            "alpha":0,
            "rotation":180,
            "delay":0.8,
            "onStart":beginVanish,
            "onComplete":this.parent.removeChild,
            "onCompleteParams":[this]
         });
      }
      
      public function beginVanish() : void
      {
         dispatchEvent(new ShopGameEvent(ShopGameEvent.MISSION_CLEAR));
      }
      
      internal function frame1() : *
      {
         TweenLite.from(this,1.2,{
            "scaleX":5,
            "scaleY":5,
            "alpha":0,
            "ease":Linear.easeNone,
            "onComplete":blinkThis,
            "onCompleteParams":[3]
         });
      }
   }
}

