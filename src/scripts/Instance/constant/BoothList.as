package Instance.constant
{
   import Instance.modules.*;
   
   public class BoothList
   {
      
      public static const BOOTH_AVAILABLE:* = [BoothDrugStore,BoothTattoo,BoothBabyShop,BoothGadget,BoothBookstore,BoothBoutique,BoothSalon,BoothMusic,BoothToyStore,BoothSport,BoothJewelry,BoothSupermarket,BoothCake,BoothIceCream,BoothBurger,BoothCandy,BoothSushi,BoothSteak,BoothCafe,BoothLiquor,BoothArcade,BoothCinema];
      
      public static const BOOTH_PRICE:* = [3000,3000,3000,3500,6000,8000,8000,10000,12000,14000,18000,35000,3000,3500,6000,8000,12000,18000,18000,20000,30000,27000];
      
      public static const BOOTH_BOUGHT_CHANCE:* = [70,30,60,20,60,60,20,40,50,55,20,90,70,40,50,60,65,80,75,50,75,85];
      
      public static const BOOTH_ITEM_TRESHOLD:* = [3,2,2,1,3,2,2,1,2,3,1,10,4,4,3,3,2,2,2,1,2,2];
      
      public static const AVERAGE_PRICE:* = [[2,3,4],[4,6,8],[3,5,7],[5,8,10],[5,10,15],[7,12,18],[10,15,20],[10,12,14],[12,15,20],[15,20,25],[30,40,50],[15,20,25],[3,5,7],[5,7,9],[8,10,12],[9,11,13],[10,12,15],[15,17,20],[16,18,20],[18,20,22],[20,22,24],[28,30,32]];
      
      public static const MAX_VISITOR:* = [[5,10,15],[5,10,15],[5,10,15],[5,10,15],[10,20,30],[10,20,30],[10,20,30],[10,20,30],[10,20,30],[10,20,30],[10,20,30],[20,35,-1],[5,10,15],[-1,-1,-1],[10,20,30],[10,20,30],[10,20,30],[10,20,30],[10,20,30],[10,20,30],[20,35,50],[20,35,50]];
      
      public static const UPGRADE_COST:* = [[1500,2000],[1500,2000],[1500,2000],[1700,2500],[3500,4000],[5000,6000],[5000,6000],[6500,8000],[7000,9000],[8000,10000],[10000,15000],[20000,25000],[1500,2000],[1700,2500],[3500,4000],[5000,6000],[8000,10000],[10000,15000],[10000,15000],[12500,17500],[20000,25000],[15000,20000]];
      
      public static const BOOTH_NAME:* = ["DrugStore","Tattoo","BabyShop","Gadget","Bookstore","Boutique","Salon","Music","ToyStore","Sport","Jewelry","Supermarket","Cake","IceCream","Burger","Candy","Sushi","Steak","Cafe","Liquor","Arcade","Cinema"];
      
      public static const BOOTH_SHOW_TEXT:* = ["Drug Store","Tattoo","Baby Shop","Gadget","Bookstore","Boutique","Salon","Music Store","Toy Store","Sport Store","Jewelry","Supermarket","Cake Shop","Ice Cream","Burger","Candy Castle","Sushi Bar","Steak Bar","Cafe","Liquor","Arcade","Cinema"];
      
      public static const FACILITY_LIST:* = [FacilityRestroom,FacilityElevator,FacilityEscalator,FacilityATM,FacilityTerrace,FacilityParkingLot,FacilitySubway];
      
      public static const FACILITY_PRICE:* = [1500,3000,2000,8000,7500,10000,15000];
      
      public static const FACILITY_UPGRADE:* = [[750,1800],[1500,2000],[1000,1500],[4000,5000],null,[7500,9000],null];
      
      public static const EXPAND_COST:* = [1000,1500,2000];
      
      public static const FACILITY_NAME:* = ["Restroom","Elevator","Escalator","ATM","Terrace","ParkingLot","Subway"];
      
      public static const FACILITY_SHOWN_NAME:* = ["Restroom","Elevator","Escalator","ATM","Terrace","Parking Lot","Subway"];
      
      public static const FACILITY_MAX_VISITOR:* = [[5,10,15],[10,15,20],[-1,-1,-1],[-1,-1,-1],[8,8,8],[-1,-1,-1],[-1,-1,-1]];
      
      public static const PARKING_COST:* = [0,10,40];
      
      public static const HALL_PRICE:* = 55000;
      
      public static const HALL_UPGRADE:* = [35000,40000];
      
      public static const HALL_EVENT_TYPE:* = ["Electronic Expo","Car Show","Live Concert","Orchestra"];
      
      public static const HALL_ITEM_PRICE:* = [[30,40,50],[500,600,700],[0,0,0],[0,0,0]];
      
      public static const HALL_TICKET_PRICE:* = [[10,20,30],[50,75,100],[100,150,200],[150,300,450]];
      
      public static const HALL_ADD_EVENT_PRICE:* = [[1000,1250,1500],[1200,1500,1700],[1400,1700,2000],[1500,2000,2500]];
      
      public static const BOOTH_ON_LEVEL:* = [[BoothDrugStore,BoothBabyShop,BoothBookstore,BoothBoutique,BoothSalon,BoothJewelry,BoothSupermarket,BoothIceCream,BoothCake,BoothBurger,BoothCafe],[BoothTattoo,BoothCandy,BoothLiquor,BoothArcade],[BoothGadget,BoothSteak,BoothCinema],[BoothMusic,BoothToyStore],[BoothSport,BoothSushi]];
      
      public static const GENERAL_STORE_LIST:* = [BoothDrugStore,BoothTattoo,BoothBabyShop,BoothGadget,BoothBookstore,BoothBoutique,BoothSalon,BoothMusic,BoothToyStore,BoothSport,BoothJewelry,BoothSupermarket];
      
      public static const FOOD_CENTER_LIST:* = [BoothCake,BoothIceCream,BoothBurger,BoothCandy,BoothSushi,BoothSteak,BoothCafe,BoothLiquor];
      
      public static const ENTERTAINMENT_LIST:* = [BoothArcade,BoothCinema];
      
      public function BoothList()
      {
         super();
      }
      
      public static function compareNameByType(param1:Class) : String
      {
         var _loc2_:* = BOOTH_AVAILABLE.indexOf(param1);
         if(_loc2_ in BOOTH_NAME)
         {
            return BOOTH_NAME[_loc2_];
         }
         _loc2_ = FACILITY_LIST.indexOf(param1);
         if(_loc2_ in FACILITY_NAME)
         {
            return FACILITY_NAME[_loc2_];
         }
         return "";
      }
      
      public static function compareShowNameByType(param1:Class) : String
      {
         var _loc2_:* = BOOTH_AVAILABLE.indexOf(param1);
         if(_loc2_ >= 0)
         {
            return BOOTH_SHOW_TEXT[_loc2_];
         }
         _loc2_ = FACILITY_LIST.indexOf(param1);
         if(_loc2_ >= 0)
         {
            return FACILITY_SHOWN_NAME[_loc2_];
         }
         return "";
      }
      
      public static function compareTypeByName(param1:String) : Class
      {
         var _loc2_:* = null;
         var _loc3_:* = BOOTH_NAME.indexOf(param1);
         if(_loc3_ in BOOTH_AVAILABLE)
         {
            _loc2_ = BOOTH_AVAILABLE[_loc3_];
         }
         else
         {
            _loc3_ = FACILITY_NAME.indexOf(param1);
            if(_loc3_ in FACILITY_LIST)
            {
               _loc2_ = FACILITY_LIST[_loc3_];
            }
         }
         return _loc2_;
      }
      
      public static function comparePriceByType(param1:Class) : Number
      {
         var _loc2_:* = BOOTH_AVAILABLE.indexOf(param1);
         if(_loc2_ in BOOTH_PRICE)
         {
            return BOOTH_PRICE[_loc2_];
         }
         _loc2_ = FACILITY_LIST.indexOf(param1);
         if(_loc2_ in FACILITY_PRICE)
         {
            return FACILITY_PRICE[_loc2_];
         }
         if(param1 == Hall)
         {
            return HALL_PRICE;
         }
         return 0;
      }
      
      public static function getAverageItemPriceByType(param1:Class, param2:int = 0) : Number
      {
         var _loc3_:* = BOOTH_AVAILABLE.indexOf(param1);
         if(_loc3_ in BOOTH_AVAILABLE)
         {
            if(param2 in AVERAGE_PRICE)
            {
               return AVERAGE_PRICE[_loc3_][param2];
            }
            return 0;
         }
         return 0;
      }
      
      public static function getUpgradeCost(param1:Class, param2:Number = 0) : Number
      {
         var _loc3_:* = BOOTH_AVAILABLE.indexOf(param1);
         var _loc4_:* = 0;
         if(_loc3_ in UPGRADE_COST)
         {
            if(param2 in UPGRADE_COST[_loc3_])
            {
               _loc4_ = UPGRADE_COST[_loc3_][param2];
            }
         }
         else
         {
            _loc3_ = FACILITY_LIST.indexOf(param1);
            if(_loc3_ in FACILITY_UPGRADE)
            {
               if(param2 in FACILITY_UPGRADE[_loc3_])
               {
                  _loc4_ = FACILITY_UPGRADE[_loc3_][param2];
               }
            }
            else if(param1 == Hall)
            {
               if(param2 in HALL_UPGRADE)
               {
                  _loc4_ = HALL_UPGRADE[param2];
               }
            }
         }
         return _loc4_;
      }
      
      public static function getBoughtChance(param1:Class) : Number
      {
         var _loc2_:* = BOOTH_AVAILABLE.indexOf(param1);
         if(_loc2_ >= 0)
         {
            return BOOTH_BOUGHT_CHANCE[_loc2_];
         }
         return 0;
      }
      
      public static function getItemTreshold(param1:Class) : Number
      {
         var _loc2_:* = BOOTH_AVAILABLE.indexOf(param1);
         if(_loc2_ >= 0)
         {
            return BOOTH_ITEM_TRESHOLD[_loc2_];
         }
         return 0;
      }
      
      public static function getMaxVisitor(param1:Class, param2:int = 0) : Number
      {
         var _loc3_:* = BOOTH_AVAILABLE.indexOf(param1);
         if(_loc3_ >= 0)
         {
            if(param2 in MAX_VISITOR[_loc3_])
            {
               return MAX_VISITOR[_loc3_][param2];
            }
            return -1;
         }
         _loc3_ = FACILITY_LIST.indexOf(param1);
         if(_loc3_ >= 0)
         {
            if(param2 in FACILITY_MAX_VISITOR[_loc3_])
            {
               return FACILITY_MAX_VISITOR[_loc3_][param2];
            }
            return -1;
         }
         return -1;
      }
      
      public static function getExpandCost(param1:Number) : Number
      {
         if(param1 in EXPAND_COST)
         {
            return EXPAND_COST[param1];
         }
         return 0;
      }
      
      public static function getUpgradeEffect(param1:Object) : String
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = "";
         if(param1.boothLevel < param1.MAX_LEVEL)
         {
            _loc3_ = BOOTH_AVAILABLE.indexOf(Utility.getClass(param1));
            if(_loc3_ >= 0)
            {
               if(_loc3_ in AVERAGE_PRICE)
               {
                  if(param1.boothLevel in AVERAGE_PRICE[_loc3_])
                  {
                     if(_loc2_ is BoothCinema)
                     {
                        _loc2_ = "Ticket = ";
                     }
                     else
                     {
                        _loc2_ = "Average Price = ";
                     }
                     _loc2_ += "$" + Utility.numberToMoney(AVERAGE_PRICE[_loc3_][param1.boothLevel]);
                  }
               }
               if(param1 is BoothIceCream)
               {
                  _loc2_ += "\nQueue serve faster.";
               }
               else
               {
                  if(_loc3_ in MAX_VISITOR)
                  {
                     if(param1.boothLevel in MAX_VISITOR[_loc3_])
                     {
                        _loc4_ = MAX_VISITOR[_loc3_][param1.boothLevel];
                        _loc2_ += "\n" + (_loc4_ > 0 ? "Capacity = " + _loc4_ + "." : "Unlimited capacity.");
                     }
                  }
                  if(param1 is BoothSupermarket)
                  {
                     _loc2_ += "\nQueue serve faster.";
                  }
               }
            }
            else
            {
               _loc5_ = FACILITY_LIST.indexOf(Utility.getClass(param1));
               if(param1 is FacilityRestroom)
               {
                  if(_loc5_ in FACILITY_MAX_VISITOR)
                  {
                     _loc2_ = "Capacity per room = " + FACILITY_MAX_VISITOR[_loc5_][param1.boothLevel];
                  }
               }
               else if(param1 is FacilityElevator)
               {
                  _loc2_ = "Maximum Passanger = &elevatorCapacity";
                  _loc2_ += "\nRoom move faster.";
                  _loc2_ += "\nExpand cost = $" + Utility.numberToMoney(getExpandCost(param1.boothLevel));
               }
               else if(param1 is FacilityEscalator)
               {
                  _loc2_ = "Stairs move faster";
               }
               else if(param1 is FacilityATM)
               {
                  _loc2_ = "Queue serve faster";
                  _loc2_ += "\nReduce electricity trouble.\nAlarm more sensitive.";
               }
               else if(param1 is FacilityParkingLot)
               {
                  if(param1.boothLevel == 2)
                  {
                     _loc2_ += "Becomes VIP parking";
                  }
                  _loc2_ = "Visitor parking here pay " + PARKING_COST[param1.boothLevel];
               }
            }
            if(_loc3_ in BOOTH_AVAILABLE)
            {
               _loc2_ += "\nReduce electricity trouble.\nAlarm more sensitive.";
            }
         }
         else
         {
            _loc2_ = "Upgrade already maxed";
         }
         return _loc2_;
      }
      
      public static function getHallItemPrice(param1:String) : Array
      {
         var _loc2_:* = [];
         var _loc3_:* = HALL_EVENT_TYPE.indexOf(param1);
         if(_loc3_ in HALL_ITEM_PRICE)
         {
            _loc2_ = HALL_ITEM_PRICE[_loc3_].concat();
         }
         return _loc2_;
      }
      
      public static function getHallTicketPrice(param1:String) : Array
      {
         var _loc2_:* = [];
         var _loc3_:* = HALL_EVENT_TYPE.indexOf(param1);
         if(_loc3_ in HALL_TICKET_PRICE)
         {
            _loc2_ = HALL_TICKET_PRICE[_loc3_].concat();
         }
         return _loc2_;
      }
      
      public static function getHallAddEventPrice(param1:String) : Array
      {
         var _loc2_:* = [];
         var _loc3_:* = HALL_EVENT_TYPE.indexOf(param1);
         if(_loc3_ in HALL_ADD_EVENT_PRICE)
         {
            _loc2_ = HALL_ADD_EVENT_PRICE[_loc3_].concat();
         }
         return _loc2_;
      }
   }
}

