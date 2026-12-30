package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol721")]
   public dynamic class CashSymbol extends MovieClip
   {
      
      public var cashText:TextField;
      
      public function CashSymbol()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         cashText.autoSize = TextFieldAutoSize.CENTER;
         cashText.x = -cashText.width / 2;
         cashText.y = -cashText.height / 2;
      }
   }
}

