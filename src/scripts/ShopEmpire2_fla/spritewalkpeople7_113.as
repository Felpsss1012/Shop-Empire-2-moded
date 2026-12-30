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
   import greensock.easing.*;
   import greensock.plugins.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3672")]
   public dynamic class spritewalkpeople7_113 extends MovieClip
   {
      
      public var mc:MovieClip;
      
      public var model:*;
      
      public var lastFrame:*;
      
      public var timer:*;
      
      public var wait:*;
      
      public function spritewalkpeople7_113()
      {
         super();
         addFrameScript(0,frame1,61,frame62);
      }
      
      public function animate(param1:Event) : void
      {
         mc.gotoAndStop(model);
         if(mc.body)
         {
            if(lastFrame + 1 >= mc.body.totalFrames)
            {
               mc.body.gotoAndPlay(1);
            }
            else
            {
               mc.body.gotoAndPlay(lastFrame + 1);
            }
            lastFrame = mc.body.currentFrame;
         }
      }
      
      internal function frame1() : *
      {
         TweenPlugin.activate([FramePlugin]);
         model = Math.ceil(Math.random() * mc.totalFrames);
         mc.gotoAndStop(model);
         lastFrame = 1;
         stop();
         timer = Math.random() * 2 + 3;
         wait = Math.random() * 4 + 1;
         TweenLite.to(this,timer,{
            "frame":totalFrames,
            "delay":wait,
            "ease":Linear.easeNone
         });
         addEventListener(Event.ENTER_FRAME,animate);
      }
      
      internal function frame62() : *
      {
         this.gotoAndStop(1);
         removeEventListener(Event.ENTER_FRAME,animate);
      }
   }
}

