package
{
   import Instance.ui.ToggleButton;
   import flash.text.TextFieldAutoSize;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2830")]
   public dynamic class BtnParameterBooth extends ToggleButton
   {
      
      public function BtnParameterBooth()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         amount.mouseEnabled = false;
         amount.autoSize = TextFieldAutoSize.CENTER;
      }
   }
}

