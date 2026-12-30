package Instance.constant
{
   public class ShopText
   {
      
      public static const MAP_BRITAIN:* = "mapBritain";
      
      public static const MAP_INDIA:* = "mapIndia";
      
      public static const MAP_ITALY:* = "mapItaly";
      
      public static const MAP_RUSIA:* = "mapRusia";
      
      public static const MAP_ARABIAN:* = "mapArabian";
      
      public static const MAP_LIST:* = [MAP_INDIA,MAP_RUSIA,MAP_ARABIAN,MAP_ITALY,MAP_BRITAIN];
      
      public function ShopText()
      {
         super();
      }
      
      public static function convertToCountry(param1:String) : String
      {
         var _loc2_:* = param1;
         switch(param1)
         {
            case MAP_BRITAIN:
               _loc2_ = "U.K";
               break;
            case MAP_INDIA:
               _loc2_ = "India";
               break;
            case MAP_ITALY:
               _loc2_ = "Italy";
               break;
            case MAP_RUSIA:
               _loc2_ = "Rusia";
               break;
            case MAP_ARABIAN:
               _loc2_ = "Arabia";
         }
         return _loc2_;
      }
   }
}

