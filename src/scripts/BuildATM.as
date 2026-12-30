package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2543")]
   public dynamic class BuildATM extends BuildSymbol
   {
      
      public function BuildATM()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = FacilityATM;
      }
   }
}

