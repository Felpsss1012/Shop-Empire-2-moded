package
{
   import Instance.ui.ToggleButton;
   import flash.text.TextFieldAutoSize;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2836")]
   public dynamic class BtnParameterVisitor extends ToggleButton
   {
      
      public function BtnParameterVisitor()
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

