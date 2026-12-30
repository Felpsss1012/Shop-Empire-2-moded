package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3597")]
   public dynamic class LinkCatcher_215 extends MovieClip
   {
      
      public var pCloseButton:SimpleButton;
      
      public function LinkCatcher_215()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function pCloseClick(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      internal function frame1() : *
      {
         pCloseButton.addEventListener(MouseEvent.CLICK,pCloseClick);
      }
   }
}

