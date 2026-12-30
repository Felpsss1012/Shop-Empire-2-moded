package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2514")]
   public dynamic class BuildLiquor extends BuildSymbol
   {
      
      public function BuildLiquor()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothLiquor;
      }
   }
}

