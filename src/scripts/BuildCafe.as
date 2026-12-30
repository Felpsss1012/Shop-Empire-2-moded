package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2516")]
   public dynamic class BuildCafe extends BuildSymbol
   {
      
      public function BuildCafe()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothCafe;
      }
   }
}

