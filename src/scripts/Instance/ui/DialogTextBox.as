package Instance.ui
{
   import Instance.*;
   import Instance.events.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   
   public class DialogTextBox extends DialogBox
   {
      
      public var textPart:MovieClip;
      
      public var rightPart:MovieClip;
      
      public var bottomPart:MovieClip;
      
      public var leftBottomPart:MovieClip;
      
      public var leftPart:MovieClip;
      
      public var topPart:MovieClip;
      
      public var rightTopPart:MovieClip;
      
      public var legendText:TextField;
      
      public var rightBottomPart:MovieClip;
      
      public var leftTopPart:MovieClip;
      
      public var pointPart:MovieClip;
      
      internal var _text:String;
      
      internal var _animate:Boolean;
      
      internal var currentLength:int;
      
      public function DialogTextBox()
      {
         super();
         _text = "";
         _animate = false;
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         super.Initialize(param1);
         legendText.autoSize = TextFieldAutoSize.CENTER;
         legendText.mouseEnabled = false;
         if(_animate)
         {
            currentLength = 0;
            legendText.text = "";
            addEventListener(Event.ENTER_FRAME,AppearText);
         }
         else
         {
            legendText.text = _text;
            correctTextSize();
         }
      }
      
      internal function AppearText(param1:Event) : void
      {
         var _loc2_:* = relation.world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.gameSpeed)
         {
            if(legendText.text.length >= _text.length)
            {
               removeEventListener(Event.ENTER_FRAME,AppearText);
               break;
            }
            legendText.text = _text.substr(0,currentLength);
            correctTextSize();
            var _loc5_:int = int(currentLength + 1);
            currentLength = _loc5_;
            _loc3_++;
         }
      }
      
      internal function correctTextSize() : void
      {
         legendText.x = -legendText.width / 2;
         legendText.y = -legendText.height - 6;
         textPart.x = legendText.x;
         textPart.y = legendText.y;
         textPart.width = legendText.width;
         textPart.height = legendText.height;
         topPart.x = legendText.x;
         topPart.y = legendText.y - 5;
         topPart.width = legendText.width;
         bottomPart.x = legendText.x;
         bottomPart.width = legendText.width;
         leftPart.x = legendText.x - 5;
         leftPart.y = legendText.y;
         leftPart.height = legendText.height;
         rightPart.x = legendText.x + legendText.width - (rightPart.width - 5);
         rightPart.y = legendText.y;
         rightPart.height = legendText.height;
         leftTopPart.x = leftPart.x;
         leftTopPart.y = topPart.y;
         leftBottomPart.x = leftPart.x;
         rightTopPart.x = legendText.x + legendText.width - 1;
         rightTopPart.y = topPart.y;
         rightBottomPart.x = legendText.x + legendText.width - 1;
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         if(legendText.text.length >= _text.length)
         {
            super.tick(param1);
         }
      }
      
      public function set animate(param1:Boolean) : void
      {
         _animate = param1;
      }
      
      public function get animate() : Boolean
      {
         return _animate;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
         if(!_animate)
         {
            legendText.text = _text;
         }
         else if(this.parent != null)
         {
            currentLength = 0;
            legendText.text = "";
            addEventListener(Event.ENTER_FRAME,AppearText);
         }
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function getShownText() : String
      {
         return legendText.text;
      }
   }
}

