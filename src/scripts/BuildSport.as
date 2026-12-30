package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2484")]
   public dynamic class BuildSport extends BuildSymbol
   {
      
      public function BuildSport()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothSport;
      }
   }
}

