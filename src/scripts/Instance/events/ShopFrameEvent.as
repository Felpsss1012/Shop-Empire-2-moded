package Instance.events
{
   import flash.events.Event;
   
   public class ShopFrameEvent extends Event
   {
      
      public static const ENTER_SOME_FRAME:* = "enterSomeFrame";
      
      internal var _frameNumber:int;
      
      internal var _frameLabel:String;
      
      public function ShopFrameEvent(param1:String, param2:int, param3:String = "")
      {
         super(param1,true,true);
         _frameNumber = param2;
         _frameLabel = param3;
      }
      
      override public function clone() : Event
      {
         return new ShopFrameEvent(type,_frameNumber,_frameLabel);
      }
      
      public function get frameNumber() : int
      {
         return _frameNumber;
      }
      
      public function get frameLabel() : String
      {
         return _frameLabel;
      }
   }
}

