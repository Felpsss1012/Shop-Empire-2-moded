package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2549")]
   public dynamic class BuildRestroom extends BuildSymbol
   {
      
      public function BuildRestroom()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         this.buildRelation = FacilityRestroom;
      }
   }
}

