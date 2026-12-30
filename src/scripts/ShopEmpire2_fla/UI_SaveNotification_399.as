package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import greensock.TweenLite;
   import greensock.easing.Linear;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3521")]
   public dynamic class UI_SaveNotification_399 extends MovieClip
   {
      
      public var shadowNotice:TextField;
      
      public var saveNotice:TextField;
      
      public var _text:String;
      
      public function UI_SaveNotification_399()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function turnToWhite() : void
      {
         TweenLite.to(saveNotice,0.2,{
            "tint":16777215,
            "onComplete":turnToGreen,
            "ease":Linear.easeNone
         });
      }
      
      public function turnToGreen() : void
      {
         TweenLite.to(saveNotice,0.2,{
            "tint":null,
            "onComplete":turnToWhite,
            "ease":Linear.easeNone
         });
      }
      
      public function Initialize(param1:Event) : void
      {
         turnToWhite();
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      public function removed(param1:Event) : void
      {
         TweenLite.killTweensOf(saveNotice);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
         saveNotice.text = _text;
         shadowNotice.text = _text;
      }
      
      internal function frame1() : *
      {
         saveNotice.autoSize = TextFieldAutoSize.LEFT;
         shadowNotice.autoSize = TextFieldAutoSize.LEFT;
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
   }
}

