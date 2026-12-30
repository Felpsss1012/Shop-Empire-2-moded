package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2511")]
   public dynamic class BuildDrugStore extends BuildSymbol
   {
      
      public function BuildDrugStore()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothDrugStore;
      }
   }
}

