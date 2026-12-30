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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1651")]
   public dynamic class shopsushibarlv_750 extends MovieClip
   {
      
      public var rightDoor:MovieClip;
      
      public var leftDoor:MovieClip;
      
      public var enterance:MovieClip;
      
      public const OPEN_LEFT_POS:* = -76;
      
      public const OPEN_RIGHT_POS:* = 58;
      
      public const CLOSE_LEFT_POS:* = 2;
      
      public const CLOSE_RIGHT_POS:* = -1;
      
      public var tParent:*;
      
      public function shopsushibarlv_750()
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
            if(rightDoor.x != OPEN_RIGHT_POS)
            {
               TweenLite.to(rightDoor,0.5,{
                  "x":OPEN_RIGHT_POS,
                  "onComplete":makeInvisible,
                  "onCompleteParams":[rightDoor]
               });
            }
            if(leftDoor.x != OPEN_LEFT_POS)
            {
               TweenLite.to(leftDoor,0.5,{
                  "x":OPEN_LEFT_POS,
                  "onComplete":makeInvisible,
                  "onCompleteParams":[leftDoor]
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
         rightDoor.visible = true;
         leftDoor.visible = true;
         TweenLite.to(rightDoor,0.5,{"x":CLOSE_RIGHT_POS});
         TweenLite.to(leftDoor,0.5,{"x":CLOSE_LEFT_POS});
      }
   }
}

