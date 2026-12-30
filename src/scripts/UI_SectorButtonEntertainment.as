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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3220")]
   public dynamic class UI_SectorButtonEntertainment extends SectorPanel
   {
      
      public function UI_SectorButtonEntertainment()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         itemNumber0.related = btnArcade;
         itemNumber1.related = btnCinema;
         lockedSymbol0.related = btnArcade;
         lockedSymbol1.related = btnCinema;
      }
   }
}

