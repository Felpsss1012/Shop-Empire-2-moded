package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2554")]
   public dynamic class BuildArcade extends BuildSymbol
   {
      
      public function BuildArcade()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothArcade;
      }
   }
}

