package ShopEmpire2_fla
{
   import Instance.constant.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3764")]
   public dynamic class MainMenu_156 extends MovieClip
   {
      
      public var middleBox:MovieClip;
      
      public var youtubeLink:MovieClip;
      
      public var btnClose:SimpleButton;
      
      public var creditText:MovieClip;
      
      public var creditBox:MovieClip;
      
      public var facebookLink:MovieClip;
      
      public var animationCredit:MovieClip;
      
      public var tRoot:*;
      
      public var theRoot:*;
      
      public var animationDelay:*;
      
      public function MainMenu_156()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function expandCreditBox() : void
      {
         TweenLite.to(creditBox.middleBox,0.5,{
            "scaleY":1,
            "onUpdate":correctLowerBox,
            "onComplete":startAnimationCredit
         });
      }
      
      public function correctLowerBox() : void
      {
         creditBox.lowerBox.y = 5 + 250 * creditBox.middleBox.scaleY;
      }
      
      public function initCreditTextAnimation() : void
      {
         creditText.y = creditBox.y + creditBox.height + 10;
         TweenLite.to(creditText,45,{
            "y":creditBox.y - creditText.height - 10,
            "onComplete":initCreditTextAnimation,
            "ease":Linear.easeNone
         });
      }
      
      public function startAnimationCredit() : void
      {
         initCreditTextAnimation();
         animationCredit.playAnimation();
         addEventListener(Event.ENTER_FRAME,checkEndOfAnimation);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      public function checkEndOfAnimation(param1:Event) : void
      {
         var _loc2_:* = animationCredit.getChildAt(0);
         if(_loc2_ != null)
         {
            if(animationDelay > 0)
            {
               if(animationDelay >= 12)
               {
                  animationCredit.stopAnimation();
               }
               var _loc4_:Number = animationDelay - 1;
               animationDelay = _loc4_;
               if(animationDelay <= 0)
               {
                  animationCredit.playAnimation();
               }
            }
            else if(_loc2_.currentFrame >= _loc2_.totalFrames)
            {
               if(animationCredit.currentFrame == animationCredit.totalFrames)
               {
                  animationCredit.gotoAndStop(1);
               }
               else
               {
                  animationCredit.nextFrame();
               }
               animationDelay = 12;
            }
         }
      }
      
      public function removed(param1:Event) : void
      {
         animationCredit.stopAnimation();
         removeEventListener(Event.ENTER_FRAME,checkEndOfAnimation);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      public function linkToFacebook(param1:MouseEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.facebook.com/Littlegiantworld");
         navigateToURL(_loc2_,"_blank");
      }
      
      public function linkToYoutube(param1:MouseEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.youtube.com/user/LittleGiantWorld");
         navigateToURL(_loc2_,"_blank");
      }
      
      internal function frame1() : *
      {
         tRoot = root;
         theRoot = tRoot.mainProgram;
         if(!theRoot.achievementIsGain(AchievementList.getAchievementByName("nice to meet you")))
         {
            theRoot.unlockAchievement("nice to meet you");
         }
         animationDelay = 0;
         creditBox.middleBox.scaleY = 0;
         correctLowerBox();
         animationCredit.stop();
         animationCredit.stopAnimation();
         creditText.y = 100;
         TweenLite.from(this,0.5,{
            "scaleX":0,
            "scaleY":0,
            "alpha":0,
            "onComplete":expandCreditBox
         });
         facebookLink.buttonMode = true;
         youtubeLink.buttonMode = true;
         facebookLink.addEventListener(MouseEvent.CLICK,linkToFacebook);
         youtubeLink.addEventListener(MouseEvent.CLICK,linkToYoutube);
      }
   }
}

