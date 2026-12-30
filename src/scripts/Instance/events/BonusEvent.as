package Instance.events
{
   import flash.events.Event;
   
   public class BonusEvent extends Event
   {
      
      public static const TAKEN:* = "taken";
      
      internal var _amount:Number;
      
      public function BonusEvent(param1:String, param2:Number = 0)
      {
         super(param1,true,true);
         _amount = param2;
      }
      
      override public function clone() : Event
      {
         return new BonusEvent(type);
      }
      
      public function get amount() : Number
      {
         return _amount;
      }
   }
}

