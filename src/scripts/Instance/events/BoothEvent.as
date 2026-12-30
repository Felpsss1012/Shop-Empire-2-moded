package Instance.events
{
   import flash.events.Event;
   
   public class BoothEvent extends Event
   {
      
      public static const BEGIN_UPGRADE:* = "beginUpgrade";
      
      public static const END_UPGRADE:* = "endUpgrade";
      
      public static const BEFORE_FLASHING_UPGRADE:* = "beforeFlashingUpgrade";
      
      public static const AFTER_FLASHING_UPGRADE:* = "afterFlashingUpgrade";
      
      public static const BOOTH_CLICK:* = "boothClick";
      
      public static const BECOMES_ROBBED:* = "becomesRobbed";
      
      public static const ALARM_TRIGGERED:* = "alarmTrigger";
      
      public static const ELEVATOR_EXPANDED:* = "elevatorExpanded";
      
      public static const CREATED:* = "created";
      
      public static const DESTROYED:* = "destroyed";
      
      public static const DOOR_OPENED:* = "doorOpened";
      
      public static const DOOR_CLOSED:* = "doorClosed";
      
      public static const ICE_CREAM_SERVE:* = "iceCreamServe";
      
      public static const HALL_CHANGE_DAY:* = "hallChangeDay";
      
      public static const VISITOR_UPDATE:* = "boothVisitorUpdate";
      
      internal var _boothLevel:int;
      
      public function BoothEvent(param1:String, param2:int = 0)
      {
         super(param1,true,true);
         _boothLevel = param2;
      }
      
      override public function clone() : Event
      {
         return new BoothEvent(type,_boothLevel);
      }
      
      public function get boothLevel() : int
      {
         return _boothLevel;
      }
   }
}

