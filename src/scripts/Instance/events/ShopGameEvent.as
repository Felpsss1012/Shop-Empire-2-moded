package Instance.events
{
   import flash.events.Event;
   
   public class ShopGameEvent extends Event
   {
      
      public static const BEGIN_GAME:* = "beginGame";
      
      public static const BEGIN_LOAD_GAME:* = "beginLoadGame";
      
      public static const BACK_TO_MENU:* = "backToMenu";
      
      public static const NEW_GAME:* = "newGame";
      
      public static const LOAD_GAME:* = "loadGame";
      
      public static const START_GAME:* = "startGame";
      
      public static const UPDATE:* = "update";
      
      public static const SPEED_CHANGE:* = "speedChange";
      
      public static const POSITION_CHANGE:* = "positionChange";
      
      public static const SCROLL_WITH_MOUSE:* = "scrollWithMouse";
      
      public static const SCROLL_WITH_KEY:* = "scrollWithKey";
      
      public static const HIRE_STAFF:* = "hireStaff";
      
      public static const FIRE_STAFF:* = "fireStaff";
      
      public static const DETAIL_SHOWN:* = "detailShown";
      
      public static const VISITOR_ARRIVE:* = "visitorArrive";
      
      public static const VISITOR_LEAVE:* = "visitorLeave";
      
      public static const BOOTH_CREATED:* = "boothCreated";
      
      public static const BOOTH_DESTROYED:* = "boothDestroyed";
      
      public static const CANCEL_BUILD:* = "cancelBuild";
      
      public static const CASH_UPDATE:* = "cashUpdate";
      
      public static const HALL_ON_UPDATE:* = "hallOnUpdate";
      
      public static const ALARM_STOPPED:* = "alarmStopped";
      
      public static const POPULARITY_UPDATE:* = "popularityUpdate";
      
      public static const PURCHASE_EXTRA_UPGRADE:* = "purchaseExtraUpgrade";
      
      public static const NEW_MISSION_SET:* = "newMissionSet";
      
      public static const MISSION_CLEAR:* = "missionClear";
      
      public static const MISSION_CHANGE:* = "missionChange";
      
      public static const MISSION_COMPLETE:* = "missionComplete";
      
      public static const CHANGE_DAY:* = "changeDay";
      
      public static const COMBO_FOUND:* = "comboFound";
      
      public static const PLAY_THE_GAME:* = "playTheGame";
      
      public static const ACHIEVEMENT_UNLOCKED:* = "achievementUnlocked";
      
      public static const SFX_VOLUME_CHANGE:* = "sfxVolumeChange";
      
      internal var _gameMode:String;
      
      internal var _country:String;
      
      internal var _speed:int;
      
      public function ShopGameEvent(param1:String, param2:String = null, param3:String = null, param4:int = 1, param5:Number = 0)
      {
         super(param1,true,true);
         _gameMode = param2;
         _country = param3;
         _speed = param4;
      }
      
      override public function clone() : Event
      {
         return new ShopGameEvent(type,_gameMode,_country,_speed);
      }
      
      public function get gameMode() : String
      {
         return _gameMode;
      }
      
      public function get country() : String
      {
         return _country;
      }
      
      public function get speed() : int
      {
         return _speed;
      }
   }
}

