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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3908")]
   public dynamic class Tutorial_418 extends MovieClip
   {
      
      public var tutorialTextBox:MovieClip;
      
      public var tutorialGirl:MovieClip;
      
      public var _text:String;
      
      public var tutorGirlPosition:Point;
      
      public var theRoot:Object;
      
      public function Tutorial_418()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function Initialize(param1:Event) : void
      {
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         tutorialGirl.gotoAndStop(1);
         tutorialGirl.x = tutorGirlPosition.x;
         tutorialGirl.y = tutorGirlPosition.y;
         tutorialTextBox.visible = false;
         tutorialTextBox.disableTutorial.isActive = !theRoot.tutorialShown;
         TweenLite.from(tutorialGirl,0.3,{
            "x":640,
            "onComplete":showTutorText
         });
         addEventListener(Event.ENTER_FRAME,checkTextUpdate);
      }
      
      public function showTutorText() : void
      {
         TweenLite.killTweensOf(tutorialGirl);
         tutorialGirl.x = tutorGirlPosition.x;
         tutorialGirl.y = tutorGirlPosition.y;
         tutorialTextBox.visible = true;
         tutorialTextBox.text = _text;
         tutorialTextBox.animate();
      }
      
      public function checkTextUpdate(param1:Event) : void
      {
         if(Boolean(tutorialTextBox.isAnimate) && Boolean(tutorialTextBox.visible) && !tutorialTextBox.inDelay)
         {
            if(tutorialGirl.currentFrame < tutorialGirl.totalFrames)
            {
               tutorialGirl.nextFrame();
            }
            else
            {
               tutorialGirl.gotoAndStop(1);
            }
         }
         else
         {
            tutorialGirl.gotoAndStop(1);
         }
      }
      
      public function disappear() : void
      {
         theRoot.tutorialShown = !tutorialTextBox.disableTutorial.isActive;
         tutorialTextBox.visible = false;
         TweenLite.to(tutorialGirl,0.3,{
            "x":640,
            "onComplete":this.parent.removeChild,
            "onCompleteParams":[this]
         });
      }
      
      public function stopMessage() : void
      {
         with(tutorialTextBox)
         {
            if(isAnimate)
            {
               tutorText.htmlText = _text;
               tempAnimatedText = _text;
               animatedText = "";
            }
         }
      }
      
      internal function frame1() : *
      {
         tutorGirlPosition = new Point(tutorialGirl.x,tutorialGirl.y);
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
   }
}

