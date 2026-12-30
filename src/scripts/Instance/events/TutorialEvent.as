package Instance.events
{
   import flash.events.Event;
   
   public class TutorialEvent extends Event
   {
      
      public static const TUTORIAL_END:* = "tutorialEnd";
      
      public function TutorialEvent(param1:String)
      {
         super(param1);
      }
      
      override public function clone() : Event
      {
         return new TutorialEvent(type);
      }
   }
}

