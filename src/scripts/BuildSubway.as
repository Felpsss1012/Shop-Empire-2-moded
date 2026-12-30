package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2535")]
   public dynamic class BuildSubway extends BuildSymbol
   {
      
      public function BuildSubway()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = FacilitySubway;
      }
   }
}

