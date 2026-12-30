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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1284")]
   public dynamic class BoothSalon extends Booth
   {
      
      public function BoothSalon()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function afterUpgrade(param1:BoothEvent) : void
      {
         if(param1.boothLevel == 3)
         {
            if(boothOpen)
            {
               body.closedDoor.y = body.OPEN_POS;
            }
            else
            {
               body.closedDoor.y = 0;
            }
            removeEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterUpgrade);
         }
      }
      
      internal function frame1() : *
      {
         addEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterUpgrade);
      }
   }
}

