package
{
   import Instance.ui.HireSymbol;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1089")]
   public dynamic class HireEntertainer extends HireSymbol
   {
      
      public function HireEntertainer()
      {
         super();
         addFrameScript(0,frame1,1,frame2,2,frame3,3,frame4,4,frame5,5,frame6);
      }
      
      internal function frame1() : *
      {
         buildRelation = CrewEntertainer;
      }
      
      internal function frame2() : *
      {
         buildRelation = CrewEntertainer;
      }
      
      internal function frame3() : *
      {
         buildRelation = CrewEntertainer;
      }
      
      internal function frame4() : *
      {
         buildRelation = CrewEntertainer;
      }
      
      internal function frame5() : *
      {
         buildRelation = CrewEntertainer;
      }
      
      internal function frame6() : *
      {
         buildRelation = CrewEntertainer;
      }
   }
}

