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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3209")]
   public dynamic class UI_SectorButtonStaff extends SectorPanel
   {
      
      public function UI_SectorButtonStaff()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         staffNumber0.related = btnJanitor;
         staffNumber1.related = btnElectrician;
         staffNumber2.related = btnSecurity;
         staffNumber3.related = btnEntertainer;
      }
   }
}

