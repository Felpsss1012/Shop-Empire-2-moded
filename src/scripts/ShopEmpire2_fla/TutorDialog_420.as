package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3907")]
   public dynamic class TutorDialog_420 extends MovieClip
   {
      
      public var disableTutorial:TutorDisableTutor;
      
      public var tutorText:TextField;
      
      public var _text:String;
      
      public var animatedText:String;
      
      public var tempAnimatedText:String;
      
      public var isAnimate:Boolean;
      
      public var textIsComplete:Boolean;
      
      public var inDelay:Boolean;
      
      public function TutorDialog_420()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function skipMessage(param1:MouseEvent) : void
      {
         if(isAnimate)
         {
            tutorText.htmlText = _text;
            tempAnimatedText = _text;
            animatedText = "";
         }
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function animate() : void
      {
         isAnimate = true;
         textIsComplete = false;
         animatedText = _text;
         tempAnimatedText = "";
         addEventListener(Event.ENTER_FRAME,animateText);
      }
      
      public function animateText(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = tempAnimatedText;
         if(animatedText.length > 0)
         {
            if(animatedText.charAt(0) != "<")
            {
               _loc2_ += animatedText.charAt(0);
               animatedText = animatedText.substr(1);
            }
            else
            {
               _loc3_ = animatedText.indexOf(">");
               _loc2_ += animatedText.substring(0,_loc3_ + 1);
               animatedText = animatedText.substr(_loc3_ + 1);
            }
            tutorText.htmlText = _text;
            tempAnimatedText = _loc2_;
         }
         else
         {
            textIsComplete = true;
            isAnimate = false;
            removeEventListener(Event.ENTER_FRAME,animateText);
         }
      }
      
      internal function frame1() : *
      {
         textIsComplete = false;
         inDelay = false;
         tutorText.mouseEnabled = false;
         buttonMode = true;
         addEventListener(MouseEvent.CLICK,skipMessage);
      }
   }
}

