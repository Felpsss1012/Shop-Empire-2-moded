package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2491")]
   public dynamic class BuildSalon extends BuildSymbol
   {
      
      public function BuildSalon()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothSalon;
      }
   }
}

