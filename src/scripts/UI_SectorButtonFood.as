package
{
   import Instance.ui.SectorPanel;
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3293")]
   public dynamic class UI_SectorButtonFood extends SectorPanel
   {
      
      public function UI_SectorButtonFood()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         itemNumber0.related = btnCake;
         itemNumber1.related = btnIceCream;
         itemNumber2.related = btnBurger;
         itemNumber3.related = btnCafe;
         itemNumber4.related = btnCandy;
         itemNumber5.related = btnLiquor;
         itemNumber6.related = btnSteak;
         itemNumber7.related = btnSushi;
         lockedSymbol0.related = btnCake;
         lockedSymbol1.related = btnIceCream;
         lockedSymbol2.related = btnBurger;
         lockedSymbol3.related = btnCafe;
         lockedSymbol4.related = btnCandy;
         lockedSymbol5.related = btnLiquor;
         lockedSymbol6.related = btnSteak;
         lockedSymbol7.related = btnSushi;
      }
   }
}

