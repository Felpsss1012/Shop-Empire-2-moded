package Instance.events
{
   import flash.events.Event;
   
   public class InformationTableEvent extends Event
   {
      
      public static const ON_CLOSE:* = "onClose";
      
      internal var _lastX:Number;
      
      internal var _lastY:Number;
      
      public function InformationTableEvent(param1:String, param2:Number = 0, param3:Number = 0)
      {
         super(param1,true,true);
         _lastX = param2;
         _lastY = param3;
      }
      
      override public function clone() : Event
      {
         return new InformationTableEvent(type,_lastX,_lastY);
      }
      
      public function get lastX() : Number
      {
         return _lastX;
      }
      
      public function get lastY() : Number
      {
         return _lastY;
      }
   }
}

