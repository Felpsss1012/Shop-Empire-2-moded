package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2537")]
   public dynamic class BuildParkingLot extends BuildSymbol
   {
      
      public function BuildParkingLot()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = FacilityParkingLot;
      }
   }
}

