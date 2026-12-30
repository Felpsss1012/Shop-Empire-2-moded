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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1135")]
   public dynamic class BoothSupermarket extends Booth
   {
      
      public var queue:*;
      
      public var interval:*;
      
      public function BoothSupermarket()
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
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < queue.length)
         {
            _loc4_ = body.getChildByName("exit" + _loc3_);
            _loc5_ = _loc2_.globalToLocal(_loc4_.parent.localToGlobal(new Point(_loc4_.x,_loc4_.y)));
            _loc6_ = 0;
            while(_loc6_ < queue[_loc3_].length)
            {
               queue[_loc3_][_loc6_].x = _loc5_.x;
               queue[_loc3_][_loc6_].y = _loc5_.y;
               _loc6_++;
            }
            _loc3_++;
         }
         body.closedDoor.y = interval * body.OPEN_POS;
         removeEventListener(BoothEvent.AFTER_FLASHING_UPGRADE,afterUpgrade);
      }
      
      internal function frame1() : *
      {
         addEventListener(BoothEvent.BEFORE_FLASHING_UPGRADE,beforeUpgrade);
         queue = new Array(3);
         queue[0] = new Array();
         queue[1] = new Array();
         queue[2] = new Array();
         interval = 0;
      }
   }
}

