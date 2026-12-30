package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2497")]
   public dynamic class BuildBookstore extends BuildSymbol
   {
      
      public function BuildBookstore()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothBookstore;
      }
   }
}

