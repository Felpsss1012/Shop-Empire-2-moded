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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3864")]
   public dynamic class IntroLittleGiant_56 extends MovieClip
   {
      
      public var seTrans:*;
      
      public var vol:*;
      
      public var newSE:*;
      
      public function IntroLittleGiant_56()
      {
         super();
         addFrameScript(0,frame1,1,frame2,81,frame82,126,frame127);
      }
      
      internal function frame1() : *
      {
         seTrans = new SoundTransform();
         vol = 0.8;
      }
      
      internal function frame2() : *
      {
         if(!vol && vol != 0)
         {
            vol = 1;
         }
         seTrans.volume = vol;
      }
      
      internal function frame82() : *
      {
         newSE = new SE_Intro_Explode();
         newSE.play(0,0,seTrans);
      }
      
      internal function frame127() : *
      {
         stop();
      }
   }
}

