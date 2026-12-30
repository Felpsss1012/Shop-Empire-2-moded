package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2545")]
   public dynamic class BuildEscalator extends BuildSymbol
   {
      
      public function BuildEscalator()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         this.buildRelation = FacilityEscalator;
      }
   }
}

