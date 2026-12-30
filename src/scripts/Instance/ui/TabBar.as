package Instance.ui
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class TabBar extends MovieClip
   {
      
      public var LabelText:TextField;
      
      internal var _active:Boolean;
      
      internal var _activeTextColor:uint = 0;
      
      internal var _inActiveTextColor:uint = 16777215;
      
      public function TabBar()
      {
         super();
         this.buttonMode = true;
         this.tabEnabled = false;
         LabelText.mouseEnabled = false;
         _active = true;
         stop();
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
         addEventListener(MouseEvent.CLICK,onClick);
      }
      
      internal function onClick(param1:MouseEvent) : void
      {
      }
      
      internal function Initialize(param1:Event) : void
      {
         checkActive();
      }
      
      internal function checkActive() : void
      {
         if(_active)
         {
            gotoAndStop("Active");
            LabelText.textColor = _activeTextColor;
         }
         else
         {
            gotoAndStop("Inactive");
            LabelText.textColor = _inActiveTextColor;
         }
      }
      
      public function set active(param1:Boolean) : void
      {
         _active = param1;
         checkActive();
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function setText(param1:String) : void
      {
         LabelText.text = param1;
      }
      
      public function set activeTextColor(param1:uint) : void
      {
         _activeTextColor = param1;
         checkActive();
      }
      
      public function get activeTextColor() : uint
      {
         return _activeTextColor;
      }
      
      public function set inActiveTextColor(param1:uint) : void
      {
         _inActiveTextColor = param1;
         checkActive();
      }
      
      public function get inActiveTextColor() : uint
      {
         return _inActiveTextColor;
      }
   }
}

