package ShopEmpire2_fla
{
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
   import greensock.TweenLite;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1857")]
   public dynamic class facilityATMlv_699 extends MovieClip
   {
      
      public var queue1:MovieClip;
      
      public var queue2:MovieClip;
      
      public var closedDoor:MovieClip;
      
      public var enterance:MovieClip;
      
      public const OPEN_POS:* = -52;
      
      public var tParent:*;
      
      public function facilityATMlv_699()
      {
         super();
         addFrameScript(0,frame1,30,frame31,31,frame32);
      }
      
      public function makeInvisible(param1:DisplayObject) : void
      {
         param1.visible = false;
      }
      
      internal function frame1() : *
      {
         tParent = this.parent;
         if(tParent.boothOpen)
         {
            if(closedDoor.y != OPEN_POS)
            {
               TweenLite.to(closedDoor,0.5,{
                  "y":OPEN_POS,
                  "onComplete":makeInvisible,
                  "onCompleteParams":[closedDoor]
               });
            }
         }
      }
      
      internal function frame31() : *
      {
         gotoAndPlay("Broken");
      }
      
      internal function frame32() : *
      {
         closedDoor.visible = true;
         TweenLite.to(closedDoor,0.5,{"y":0});
      }
   }
}

