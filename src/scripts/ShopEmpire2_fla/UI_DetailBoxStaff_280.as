package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3062")]
   public dynamic class UI_DetailBoxStaff_280 extends MovieClip
   {
      
      public var star0:MovieClip;
      
      public var star1:MovieClip;
      
      public var currentDuty:TextField;
      
      public var star2:MovieClip;
      
      public var staminaBar:MovieClip;
      
      public var expBar:MovieClip;
      
      public var starSymbol:Array;
      
      public var cropContainer:*;
      
      public var blinkDelay:*;
      
      public function UI_DetailBoxStaff_280()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function blinkDutyStat(param1:Event) : void
      {
         if(this.visible)
         {
            if(blinkDelay > 0)
            {
               var _loc3_:Number = blinkDelay - 1;
               blinkDelay = _loc3_;
            }
            else
            {
               currentDuty.visible = !currentDuty.visible;
               blinkDelay = 24;
            }
         }
      }
      
      internal function frame1() : *
      {
         buttonMode = true;
         tabEnabled = false;
         currentDuty.mouseEnabled = false;
         starSymbol = [star0,star1,star2];
         cropContainer = new MovieClip();
         blinkDelay = 0;
         addChildAt(cropContainer,1);
         addEventListener(Event.ENTER_FRAME,blinkDutyStat);
      }
   }
}

