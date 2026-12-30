package Instance.events
{
   import flash.events.Event;
   
   public class ShopCommandEvent extends Event
   {
      
      public static const CALL_COMMAND:* = "callCommand";
      
      public static const RETURN_TO_WORLD_MAP:* = "returnToWorldMap";
      
      public static const RETURN_TO_MAIN_MENU:* = "returnToMainMenu";
      
      internal var _command:String;
      
      public function ShopCommandEvent(param1:String, param2:String = "")
      {
         super(param1,true,true);
         _command = param2;
      }
      
      override public function clone() : Event
      {
         return new ShopCommandEvent(type,_command);
      }
      
      public function get command() : String
      {
         return _command;
      }
   }
}

