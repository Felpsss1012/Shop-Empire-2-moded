package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2502")]
   public dynamic class BuildGadget extends BuildSymbol
   {
      
      public function BuildGadget()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothGadget;
      }
   }
}

