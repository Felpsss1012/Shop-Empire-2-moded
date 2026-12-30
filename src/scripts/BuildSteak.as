package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2518")]
   public dynamic class BuildSteak extends BuildSymbol
   {
      
      public function BuildSteak()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothSteak;
      }
   }
}

