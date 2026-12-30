package
{
   import Instance.Booth;
   import Instance.events.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1633")]
   public dynamic class BoothSteak extends Booth
   {
      
      public var interval:*;
      
      public function BoothSteak()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function beforeUpgrade(param1:BoothEvent) : void
      {
         interval = body.closedDoor.y / body.OPEN_POS;
         addEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterUpgrade);
      }
      
      public function afterUpgrade(param1:BoothEvent) : void
      {
         body.closedDoor.y = interval * body.OPEN_POS;
         removeEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterUpgrade);
      }
      
      internal function frame1() : *
      {
         addEventListener(BoothEvent.BEFORE_FLASHING_UPGRADE,beforeUpgrade);
         interval = 0;
      }
   }
}

