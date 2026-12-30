package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2527")]
   public dynamic class BuildBurger extends BuildSymbol
   {
      
      public function BuildBurger()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothBurger;
      }
   }
}

