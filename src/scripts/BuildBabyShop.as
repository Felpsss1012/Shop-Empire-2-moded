package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2505")]
   public dynamic class BuildBabyShop extends BuildSymbol
   {
      
      public function BuildBabyShop()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothBabyShop;
      }
   }
}

