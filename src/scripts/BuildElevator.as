package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2547")]
   public dynamic class BuildElevator extends BuildSymbol
   {
      
      public function BuildElevator()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         this.buildRelation = FacilityElevator;
      }
   }
}

