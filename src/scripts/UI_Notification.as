package
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import greensock.TweenLite;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol754")]
   public dynamic class UI_Notification extends MovieClip
   {
      
      public var notice:MovieClip;
      
      public var targetX:*;
      
      public function UI_Notification()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         targetX = globalToLocal(new Point(stage.stageWidth,0)).x + notice.width;
         TweenLite.to(notice,0.5,{
            "x":targetX,
            "delay":2.5,
            "onComplete":this.parent.removeChild,
            "onCompleteParams":[this]
         });
      }
   }
}

