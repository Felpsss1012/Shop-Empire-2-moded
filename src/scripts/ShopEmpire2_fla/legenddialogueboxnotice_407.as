package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3533")]
   public dynamic class legenddialogueboxnotice_407 extends MovieClip
   {
      
      public var textPart:MovieClip;
      
      public var rightPart:MovieClip;
      
      public var leftBottomPart:MovieClip;
      
      public var bottomPart:MovieClip;
      
      public var leftPart:MovieClip;
      
      public var rightTopPart:MovieClip;
      
      public var topPart:MovieClip;
      
      public var legendText:TextField;
      
      public var rightBottomPart:MovieClip;
      
      public var leftTopPart:MovieClip;
      
      public var pointPart:MovieClip;
      
      public var _text:*;
      
      public function legenddialogueboxnotice_407()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
         legendText.text = _text;
         correctTextSize();
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function correctTextSize() : void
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
      
      internal function frame1() : *
      {
         legendText.autoSize = TextFieldAutoSize.CENTER;
         legendText.mouseEnabled = false;
      }
   }
}

