package ShopEmpire2_fla
{
   import flash.display.*;
   import flash.events.*;

   [Embed(source="/_assets/assets.swf", symbol="symbol3865")]
   public dynamic class SplashScreen_37 extends MovieClip
   {


      public function SplashScreen_37()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         // 9.2: intro removida (gamesfree + Little Giant) - vai direto ao menu principal.
         stop();
         if(root is MovieClip && MovieClip(root).currentFrame == 2)
         {
            MovieClip(root).nextFrame();
         }
      }
   }
}
