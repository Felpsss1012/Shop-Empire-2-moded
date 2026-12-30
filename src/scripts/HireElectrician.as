package
{
   import Instance.ui.HireSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1092")]
   public dynamic class HireElectrician extends HireSymbol
   {
      
      public function HireElectrician()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = CrewElectrician;
      }
   }
}

