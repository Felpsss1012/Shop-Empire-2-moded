package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2508")]
   public dynamic class BuildTattoo extends BuildSymbol
   {
      
      public function BuildTattoo()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothTattoo;
      }
   }
}

