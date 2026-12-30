package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2482")]
   public dynamic class BuildJewelry extends BuildSymbol
   {
      
      public function BuildJewelry()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothJewelry;
      }
   }
}

