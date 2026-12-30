package Instance.ui
{
   import Instance.events.ToggleButtonEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class ToggleButton extends MovieClip
   {
      
      public var amount:TextField;
      
      public var arrowPos:MovieClip;
      
      public var somethingNew:MovieClip;
      
      internal var _isActive:Boolean;
      
      public function ToggleButton()
      {
         super();
         this.buttonMode = true;
         this.tabChildren = false;
         this.tabEnabled = false;
         _isActive = false;
         stop();
         addEventListener(MouseEvent.CLICK,DoToggle);
         addEventListener(MouseEvent.MOUSE_OVER,DoOver);
         addEventListener(MouseEvent.MOUSE_OUT,DoOut);
      }
      
      internal function DoToggle(param1:MouseEvent) : void
      {
         _isActive = !_isActive;
         if(_isActive)
         {
            if(this.totalFrames >= 4)
            {
               gotoAndStop(4);
            }
            else
            {
               gotoAndStop(2);
            }
            dispatchEvent(new ToggleButtonEvent(ToggleButtonEvent.ACTIVATE));
         }
         else
         {
            if(this.totalFrames >= 3)
            {
               gotoAndStop(3);
            }
            else
            {
               gotoAndStop(1);
            }
            dispatchEvent(new ToggleButtonEvent(ToggleButtonEvent.DEACTIVATE));
         }
      }
      
      internal function DoOver(param1:MouseEvent) : void
      {
         if(!_isActive)
         {
            if(this.totalFrames >= 3)
            {
               gotoAndStop(3);
            }
         }
         else if(this.totalFrames >= 4)
         {
            gotoAndStop(4);
         }
      }
      
      internal function DoOut(param1:MouseEvent) : void
      {
         if(!_isActive)
         {
            gotoAndStop(1);
         }
         else
         {
            gotoAndStop(2);
         }
      }
      
      public function set isActive(param1:Boolean) : void
      {
         _isActive = param1;
         if(_isActive)
         {
            gotoAndStop(2);
            dispatchEvent(new ToggleButtonEvent(ToggleButtonEvent.FORCE_ACTIVATE));
         }
         else
         {
            gotoAndStop(1);
            dispatchEvent(new ToggleButtonEvent(ToggleButtonEvent.FORCE_DEACTIVATE));
         }
      }
      
      public function get isActive() : Boolean
      {
         return _isActive;
      }
      
      public function enableButton() : void
      {
         buttonMode = true;
         addEventListener(MouseEvent.CLICK,DoToggle);
         addEventListener(MouseEvent.MOUSE_OVER,DoOver);
         addEventListener(MouseEvent.MOUSE_OUT,DoOut);
      }
      
      public function disableButton() : void
      {
         buttonMode = false;
         removeEventListener(MouseEvent.CLICK,DoToggle);
         removeEventListener(MouseEvent.MOUSE_OVER,DoOver);
         removeEventListener(MouseEvent.MOUSE_OUT,DoOut);
      }
      
      public function setEnabledButton(param1:Boolean) : void
      {
         if(param1)
         {
            enableButton();
         }
         else
         {
            disableButton();
         }
      }
   }
}

