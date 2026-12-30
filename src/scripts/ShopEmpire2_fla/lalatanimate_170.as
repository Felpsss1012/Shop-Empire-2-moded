package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import greensock.TweenLite;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2179")]
   public dynamic class lalatanimate_170 extends MovieClip
   {
      
      public var lalat:MovieClip;
      
      public var flyArea:MovieClip;
      
      public function lalatanimate_170()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function flyOver() : void
      {
         var _loc1_:* = Math.random() * flyArea.width - flyArea.width / 2;
         var _loc2_:* = -(Math.random() * flyArea.height);
         TweenLite.to(lalat,0.1,{
            "x":_loc1_,
            "y":_loc2_,
            "onComplete":flyOver
         });
      }
      
      internal function frame1() : *
      {
         lalat.x = Math.random() * flyArea.width - flyArea.width / 2;
         lalat.y = -(Math.random() * flyArea.height);
         flyOver();
      }
   }
}

