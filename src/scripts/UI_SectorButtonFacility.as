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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3195")]
   public dynamic class UI_SectorButtonFacility extends SectorPanel
   {
      
      public function UI_SectorButtonFacility()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         itemNumber0.related = btnRestroom;
         itemNumber1.related = btnElevator;
         itemNumber2.related = btnEscalator;
         itemNumber3.related = btnAtm;
         itemNumber4.related = btnTerrace;
         itemNumber5.related = btnParkingLot;
         itemNumber6.related = btnSubway;
         lockedSymbol0.related = btnParkingLot;
         lockedSymbol1.related = btnSubway;
      }
   }
}

