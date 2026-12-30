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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1675")]
   public dynamic class BoothSushi extends Booth
   {
      
      public var intervalR:*;
      
      public var intervalL:*;
      
      public function BoothSushi()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function beforeUpgrade(param1:BoothEvent) : void
      {
         var _loc2_:* = body.OPEN_RIGHT_POS - body.CLOSE_RIGHT_POS;
         intervalR = (body.rightDoor.x - body.CLOSE_RIGHT_POS) / _loc2_;
         _loc2_ = body.OPEN_LEFT_POS - body.CLOSE_LEFT_POS;
         intervalL = (body.leftDoor.x - body.CLOSE_LEFT_POS) / _loc2_;
         addEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterUpgrade);
      }
      
      public function afterUpgrade(param1:BoothEvent) : void
      {
         var _loc2_:* = body.OPEN_RIGHT_POS - body.CLOSE_RIGHT_POS;
         body.rightDoor.x = intervalR * _loc2_ + body.CLOSE_RIGHT_POS;
         _loc2_ = body.OPEN_LEFT_POS - body.CLOSE_LEFT_POS;
         body.leftDoor.x = intervalL * _loc2_ + body.CLOSE_LEFT_POS;
         removeEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterUpgrade);
      }
      
      internal function frame1() : *
      {
         addEventListener(BoothEvent.BEFORE_FLASHING_UPGRADE,beforeUpgrade);
         intervalR = 0;
         intervalL = 0;
      }
   }
}

