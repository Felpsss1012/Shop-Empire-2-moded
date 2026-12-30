package
{
   import Instance.ui.HireSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1073")]
   public dynamic class HireSecurity extends HireSymbol
   {
      
      public function HireSecurity()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         buildRelation = CrewSecurity;
      }
   }
}

