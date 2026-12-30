package Instance.events
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class VisitorEvent extends Event
   {
      
      public static const VISITOR_CLICK:* = "visitorClick";
      
      public static const BEGIN_PROMOTE:* = "beginPromote";
      
      public static const END_PROMOTE:* = "endPromote";
      
      public static const BEFORE_FLASHING_PROMOTE:* = "beforeFlashingPromote";
      
      public static const AFTER_FLASHING_PROMOTE:* = "afterFlashingPromote";
      
      public static const BEGIN_FIRE:* = "beginFire";
      
      public static const ON_OUT_WORLD:* = "onOutWorld";
      
      public static const OUT_BY_CAR:* = "outByCar";
      
      public static const ENTER_BOOTH:* = "enterBooth";
      
      public static const EXIT_BOOTH:* = "exitBooth";
      
      public static const BECOMES_ENTER_ELEVATOR:* = "becomesEnterElevator";
      
      public static const ENTER_ELEVATOR:* = "enterElevator";
      
      public static const BECOMES_EXIT_ELEVATOR:* = "becomesExitElevator";
      
      public static const OUT_ELEVATOR:* = "outElevator";
      
      public static const ENTER_ESCALATOR:* = "enterEscalator";
      
      public static const OUT_ESCALATOR:* = "outEscalator";
      
      public static const ARRESTED:* = "arrested";
      
      public static const BEGIN_ARRESTED:* = "beginArrested";
      
      public static const REACH_EDGE:* = "reachEdge";
      
      public static const SECURITY_FINISH_ACTION:* = "securityFinishAction";
      
      public static const EXP_GAIN:* = "expGain";
      
      public static const STAMINA_UPDATE:* = "staminaUpdate";
      
      public static const MOOD_UPDATE:* = "staminaUpdate";
      
      public static const GO_HOME_UPDATE:* = "goHomeUpdate";
      
      public static const TRANSFORM_TO_NORMAL:* = "transformToNormal";
      
      public static const BEGIN_TRANSFORM_TO_NORMAL:* = "beginTransformToNormal";
      
      public static const CAR_LOST:* = "carLost";
      
      public static const TRAIN_DROP_VISITOR:* = "trainDropVisitor";
      
      internal var _booth:MovieClip;
      
      internal var _related:MovieClip;
      
      public function VisitorEvent(param1:String, param2:MovieClip = null, param3:MovieClip = null)
      {
         super(param1,true,true);
         _booth = param2;
         _related = param3;
      }
      
      override public function clone() : Event
      {
         return new VisitorEvent(type,_booth);
      }
      
      public function get booth() : MovieClip
      {
         return _booth;
      }
      
      public function get related() : MovieClip
      {
         return _related;
      }
   }
}

