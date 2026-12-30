package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2486")]
   public dynamic class BuildToyStore extends BuildSymbol
   {
      
      public function BuildToyStore()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothToyStore;
      }
   }
}

