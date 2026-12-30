package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1234")]
   public dynamic class shopmusiclv_842 extends MovieClip
   {
      
      public var door:shopmusiclv1door;
      
      public var enterance:MovieClip;
      
      public function shopmusiclv_842()
      {
         super();
         addFrameScript(30,frame31);
      }
      
      internal function frame31() : *
      {
         gotoAndPlay("Broken");
      }
   }
}

