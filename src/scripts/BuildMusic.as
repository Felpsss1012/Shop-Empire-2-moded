package
{
   import Instance.ui.BuildSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2488")]
   public dynamic class BuildMusic extends BuildSymbol
   {
      
      public function BuildMusic()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = BoothMusic;
      }
   }
}

