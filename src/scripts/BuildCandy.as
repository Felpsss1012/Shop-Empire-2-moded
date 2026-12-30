package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2524")]
   public dynamic class BuildCandy extends BuildSymbol
   {
      
      public function BuildCandy()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothCandy;
      }
   }
}

