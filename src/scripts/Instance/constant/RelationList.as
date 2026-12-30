package Instance.constant
{
   public class RelationList
   {
      
      public static const BTN_CLASS_LIST:* = [UI_ButtonDrugStore,UI_ButtonTattoo,UI_ButtonBabyShop,UI_ButtonGadget,UI_ButtonBookstore,UI_ButtonBoutique,UI_ButtonSalon,UI_ButtonMusic,UI_ButtonToyStore,UI_ButtonSport,UI_ButtonJewelry,UI_ButtonSupermarket,UI_ButtonCake,UI_ButtonIceCream,UI_ButtonBurger,UI_ButtonCandy,UI_ButtonSushi,UI_ButtonSteak,UI_ButtonCafe,UI_ButtonLiquor,UI_ButtonHall,UI_ButtonArcade,UI_ButtonCinema,UI_ButtonRestroom,UI_ButtonElevator,UI_ButtonEscalator,UI_ButtonATM,UI_ButtonTerrace,UI_ButtonParkingLot,UI_ButtonSubway];
      
      public static const BOOTH_CLASS_LIST:* = [BoothDrugStore,BoothTattoo,BoothBabyShop,BoothGadget,BoothBookstore,BoothBoutique,BoothSalon,BoothMusic,BoothToyStore,BoothSport,BoothJewelry,BoothSupermarket,BoothCake,BoothIceCream,BoothBurger,BoothCandy,BoothSushi,BoothSteak,BoothCafe,BoothLiquor,Hall,BoothArcade,BoothCinema,FacilityRestroom,FacilityElevator,FacilityEscalator,FacilityATM,FacilityTerrace,FacilityParkingLot,FacilitySubway];
      
      public static const BUILD_CLASS_LIST:* = [BuildDrugStore,BuildTattoo,BuildBabyShop,BuildGadget,BuildBookstore,BuildBoutique,BuildSalon,BuildMusic,BuildToyStore,BuildSport,BuildJewelry,BuildSupermarket,BuildCake,BuildIceCream,BuildBurger,BuildCandy,BuildSushi,BuildSteak,BuildCafe,BuildLiquor,BuildHall,BuildArcade,BuildCinema,BuildRestroom,BuildElevator,BuildEscalator,BuildATM,BuildTerrace,BuildParkingLot,BuildSubway];
      
      public static const BUILD_NOTE:* = ["Sell medicine and health supplies. Has small size but the item price here is very cheap.","Place for body painting. Has small size and good price but cannot attract much customer.","Sell baby\'s supplies and needs. Has small size and cheap price.","Sell electronic device. Has small size and moderate item price but rare chance a visitor to buy a lot.","Sell many kind of book. Has medium size and moderate item price.","Sell elegant or casual clothes. Has medium size and moderate item price. Favor by girls or women.","Place for people where his or her want to change hair style. Has medium size Favor by girls.","Sell instrument equipment. Has medium size and moderate item price.","Sell kid\'s toys and action figures Has medium size and expensive price.","Sell sport tool and item. Has medium size and expensive price. Favor by men.","Sell rings, necklaces and bracelet. Has medium size and very expensive item price but visitor won\'t buy a lot.","Sell many kind of supplies and needs. Has large size and moderate item price. Visitor often to buy much here."
      ,"Sell bread and cake. Also sell tart cake. Has Small size and cheap price.","Sell ice cream. Has Small size. Has no maximum visitor capacity but enable serve only one visitor at same time. Doesn\'t give many revenue but has many good relations with other booth especially food center.","Sell burgers and french fries. Has medium size and good food price. Many  people like to buy here.","Sell candies and many kind of sweet things. Has medium size and little expensive food.","Sell Japanesse Food. Has medium size and expensive food price.","Sell bbq and hot plates. Has medium size and very expensive food price.","Places where young people hangs out. Has medium size and very expensive food price. Able to increase mood.","Sell a alcoholic drinks and beer. Has medium size. Drinks here is really really very expensive.","Hold Event to boost popularity. Effect depending the running event.","Good entertainment place.Has large size. Gain profit when visitor play here instead of out from here. Boost visitor\'s mood."
      ,"Show movie from any countries. Has large size. Gain profit when visitor enters here instead exit here and get additional income as long visitor here. Boost visitor\'s mood.","Support building. Visitors don\'t need to leave your mall when they need to go.","Support building. Transport between floors. Able to expand.","Support building. Transport between nearest floors. No waiting and no limit.","Support building. Visitors don\'t need to go home when their money has run out.","Support building. Visitors may regain their mood when they have no destination. Some hint may appear there.\nCan\'t be upgraded","Support building. Visitors with car are able to visit your mall. They will bring more money than regular visitor.\nCan be build only at basement.\nCan be entered by up to two cars.","Support building. Train may come and drops many visitor. Can be build only at basement and can\'t be upgraded. You may build up to two subway."];
      
      public static const LOCKED_NOTE:* = ["","Locked Tattoo","","Locked Gadget.","","","","Locked Music Store","????","????","","","","","","Locked Candy Castle","????","????","","????","","????","????","","","","","","Purchase basement lv 1 (extra upgrade).","Purchase basement lv 2 (extra upgrade)."];
      
      public static const HIRE_NOTE:* = ["Solution for dirty mall and trash on the floor.","Solution for electricity problem and alarm disfunction.","Solution for villain visitor and bandit during night.","Make visitor happy."];
      
      public static const HIRE_BUTTON_LIST:* = [UI_ButtonJanitor,UI_ButtonElectrician,UI_ButtonSecurity,UI_ButtonEntertainer];
      
      public static const HIRE_CLASS_LIST:* = [HireJanitor,HireElectrician,HireSecurity,HireEntertainer];
      
      public static const HIRE_TYPE_LIST:* = [CrewJanitor,CrewElectrician,CrewSecurity,CrewEntertainer];
      
      public static const HIRE_SHOW_NAME:* = ["Janitor","Electrician","Security","Entertainer"];
      
      public static const TOGGLE_BUTTON_LIST:* = [UI_ButtonMailBox,UI_ButtonSelect,UI_ButtonDrag,UI_ButtonShop,UI_ButtonFood,UI_ButtonEntertainment,UI_ButtonEmployee,UI_ButtonFacility,UI_ButtonExtra,UI_ButtonStatistic];
      
      public static const TOGGLE_BUTTON_NOTE:* = ["Hints","Select","Drag","Booths","Food","Entertainment","Staff","Facilities","Extra","Statistic"];
      
      public function RelationList()
      {
         super();
      }
      
      public static function getNoteByType(param1:Class) : String
      {
         var _loc4_:* = undefined;
         var _loc2_:* = "";
         var _loc3_:* = BOOTH_CLASS_LIST.indexOf(param1);
         if(_loc3_ >= 0)
         {
            if(_loc3_ in BUILD_NOTE)
            {
               _loc2_ = BUILD_NOTE[_loc3_];
            }
         }
         else
         {
            _loc4_ = HIRE_BUTTON_LIST.indexOf(param1);
            if(_loc4_ >= 0)
            {
               if(_loc4_ in HIRE_NOTE)
               {
                  _loc2_ = HIRE_NOTE[_loc4_];
               }
            }
         }
         return _loc2_;
      }
      
      public static function getLockedNoteByType(param1:Class) : String
      {
         var _loc2_:* = "";
         var _loc3_:* = BTN_CLASS_LIST.indexOf(param1);
         if(_loc3_ >= 0)
         {
            if(_loc3_ in LOCKED_NOTE)
            {
               _loc2_ = LOCKED_NOTE[_loc3_];
            }
         }
         return _loc2_;
      }
      
      public static function getRelationOf(param1:Class) : Class
      {
         var _loc4_:* = undefined;
         var _loc2_:* = null;
         var _loc3_:* = BTN_CLASS_LIST.indexOf(param1);
         if(_loc3_ in BOOTH_CLASS_LIST)
         {
            _loc2_ = BOOTH_CLASS_LIST[_loc3_];
         }
         else
         {
            _loc4_ = HIRE_BUTTON_LIST.indexOf(param1);
            if(_loc4_ in HIRE_TYPE_LIST)
            {
               _loc2_ = HIRE_TYPE_LIST[_loc4_];
            }
         }
         return _loc2_;
      }
   }
}

