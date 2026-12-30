package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import greensock.TweenLite;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3085")]
   public dynamic class UIStaffDetailWorkTimeArea_294 extends MovieClip
   {
      
      public var workArea:TextField;
      
      public var workTimePullDownButton:SimpleButton;
      
      public var workTime:TextField;
      
      public var workAreaSpeedDial:MovieClip;
      
      public var workTimePullDown:MovieClip;
      
      public var onTween:*;
      
      public function UIStaffDetailWorkTimeArea_294()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function pullDownButtonOnClick(param1:MouseEvent) : void
      {
         if(!onTween)
         {
            if(!workTimePullDown.visible)
            {
               showWorkTimePullDown();
            }
            else
            {
               hideWorkTimePullDown();
            }
         }
      }
      
      public function showWorkTimePullDown() : void
      {
         onTween = true;
         workTimePullDown.visible = true;
         workTimePullDown.scaleY = 1;
         TweenLite.from(workTimePullDown,0.3,{
            "scaleY":0,
            "onComplete":totalShow
         });
      }
      
      public function totalShow() : void
      {
         onTween = false;
      }
      
      public function hideWorkTimePullDown() : void
      {
         onTween = true;
         TweenLite.to(workTimePullDown,0.3,{
            "scaleY":0,
            "onComplete":hidePullDown
         });
      }
      
      public function hidePullDown() : void
      {
         onTween = false;
         workTimePullDown.visible = false;
      }
      
      internal function frame1() : *
      {
         workArea.autoSize = TextFieldAutoSize.LEFT;
         workArea.mouseEnabled = false;
         workTime.autoSize = TextFieldAutoSize.LEFT;
         workTime.mouseEnabled = false;
         workTimePullDownButton.tabEnabled = false;
         workTimePullDownButton.addEventListener(MouseEvent.CLICK,pullDownButtonOnClick);
         workTimePullDown.scaleY = 0;
         workTimePullDown.visible = false;
         onTween = false;
      }
   }
}

