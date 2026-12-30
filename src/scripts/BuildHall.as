package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2556")]
   public dynamic class BuildHall extends BuildSymbol
   {
      
      public function BuildHall()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = Hall;
      }
   }
}

