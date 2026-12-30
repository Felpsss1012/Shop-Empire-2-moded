package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2540")]
   public dynamic class BuildTerrace extends BuildSymbol
   {
      
      public function BuildTerrace()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = FacilityTerrace;
      }
   }
}

