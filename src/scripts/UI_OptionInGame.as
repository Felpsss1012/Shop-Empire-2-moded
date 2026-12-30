package
{
   import Instance.constant.DefaultSetting;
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
   import greensock.TweenLite;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3627")]
   public dynamic class UI_OptionInGame extends MovieClip
   {
      
      public var btnSaveAndExit:SimpleButton;
      
      public var bgmSlider:UI_OptionSoundSlider;
      
      public var btnClose:SimpleButton;
      
      public var sfxSlider:UI_OptionSfxSlider;
      
      public var showCameraCheckBox:UI_CheckBox;
      
      public var qualityControl:MovieClip;
      
      public var showTutorialCheckBox:UI_CheckBox;
      
      public var btnSetToDefault:SimpleButton;
      
      public var tRoot:*;
      
      public var theRoot:*;
      
      public var currentQuality:*;
      
      public var currentVolume:*;
      
      public var currentSFXVolume:*;
      
      public function UI_OptionInGame()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function closeThisPage(param1:MouseEvent) : void
      {
         stage.quality = currentQuality;
         theRoot.bgmVolume = currentVolume;
         theRoot.bgmChannel.soundTransform = theRoot.bgmTransform;
         theRoot.sfxVolume = currentSFXVolume;
         theRoot.sfxChannel.soundTransform = theRoot.sfxTransform;
         TweenLite.to(this,0.5,{
            "scaleX":0,
            "scaleY":0,
            "alpha":0,
            "onComplete":this.parent.removeChild,
            "onCompleteParams":[this]
         });
      }
      
      public function saveOption(param1:MouseEvent) : void
      {
         theRoot.tutorialShown = showTutorialCheckBox.isActive;
         theRoot.cameraShown = showCameraCheckBox.isActive;
         TweenLite.to(this,0.5,{
            "scaleX":0,
            "scaleY":0,
            "alpha":0,
            "onComplete":this.parent.removeChild,
            "onCompleteParams":[this]
         });
      }
      
      public function setToDefault(param1:MouseEvent) : void
      {
         stage.quality = DefaultSetting.QUALITY;
         bgmSlider.setPosition(DefaultSetting.VOLUME);
         sfxSlider.setPosition(DefaultSetting.VOLUME);
         theRoot.tutorialShown = DefaultSetting.TUTORIAL_SHOWN;
         showTutorialCheckBox.isActive = theRoot.tutorialShown;
         theRoot.cameraShown = DefaultSetting.CAMERA_SHOWN;
         showTutorialCheckBox.isActive = theRoot.cameraShown;
         qualityControl.setQualitySelection();
      }
      
      public function soundSliderPositionChange(param1:SliderBarEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.indicatorSign.scaleX = _loc2_.getPosition();
         if(_loc2_ == bgmSlider)
         {
            theRoot.bgmVolume = _loc2_.getPosition();
            theRoot.bgmChannel.soundTransform = theRoot.bgmTransform;
         }
         else if(_loc2_ == sfxSlider)
         {
            theRoot.sfxVolume = _loc2_.getPosition();
            theRoot.sfxChannel.soundTransform = theRoot.sfxTransform;
         }
      }
      
      internal function frame1() : *
      {
         tRoot = this.root;
         theRoot = tRoot.mainProgram;
         currentQuality = stage.quality;
         currentVolume = theRoot.bgmVolume;
         currentSFXVolume = theRoot.sfxVolume;
         showTutorialCheckBox.isActive = theRoot.tutorialShown;
         showCameraCheckBox.isActive = theRoot.cameraShown;
         btnClose.addEventListener(MouseEvent.CLICK,closeThisPage);
         btnSaveAndExit.addEventListener(MouseEvent.CLICK,saveOption);
         btnSetToDefault.addEventListener(MouseEvent.CLICK,setToDefault);
         bgmSlider.addEventListener(SliderBarEvent.CHANGE_POSITION,soundSliderPositionChange);
         sfxSlider.addEventListener(SliderBarEvent.CHANGE_POSITION,soundSliderPositionChange);
         bgmSlider.setPosition(theRoot.bgmVolume);
         sfxSlider.setPosition(theRoot.sfxVolume);
      }
   }
}

