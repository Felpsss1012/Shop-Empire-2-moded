package Instance.constant
{
   import Instance.modules.*;
   
   public class VisitorList
   {
      
      public static const VISITOR_TYPE_LIST:* = [VisitorAfro,VisitorAfroFemale,VisitorBlondie,VisitorAwam,VisitorBrewok,VisitorCheerGirl,VisitorHiphop,VisitorNegroFemale,VisitorNegroMale,VisitorNerd,VisitorPunk,VisitorReggae,VisitorTeenGirl,VisitorWenart];
      
      public static const VISITOR_VILLAIN_LIST:* = [VisitorAfroVillain,VisitorAwamVillain,VisitorBlondieVillain,VisitorPunkVillain,VisitorWenartVillain];
      
      public static var VISITOR_ORIGIN:Array = new Array();
      
      public static var VISITOR_ORIGIN_TYPE:Array = new Array();
      
      public static const RELATION_VILLAIN_LIST:* = [VisitorAfro,VisitorAwam,VisitorBlondie,VisitorPunk,VisitorWenart];
      
      public static const MALE_LIST:* = [VisitorAfro,VisitorAfroVillain,VisitorAwam,VisitorBrewok,VisitorHiphop,VisitorNegroMale,VisitorPunk,VisitorReggae,VisitorWenart,VisitorIndiaMale,VisitorAsianMale,VisitorArabian,VisitorBussinessman,VisitorAlnord,VisitorChuckNourish,VisitorDustbinBiebir,VisitorMrPeanut,VisitorSteveWork];
      
      public static const FEMALE_LIST:* = [VisitorAfroFemale,VisitorBlondie,VisitorCheerGirl,VisitorNegroFemale,VisitorNerd,VisitorTeenGirl,VisitorBlondieVillain,VisitorAsianFemale,VisitorIndiaFemale,VisitorKateCentertown,VisitorKatyBerry,VisitorKezya,VisitorLadyGogo,VisitorMeleeCyrus];
      
      public static const SPECIAL_VISITOR_LIST:* = [VisitorAlnord,VisitorChuckNourish,VisitorDustbinBiebir,VisitorKateCentertown,VisitorKatyBerry,VisitorKezya,VisitorLadyGogo,VisitorMeleeCyrus,VisitorMrPeanut,VisitorSteveWork];
      
      public static const SPECIAL_VISITOR_NAME:* = ["Alnord Swasanasegar","Chuck Nourish","Dustbin Biebir","Kate Centertown","Katy Berry","Kezya","Lady Gogo","Melee Cyrus","Mr.Peanut","Steve Work"];
      
      public static const SPECIAL_VISITOR_CAR_TYPE:* = ["Gray Skyline","Green Jeep","Blue Skyline","Ferari","Ferari","Green Skyline","Brown Skyline","Blue Skyline","Green VW","Nothing"];
      
      public static const SPECIAL_VISITOR_MUST_HAVE_CAR:* = [VisitorAlnord,VisitorKateCentertown,VisitorLadyGogo,VisitorMrPeanut];
      
      public static const NORMAL:* = "normal";
      
      public static const VILLAIN:* = "villain";
      
      public static const SPECIAL:* = "special";
      
      public static const STAFF_AVAILABLE:* = [CrewJanitor,CrewElectrician,CrewSecurity,CrewEntertainer];
      
      public static const STAFF_NAME:* = ["Janitor","Electrician","Security","Entertainer"];
      
      public static const STAFF_PRICE:* = [120,150,180,200];
      
      public static const STAFF_WAGE:* = [[30,55,80],[45,75,115],[60,90,130],[75,100,150]];
      
      public static const STAFF_PROMOTE:* = [[90,100],[100,120],[120,150],[150,180]];
      
      public static var BANDIT_ON_COUNTRY:Array = new Array();
      
      public static var CRIME_INCREMENT:Array = new Array();
      
      VISITOR_ORIGIN[ShopText.MAP_INDIA] = [VisitorIndiaFemale,VisitorIndiaMale];
      VISITOR_ORIGIN[ShopText.MAP_RUSIA] = [VisitorAsianFemale,VisitorAsianMale];
      VISITOR_ORIGIN[ShopText.MAP_ARABIAN] = [VisitorArabian];
      VISITOR_ORIGIN[ShopText.MAP_ITALY] = [VisitorBussinessman];
      VISITOR_ORIGIN[ShopText.MAP_BRITAIN] = [VisitorAsianFemale,VisitorAsianMale,VisitorBussinessman];
      VISITOR_ORIGIN_TYPE["India"] = [VisitorIndiaFemale,VisitorIndiaMale];
      VISITOR_ORIGIN_TYPE["Asian"] = [VisitorAsianFemale,VisitorAsianMale];
      VISITOR_ORIGIN_TYPE["Arabic"] = [VisitorArabian];
      BANDIT_ON_COUNTRY[ShopText.MAP_INDIA] = [BanditNormal];
      BANDIT_ON_COUNTRY[ShopText.MAP_RUSIA] = [BanditNormal,BanditNormal,BanditNinja];
      BANDIT_ON_COUNTRY[ShopText.MAP_ARABIAN] = [BanditNormal,BanditNinja,BanditNinja];
      BANDIT_ON_COUNTRY[ShopText.MAP_ITALY] = [BanditNormal,BanditNinja,BanditNinja,BanditGlider,BanditGlider];
      BANDIT_ON_COUNTRY[ShopText.MAP_BRITAIN] = [BanditNormal,BanditNormal,BanditNinja,BanditNinja,BanditNinja,BanditGlider,BanditGlider,BanditGlider,BanditUltimate];
      CRIME_INCREMENT[ShopText.MAP_INDIA] = 0.5;
      CRIME_INCREMENT[ShopText.MAP_RUSIA] = 0.75;
      CRIME_INCREMENT[ShopText.MAP_ARABIAN] = 1;
      CRIME_INCREMENT[ShopText.MAP_ITALY] = 1.5;
      CRIME_INCREMENT[ShopText.MAP_BRITAIN] = 2;
      
      public function VisitorList()
      {
         super();
      }
      
      public static function getRandomVisitorList(param1:String = "") : Class
      {
         var _loc2_:* = param1 in VISITOR_ORIGIN ? VISITOR_ORIGIN[param1] : [];
         var _loc3_:* = VISITOR_TYPE_LIST.concat(_loc2_);
         var _loc4_:* = Math.floor(Math.random() * _loc3_.length);
         return _loc3_[_loc4_];
      }
      
      public static function getRandomFemaleVisitorList(param1:String = "") : Class
      {
         var _loc6_:* = undefined;
         var _loc2_:* = param1 in VISITOR_ORIGIN ? VISITOR_ORIGIN[param1] : [];
         var _loc3_:* = VISITOR_TYPE_LIST.concat(_loc2_);
         var _loc4_:* = 0;
         while(_loc4_ < MALE_LIST.length)
         {
            _loc6_ = _loc3_.indexOf(MALE_LIST[_loc4_]);
            if(_loc6_ in _loc3_)
            {
               _loc3_.splice(_loc6_,1);
            }
            _loc4_++;
         }
         var _loc5_:* = Math.floor(Math.random() * _loc3_.length);
         return _loc3_[_loc5_];
      }
      
      public static function getRandomMaleVisitorList(param1:String = "") : Class
      {
         var _loc6_:* = undefined;
         var _loc2_:* = param1 in VISITOR_ORIGIN ? VISITOR_ORIGIN[param1] : [];
         var _loc3_:* = VISITOR_TYPE_LIST.concat(_loc2_);
         var _loc4_:* = 0;
         while(_loc4_ < FEMALE_LIST.length)
         {
            _loc6_ = _loc3_.indexOf(FEMALE_LIST[_loc4_]);
            if(_loc6_ in _loc3_)
            {
               _loc3_.splice(_loc6_,1);
            }
            _loc4_++;
         }
         var _loc5_:* = Math.floor(Math.random() * _loc3_.length);
         return _loc3_[_loc5_];
      }
      
      public static function getRandomVillainList() : Class
      {
         var _loc1_:* = Math.floor(Math.random() * VISITOR_VILLAIN_LIST.length);
         return VISITOR_VILLAIN_LIST[_loc1_];
      }
      
      public static function compareGenderByType(param1:Class) : Boolean
      {
         return MALE_LIST.indexOf(param1) >= 0 || FEMALE_LIST.indexOf(param1) < 0;
      }
      
      public static function compareTypeOfVisitor(param1:Class) : String
      {
         return VISITOR_VILLAIN_LIST.indexOf(param1) >= 0 ? VILLAIN : NORMAL;
      }
      
      public static function compareVillainVisitorType(param1:Class) : Class
      {
         var _loc2_:* = null;
         var _loc3_:* = VISITOR_VILLAIN_LIST.indexOf(param1);
         if(_loc3_ in RELATION_VILLAIN_LIST)
         {
            _loc2_ = RELATION_VILLAIN_LIST[_loc3_];
         }
         return _loc2_;
      }
      
      public static function compareNameByType(param1:Class) : String
      {
         var _loc2_:* = "";
         var _loc3_:* = STAFF_AVAILABLE.indexOf(param1);
         if(_loc3_ in STAFF_NAME)
         {
            _loc2_ = STAFF_NAME[_loc3_];
         }
         return _loc2_;
      }
      
      public static function compareTypeByName(param1:String) : Class
      {
         var _loc2_:* = null;
         var _loc3_:* = STAFF_NAME.indexOf(param1);
         if(_loc3_ in STAFF_AVAILABLE)
         {
            _loc2_ = STAFF_AVAILABLE[_loc3_];
         }
         return _loc2_;
      }
      
      public static function comparePriceByType(param1:Class) : Number
      {
         var _loc2_:* = STAFF_AVAILABLE.indexOf(param1);
         if(_loc2_ >= 0)
         {
            return STAFF_PRICE[_loc2_];
         }
         return 0;
      }
      
      public static function compareWageByType(param1:Class, param2:int = 0) : Number
      {
         var _loc3_:* = STAFF_AVAILABLE.indexOf(param1);
         if(_loc3_ >= 0)
         {
            return STAFF_WAGE[_loc3_][param2];
         }
         return 0;
      }
      
      public static function getPromotionCost(param1:Class, param2:int = 0) : Number
      {
         var _loc3_:* = STAFF_AVAILABLE.indexOf(param1);
         if(_loc3_ in STAFF_PROMOTE)
         {
            if(param2 in STAFF_PROMOTE)
            {
               return STAFF_PROMOTE[_loc3_][param2];
            }
            return 0;
         }
         return 0;
      }
      
      public static function getSpecialVisitorName(param1:Class) : String
      {
         var _loc2_:* = "Unknown";
         var _loc3_:* = SPECIAL_VISITOR_LIST.indexOf(param1);
         if(_loc3_ in SPECIAL_VISITOR_NAME)
         {
            _loc2_ = SPECIAL_VISITOR_NAME[_loc3_];
         }
         return _loc2_;
      }
      
      public static function getSpecialVisitorType(param1:String) : Class
      {
         var _loc2_:* = null;
         var _loc3_:* = SPECIAL_VISITOR_NAME.indexOf(param1);
         if(_loc3_ in SPECIAL_VISITOR_LIST)
         {
            _loc2_ = SPECIAL_VISITOR_LIST[_loc3_];
         }
         return _loc2_;
      }
      
      public static function getFansOf(param1:Object) : Class
      {
         var _loc6_:* = undefined;
         var _loc2_:* = null;
         var _loc3_:* = new Array();
         var _loc4_:* = SPECIAL_VISITOR_LIST.concat();
         var _loc5_:* = 0;
         for(; _loc5_ < _loc4_.length; _loc5_++)
         {
            _loc6_ = _loc4_[_loc5_];
            if(param1.specialVisitorFans.indexOf(_loc6_) >= 0)
            {
               continue;
            }
            switch(_loc6_)
            {
               case VisitorDustbinBiebir:
                  if(Calculate.chance(30))
                  {
                     if(!param1.gender)
                     {
                        _loc3_.push(_loc6_);
                     }
                  }
                  break;
               case VisitorKatyBerry:
                  if(Calculate.chance(30))
                  {
                     if(param1.gender)
                     {
                        _loc3_.push(_loc6_);
                     }
                  }
                  break;
               case VisitorMrPeanut:
                  if(Calculate.chance(40))
                  {
                     _loc3_.push(_loc6_);
                  }
                  break;
               default:
                  if(Calculate.chance(15))
                  {
                     _loc3_.push(_loc6_);
                  }
            }
         }
         if(Calculate.chance(30))
         {
            if(!param1.gender)
            {
               if(param1.specialVisitorFans.indexOf(VisitorDustbinBiebir) < 0)
               {
                  _loc3_.push(VisitorDustbinBiebir);
               }
            }
            else if(param1.gender)
            {
               if(param1.specialVisitorFans.indexOf(VisitorKatyBerry) < 0)
               {
                  _loc3_.push(VisitorKatyBerry);
               }
            }
         }
         if(Calculate.chance(40))
         {
            if(param1.specialVisitorFans.indexOf(VisitorMrPeanut) < 0)
            {
               _loc3_.push(VisitorMrPeanut);
            }
         }
         if(Calculate.chance(15))
         {
         }
         if(_loc3_.length > 0)
         {
            _loc2_ = _loc3_[Math.floor(Math.random() * _loc3_.length)];
         }
         return _loc2_;
      }
      
      public static function getUpgradeEffect(param1:Object) : String
      {
         var _loc2_:* = "";
         if(param1.employeeLevel < param1.MAX_LEVEL)
         {
            if(param1 is CrewJanitor)
            {
               _loc2_ = "Clean faster.";
            }
            else if(param1 is CrewElectrician)
            {
               _loc2_ = "Repair faster.";
            }
            else if(param1 is CrewSecurity)
            {
               _loc2_ = "Increase line of sight\nRun faster.";
            }
            else if(param1 is CrewEntertainer)
            {
               _loc2_ = "Increase visitor\'s mood faster.";
            }
            if(param1.SPEED_LV != null)
            {
               if(param1.SPEED_LV[param1.employeeLevel] > param1.SPEED_LV[param1.employeeLevel - 1])
               {
                  _loc2_ += "\nWalk faster.";
               }
            }
            _loc2_ += "\nStamina decrease slower.";
            _loc2_ += "\nWage per shift = " + compareWageByType(Utility.getClass(param1),param1.employeeLevel);
         }
         else
         {
            _loc2_ = "Level Max.";
         }
         return _loc2_;
      }
      
      public static function isMustHaveCar(param1:Class) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:* = SPECIAL_VISITOR_MUST_HAVE_CAR.indexOf(param1);
         return _loc3_ >= 0;
      }
      
      public static function getCarType(param1:Class) : String
      {
         var _loc2_:* = "random";
         var _loc3_:* = SPECIAL_VISITOR_LIST.indexOf(param1);
         if(_loc3_ in SPECIAL_VISITOR_CAR_TYPE)
         {
            _loc2_ = SPECIAL_VISITOR_CAR_TYPE[_loc3_];
         }
         return _loc2_;
      }
      
      public static function getRandomBanditOnCountry(param1:String) : Class
      {
         var _loc3_:* = undefined;
         var _loc2_:* = null;
         if(param1 in BANDIT_ON_COUNTRY)
         {
            _loc3_ = Math.floor(Math.random() * BANDIT_ON_COUNTRY[param1].length);
            _loc2_ = BANDIT_ON_COUNTRY[param1][_loc3_];
         }
         return _loc2_;
      }
      
      public static function getCrimeIncrement(param1:String) : Number
      {
         var _loc2_:* = 0;
         if(param1 in CRIME_INCREMENT)
         {
            _loc2_ = CRIME_INCREMENT[param1];
         }
         return _loc2_;
      }
   }
}

