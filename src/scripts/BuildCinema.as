package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2552")]
   public dynamic class BuildCinema extends BuildSymbol
   {
      
      public function BuildCinema()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothCinema;
      }
   }
}

