package
{
   import Instance.BonusObject;
   import greensock.TweenLite;
   import greensock.easing.Back;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2217")]
   public dynamic class BanditDropCoin extends BonusObject
   {
      
      public function BanditDropCoin()
      {
         super();
         addFrameScript(1,frame2);
      }
      
      internal function frame2() : *
      {
         TweenLite.to(this,taken.totalFrames / 24,{
            "y":this.y - 20,
            "ease":Back.easeOut,
            "easeParams":[5],
            "onComplete":this.parent.removeChild,
            "onCompleteParams":[this]
         });
      }
   }
}

