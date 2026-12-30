package Instance.constant
{
   import flash.display.*;
   
   public class WorldMapRelation
   {
      
      public static const BTN_NAME:* = ["btnIndia","btnRusia","btnArabian","btnItaly","btnBritain"];
      
      public static const COUNTRY_LIST:* = [ShopText.MAP_INDIA,ShopText.MAP_RUSIA,ShopText.MAP_ARABIAN,ShopText.MAP_ITALY,ShopText.MAP_BRITAIN];
      
      public static const LANDMARK_LIST:* = [WorldMapIndiaLandmark,WorldMapRusiaLandmark,WorldMapDubaiLandmark,WorldMapItalyLandmark,WorldMapLondonLandmark];
      
      public function WorldMapRelation()
      {
         super();
      }
      
      public static function getLandmarkByName(param1:String) : Class
      {
         var _loc2_:* = null;
         var _loc3_:* = BTN_NAME.indexOf(param1);
         if(_loc3_ in LANDMARK_LIST)
         {
            _loc2_ = LANDMARK_LIST[_loc3_];
         }
         return _loc2_;
      }
      
      public static function getCountryByName(param1:String) : String
      {
         var _loc2_:* = "";
         var _loc3_:* = BTN_NAME.indexOf(param1);
         if(_loc3_ in COUNTRY_LIST)
         {
            _loc2_ = COUNTRY_LIST[_loc3_];
         }
         return _loc2_;
      }
   }
}

