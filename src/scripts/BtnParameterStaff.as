package
{
   import Instance.ui.ToggleButton;
   import flash.text.TextFieldAutoSize;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2833")]
   public dynamic class BtnParameterStaff extends ToggleButton
   {
      
      public function BtnParameterStaff()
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

