package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2530")]
   public dynamic class BuildIceCream extends BuildSymbol
   {
      
      public function BuildIceCream()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothIceCream;
      }
   }
}

