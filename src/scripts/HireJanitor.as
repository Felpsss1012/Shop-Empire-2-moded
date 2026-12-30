package
{
   import Instance.ui.HireSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1076")]
   public dynamic class HireJanitor extends HireSymbol
   {
      
      public function HireJanitor()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = CrewJanitor;
      }
   }
}

