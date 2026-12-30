package ShopEmpire2_fla
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3008")]
   public dynamic class UI_EventSlider_329 extends MovieClip
   {
      
      public var dayBar:MovieClip;
      
      public var dayIndicator:MovieClip;
      
      public var grid:*;
      
      public var gridScale:*;
      
      public function UI_EventSlider_329()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function dragIndicator(param1:MouseEvent) : void
      {
         if(this.enabled)
         {
            stage.addEventListener(MouseEvent.MOUSE_MOVE,moveIndicator);
            stage.addEventListener(MouseEvent.MOUSE_UP,releaseIndicator);
         }
      }
      
      public function holdDown(param1:MouseEvent) : void
      {
         if(this.enabled)
         {
            dayIndicator.x = mouseX;
            dayIndicator.x = Math.round((dayIndicator.x - dayBar.x) / gridScale) * gridScale;
            dragIndicator(param1);
         }
      }
      
      public function moveIndicator(param1:MouseEvent) : void
      {
         dayIndicator.x = mouseX;
         if(dayIndicator.x < dayBar.x)
         {
            dayIndicator.x = dayBar.x;
         }
         else if(dayIndicator.x > dayBar.x + dayBar.width)
         {
            dayIndicator.x = dayBar.x + dayBar.width;
         }
         else
         {
            dayIndicator.x = Math.round((dayIndicator.x - dayBar.x) / gridScale) * gridScale;
         }
      }
      
      public function releaseIndicator(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,moveIndicator);
         stage.removeEventListener(MouseEvent.MOUSE_UP,releaseIndicator);
      }
      
      public function getPosition() : Number
      {
         return (dayIndicator.x - dayBar.x) / dayBar.width * grid;
      }
      
      internal function frame1() : *
      {
         grid = 6;
         gridScale = dayBar.width / grid;
         dayIndicator.buttonMode = true;
         dayIndicator.tabEnabled = false;
         dayBar.buttonMode = true;
         dayBar.tabEnabled = false;
         dayIndicator.addEventListener(MouseEvent.MOUSE_DOWN,dragIndicator);
         dayBar.addEventListener(MouseEvent.MOUSE_DOWN,holdDown);
      }
   }
}

