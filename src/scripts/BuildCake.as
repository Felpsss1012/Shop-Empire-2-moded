package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2533")]
   public dynamic class BuildCake extends BuildSymbol
   {
      
      public function BuildCake()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothCake;
      }
   }
}

