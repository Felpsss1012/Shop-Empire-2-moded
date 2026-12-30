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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3585")]
   public dynamic class UI_SoundBarWorldmap_213 extends MovieClip
   {
      
      public var sfxIndicator:MovieClip;
      
      public var musicIndicator:MovieClip;
      
      public var sfxBar:MovieClip;
      
      public var musicBar:MovieClip;
      
      public function UI_SoundBarWorldmap_213()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function dragMusicIndicator(param1:MouseEvent) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_MOVE,moveMusicIndicator);
         stage.addEventListener(MouseEvent.MOUSE_UP,releaseMusicIndicator);
      }
      
      public function musicBarHoldDown(param1:MouseEvent) : void
      {
         musicIndicator.x = mouseX;
         dragMusicIndicator(param1);
         updateMusic();
      }
      
      public function moveMusicIndicator(param1:MouseEvent) : void
      {
         musicIndicator.x = mouseX;
         if(musicIndicator.x < musicBar.x)
         {
            musicIndicator.x = musicBar.x;
         }
         else if(musicIndicator.x > musicBar.x + musicBar.width)
         {
            musicIndicator.x = musicBar.x + musicBar.width;
         }
         updateMusic();
      }
      
      public function updateMusic() : void
      {
         var _loc1_:* = root;
         var _loc2_:* = _loc1_.mainProgram;
         _loc2_.bgmVolume = getMusicVolume();
         _loc2_.bgmChannel.soundTransform = _loc2_.bgmTransform;
      }
      
      public function releaseMusicIndicator(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,moveMusicIndicator);
         stage.removeEventListener(MouseEvent.MOUSE_UP,releaseMusicIndicator);
      }
      
      public function dragSFXIndicator(param1:MouseEvent) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_MOVE,moveSFXIndicator);
         stage.addEventListener(MouseEvent.MOUSE_UP,releaseSFXIndicator);
      }
      
      public function sfxBarHoldDown(param1:MouseEvent) : void
      {
         sfxIndicator.x = mouseX;
         dragSFXIndicator(param1);
         updateSFX();
      }
      
      public function moveSFXIndicator(param1:MouseEvent) : void
      {
         sfxIndicator.x = mouseX;
         if(sfxIndicator.x < sfxBar.x)
         {
            sfxIndicator.x = sfxBar.x;
         }
         else if(sfxIndicator.x > sfxBar.x + sfxBar.width)
         {
            sfxIndicator.x = sfxBar.x + sfxBar.width;
         }
         updateSFX();
      }
      
      public function updateSFX() : void
      {
         var _loc1_:* = root;
         var _loc2_:* = _loc1_.mainProgram;
         _loc2_.sfxVolume = getSFXVolume();
         _loc2_.sfxChannel.soundTransform = _loc2_.sfxTransform;
      }
      
      public function releaseSFXIndicator(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,moveSFXIndicator);
         stage.removeEventListener(MouseEvent.MOUSE_UP,releaseSFXIndicator);
      }
      
      public function setMusicVolume(param1:Number) : void
      {
         musicIndicator.x = param1 * musicBar.width + musicBar.x;
      }
      
      public function getMusicVolume() : Number
      {
         return (musicIndicator.x - musicBar.x) / musicBar.width;
      }
      
      public function setSFXVolume(param1:Number) : void
      {
         sfxIndicator.x = param1 * sfxBar.width + sfxBar.x;
      }
      
      public function getSFXVolume() : Number
      {
         return (sfxIndicator.x - sfxBar.x) / sfxBar.width;
      }
      
      internal function frame1() : *
      {
         musicIndicator.buttonMode = true;
         musicIndicator.tabEnabled = false;
         musicBar.buttonMode = true;
         musicBar.tabEnabled = false;
         musicIndicator.addEventListener(MouseEvent.MOUSE_DOWN,dragMusicIndicator);
         musicBar.addEventListener(MouseEvent.MOUSE_DOWN,musicBarHoldDown);
         sfxIndicator.buttonMode = true;
         sfxIndicator.tabEnabled = false;
         sfxBar.buttonMode = true;
         sfxBar.tabEnabled = false;
         sfxIndicator.addEventListener(MouseEvent.MOUSE_DOWN,dragSFXIndicator);
         sfxBar.addEventListener(MouseEvent.MOUSE_DOWN,sfxBarHoldDown);
      }
   }
}

