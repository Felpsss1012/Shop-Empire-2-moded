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
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import greensock.TweenLite;
   import greensock.easing.*;
   import greensock.plugins.*;

   [Embed(source="/_assets/assets.swf", symbol="symbol3865")]
   public dynamic class SplashScreen_37 extends MovieClip
   {

      public var lgLogo:MovieClip;

      public var gamesfreeLogo:MovieClip;

      public function SplashScreen_37()
      {
         super();
         addFrameScript(0,frame1,1,frame2);
      }

      public function checkEndGamesfree(param1:Event) : void
      {
         if(gamesfreeLogo.dragonIcon.currentFrame >= gamesfreeLogo.dragonIcon.totalFrames)
         {
            removeEventListener(Event.ENTER_FRAME,checkEndGamesfree);
            TweenLite.to(gamesfreeLogo,0.5,{
               "y":240,
               "scaleY":0,
               "ease":Elastic.easeInOut,
               "onComplete":nextFrame
            });
         }
      }

      public function linkToGamesfree(param1:MouseEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.gamesfree.com");
         navigateToURL(_loc2_,"_blank");
      }

      public function checkEndLG(param1:Event) : void
      {
         if(lgLogo.currentFrame >= lgLogo.totalFrames)
         {
            removeEventListener(Event.ENTER_FRAME,checkEndLG);
            TweenLite.to(lgLogo,0.8,{
               "tint":16777215,
               "onComplete":(root as MovieClip).nextFrame
            });
         }
      }

      public function linkToLG(param1:MouseEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.littlegiantworld.com");
         navigateToURL(_loc2_,"_blank");
      }

      internal function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.ENTER)
         {
            if(root is MovieClip && MovieClip(root).currentFrame == 2)
            {
               (root as MovieClip).nextFrame();
            }
         }
      }

      internal function frame1() : *
      {
         TweenPlugin.activate([TintPlugin]);
         stop();
         tabChildren = false;
         gamesfreeLogo.buttonMode = true;
         gamesfreeLogo.addEventListener(MouseEvent.CLICK,linkToGamesfree);
         addEventListener(Event.ENTER_FRAME,checkEndGamesfree);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,onKeyDown);
      }

      internal function frame2() : *
      {
         lgLogo.buttonMode = true;
         lgLogo.addEventListener(MouseEvent.CLICK,linkToLG);
         addEventListener(Event.ENTER_FRAME,checkEndLG);
      }
   }
}
