package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2494")]
   public dynamic class BuildBoutique extends BuildSymbol
   {
      
      public function BuildBoutique()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothBoutique;
      }
   }
}

