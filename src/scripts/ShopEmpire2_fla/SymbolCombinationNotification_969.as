package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol753")]
   public dynamic class SymbolCombinationNotification_969 extends MovieClip
   {
      
      public var left:MovieClip;
      
      public var topLeft:MovieClip;
      
      public var top:MovieClip;
      
      public var right:MovieClip;
      
      public var bottomLeft:MovieClip;
      
      public var notificationSymbol:MovieClip;
      
      public var topRight:MovieClip;
      
      public var bottom:MovieClip;
      
      public var notificationText:TextField;
      
      public var center:MovieClip;
      
      public var bottomRight:MovieClip;
      
      public var textWidth:*;
      
      public var textHeight:*;
      
      public function SymbolCombinationNotification_969()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         notificationText.autoSize = TextFieldAutoSize.CENTER;
         notificationText.mouseEnabled = false;
         textWidth = Math.max(notificationText.width + 5,114);
         textHeight = Math.max(notificationText.height + 1,13);
         notificationText.x = -textWidth;
         notificationText.y = -textHeight;
         center.width = textWidth + 10;
         center.x = right.x - center.width;
         center.height = textHeight - (bottom.height - 2) - (top.height - 2);
         center.y = bottom.y - center.height;
         right.height = center.height;
         right.y = center.y;
         bottom.width = center.width;
         bottom.x = center.x;
         top.width = center.width;
         top.x = center.x;
         top.y = center.y - top.height;
         left.height = center.height;
         left.y = center.y;
         left.x = center.x - left.width;
         topLeft.x = left.x;
         topLeft.y = top.y;
         bottomLeft.x = left.x;
         topRight.y = top.y;
         notificationSymbol.x = left.x;
         notificationSymbol.y = left.y + left.height / 2;
      }
   }
}

