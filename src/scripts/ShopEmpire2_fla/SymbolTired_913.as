package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import greensock.TweenLite;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol954")]
   public dynamic class SymbolTired_913 extends MovieClip
   {
      
      public var keringat3:MovieClip;
      
      public var keringat2:MovieClip;
      
      public var keringatArea:MovieClip;
      
      public var keringat1:MovieClip;
      
      public function SymbolTired_913()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function setKeringat(param1:MovieClip) : void
      {
         param1.x = Math.round(Math.random() * 13) - 6.5;
         param1.y = keringatArea.y;
         TweenLite.to(param1,Math.random() * 0.5 + 1,{
            "y":keringatArea.y + keringatArea.height,
            "onComplete":setKeringat,
            "onCompleteParams":[param1]
         });
      }
      
      internal function frame1() : *
      {
         setKeringat(keringat1);
         setKeringat(keringat2);
         setKeringat(keringat3);
      }
   }
}

