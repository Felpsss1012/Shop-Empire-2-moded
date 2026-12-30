package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2521")]
   public dynamic class BuildSushi extends BuildSymbol
   {
      
      public function BuildSushi()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothSushi;
      }
   }
}

