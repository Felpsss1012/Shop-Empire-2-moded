package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2477")]
   public dynamic class BuildSupermarket extends BuildSymbol
   {
      
      public function BuildSupermarket()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothSupermarket;
      }
   }
}

