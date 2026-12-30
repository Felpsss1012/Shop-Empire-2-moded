package Instance.events
{
   import flash.events.Event;
   
   public class ParameterDetailEvent extends Event
   {
      
      public static const CHANGE_CATEGORY:* = "changeCategory";
      
      public static const CHANGE_PAGE:* = "changePage";
      
      internal var _param:int;
      
      public function ParameterDetailEvent(param1:String, param2:int = 0)
      {
         super(param1,true,true);
         _param = param2;
      }
      
      override public function clone() : Event
      {
         return new ParameterDetailEvent(type,_param);
      }
      
      public function get param() : int
      {
         return _param;
      }
   }
}

