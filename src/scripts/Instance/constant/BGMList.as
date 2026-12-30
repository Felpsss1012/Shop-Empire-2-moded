package Instance.constant
{
   import Instance.BoothHall;
   
   public class BGMList
   {
      
      public static const COUNTRY_LIST:* = [ShopText.MAP_INDIA,ShopText.MAP_RUSIA,ShopText.MAP_ARABIAN,ShopText.MAP_ITALY,ShopText.MAP_BRITAIN];
      
      public static const MUSIC_COUNTRY_LIST:* = [{
         "intro":BGMIndia1,
         "bgm":[BGMIndia2]
      },{
         "intro":BGMRusia,
         "bgm":[BGMRusia]
      },{
         "intro":BGMArab,
         "bgm":[BGMArab]
      },{
         "intro":BGMItaly,
         "bgm":[BGMItaly]
      },{
         "intro":BGMLondon1,
         "bgm":[BGMLondon2]
      }];
      
      public static const EVENT_LIST:* = [BoothHall.ELEC_EXPO,BoothHall.CAR_SHOW,BoothHall.LIVE_CONCERT,BoothHall.ORCHESTRA,"World Map","Main Menu"];
      
      public static const MUSIC_EVENT_LIST:* = [{
         "intro":BGMEventElecExpo,
         "bgm":[BGMEventElecExpo]
      },{
         "intro":BGMEventCarShow,
         "bgm":[BGMEventCarShow]
      },{
         "intro":BGMEventLiveConcert,
         "bgm":[BGMEventLiveConcert]
      },{
         "intro":null,
         "bgm":[BGMEventBachMinuetinG,BGMEventBethoveenMinuetinG,BGMEventBocheriniMinuet,BGMEventDanceOfTheKnights]
      },{
         "intro":BGMWorldMap1,
         "bgm":[BGMWorldMap1,BGMWorldMap2]
      },{
         "intor":BGMMainMenu,
         "bgm":[BGMMainMenu]
      }];
      
      public function BGMList()
      {
         super();
      }
      
      public static function getMusicAt(param1:String, param2:Boolean = false) : Class
      {
         var _loc5_:* = undefined;
         var _loc3_:* = null;
         var _loc4_:* = COUNTRY_LIST.indexOf(param1);
         if(_loc4_ in MUSIC_COUNTRY_LIST)
         {
            if(param2 && MUSIC_COUNTRY_LIST[_loc4_].intro != null)
            {
               _loc3_ = MUSIC_COUNTRY_LIST[_loc4_].intro;
            }
            else
            {
               _loc5_ = Math.floor(Math.random() * MUSIC_COUNTRY_LIST[_loc4_].bgm.length);
               _loc3_ = MUSIC_COUNTRY_LIST[_loc4_].bgm[_loc5_];
            }
         }
         else
         {
            _loc4_ = EVENT_LIST.indexOf(param1);
            if(_loc4_ in MUSIC_EVENT_LIST)
            {
               if(param2 && MUSIC_EVENT_LIST[_loc4_].intro != null)
               {
                  _loc3_ = MUSIC_EVENT_LIST[_loc4_].intro;
               }
               else
               {
                  _loc5_ = Math.floor(Math.random() * MUSIC_EVENT_LIST[_loc4_].bgm.length);
                  _loc3_ = MUSIC_EVENT_LIST[_loc4_].bgm[_loc5_];
               }
            }
         }
         return _loc3_;
      }
      
      public static function compareBGM(param1:Class, param2:String) : Boolean
      {
         var _loc3_:* = false;
         var _loc4_:* = COUNTRY_LIST.indexOf(param2);
         if(_loc4_ in MUSIC_COUNTRY_LIST)
         {
            _loc3_ = MUSIC_COUNTRY_LIST[_loc4_].intro == param1 || MUSIC_COUNTRY_LIST[_loc4_].bgm.indexOf(param1) >= 0;
         }
         else
         {
            _loc4_ = EVENT_LIST.indexOf(param2);
            if(_loc4_ in MUSIC_EVENT_LIST)
            {
               _loc3_ = MUSIC_EVENT_LIST[_loc4_].intro == param1 || MUSIC_EVENT_LIST[_loc4_].bgm.indexOf(param1) >= 0;
            }
         }
         return _loc3_;
      }
   }
}

