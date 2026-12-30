package Instance.constant
{
   import Instance.events.*;
   import flash.events.*;
   
   public class AchievementList
   {
      
      public static const ACHIEVEMENT_DATA:* = [{
         "codeName":"awesome security",
         "notice":"Any three countries have at least 5 securities with max level",
         "listenerType":VisitorEvent.END_PROMOTE,
         "clearCondition":"maxSecurity(3) >= 5"
      },{
         "codeName":"celebration",
         "notice":"Have at least 100 statified visitor.",
         "listenerType":ShopGameEvent.UPDATE,
         "clearCondition":"statisfied >= 100"
      },{
         "codeName":"cool janitors",
         "notice":"Any three countries have at least 5 janitors with max level",
         "listenerType":VisitorEvent.END_PROMOTE,
         "clearCondition":"maxJanitor(3) >= 5"
      },{
         "codeName":"entrepreneur",
         "notice":"Unlock the second country.",
         "listenerType":ShopGameEvent.MISSION_COMPLETE,
         "clearCondition":"cityUnlock >= 2"
      },{
         "codeName":"i like being here",
         "notice":"Have at least 30 statified visitor.",
         "listenerType":ShopGameEvent.UPDATE,
         "clearCondition":"statisfied >= 30"
      },{
         "codeName":"independent mall",
         "notice":"Have all kind of booth in one country (Includeing Hall)",
         "listenerType":ShopGameEvent.BOOTH_CREATED,
         "clearCondition":"boothComplete"
      },{
         "codeName":"loser of the years",
         "notice":"Popularity is not more than 5% during three days",
         "listenerType":"special",
         "clearCondition":"popularity <= 5"
      },{
         "codeName":"mall of the month",
         "notice":"Complete all mission in two countries.",
         "listenerType":ShopGameEvent.MISSION_COMPLETE,
         "clearCondition":"completeMission >= 2"
      },{
         "codeName":"mall rulers",
         "notice":"Complete all mission in four countries.",
         "listenerType":ShopGameEvent.MISSION_COMPLETE,
         "clearCondition":"completeMission >= 4"
      },{
         "codeName":"my favorite mall",
         "notice":"Have at least 60 statified visitors.",
         "listenerType":ShopGameEvent.UPDATE,
         "clearCondition":"statisfied >= 60"
      },{
         "codeName":"nice to meet you",
         "notice":"Enter the credit.",
         "listenerType":"special",
         "clearCondition":"none"
      },{
         "codeName":"on the spot",
         "notice":"All special visitors already visit your mall in any country.",
         "listenerType":ShopGameEvent.VISITOR_ARRIVE,
         "clearCondition":"spVisitorComplete"
      },{
         "codeName":"perfect technician",
         "notice":"Any three countries have at least 5 electrician with max level",
         "listenerType":VisitorEvent.END_PROMOTE,
         "clearCondition":"maxElectrician(3) >= 5"
      },{
         "codeName":"punish indiscipliner",
         "notice":"Neutralize 5 villain visitor at each country",
         "listenerType":VisitorEvent.BEGIN_TRANSFORM_TO_NORMAL,
         "clearCondition":"villainAllCountry >= 5"
      },{
         "codeName":"secret achievement",
         "notice":"Secret achievement. Find It",
         "listenerType":ShopGameEvent.VISITOR_ARRIVE,
         "clearCondition":"secretAchievement",
         "unlockedNotice":"I see the legend coming."
      },{
         "codeName":"special mall",
         "notice":"Any 4 special visitors already come to your mall in any country.",
         "listenerType":ShopGameEvent.VISITOR_ARRIVE,
         "clearCondition":"spVisitor >= 4"
      },{
         "codeName":"super developer",
         "notice":"Upgrade the building 20 times without leaving country.",
         "listenerType":BoothEvent.END_UPGRADE,
         "clearCondition":"upgradeBooth >= 20"
      },{
         "codeName":"super mall",
         "notice":"Purchase any 10 extra upgrade in one country.",
         "listenerType":ShopGameEvent.PURCHASE_EXTRA_UPGRADE,
         "clearCondition":"extraUpgrade >= 10"
      },{
         "codeName":"thanks to segway",
         "notice":"Catch a bandit by segwayed security.",
         "listenerType":VisitorEvent.BEGIN_ARRESTED,
         "clearCondition":"extraType(Segway)"
      },{
         "codeName":"the billionaire",
         "notice":"Have $99,999,999 cash in all countries.",
         "listenerType":ShopGameEvent.CASH_UPDATE,
         "clearCondition":"cashAll >= 99999999"
      },{
         "codeName":"the director",
         "notice":"Unlock all countries.",
         "listenerType":ShopGameEvent.MISSION_COMPLETE,
         "clearCondition":"cityUnlock >= 5"
      },{
         "codeName":"the dream team",
         "notice":"All countries have 3 employees from each type with max level",
         "listenerType":VisitorEvent.END_PROMOTE,
         "clearCondition":"maxEmployee(5) >= 3"
      },{
         "codeName":"the millionaire",
         "notice":"Have $1,000,000 cash in all countries.",
         "listenerType":ShopGameEvent.CASH_UPDATE,
         "clearCondition":"cashAll >= 1000000"
      },{
         "codeName":"the romans",
         "notice":"Play at Italy.",
         "listenerType":ShopGameEvent.PLAY_THE_GAME,
         "clearCondition":"country == mapItaly"
      },{
         "codeName":"the shiek",
         "notice":"Play at Arabia.",
         "listenerType":ShopGameEvent.PLAY_THE_GAME,
         "clearCondition":"country == mapArabian"
      },{
         "codeName":"trouble coming",
         "notice":"Your current mall have 5 build with electricity problem",
         "listenerType":ShopGameEvent.UPDATE,
         "clearCondition":"brokenBooth >= 5"
      },{
         "codeName":"ultimate mall",
         "notice":"Purchase any 20 extra upgrade in one country.",
         "listenerType":ShopGameEvent.PURCHASE_EXTRA_UPGRADE,
         "clearCondition":"extraUpgrade >= 20"
      },{
         "codeName":"ultimate restaurant",
         "notice":"Have 5 kinds of food center booth in one country.",
         "listenerType":ShopGameEvent.BOOTH_CREATED,
         "clearCondition":"foodCenterType >= 5"
      },{
         "codeName":"what have you done",
         "notice":"10 visitors leave your mall with the worst mood in one day.",
         "listenerType":ShopGameEvent.VISITOR_LEAVE,
         "clearCondition":"leavingAngry >= 10"
      },{
         "codeName":"your highness",
         "notice":"Complete all mission in all countries.",
         "listenerType":ShopGameEvent.MISSION_COMPLETE,
         "clearCondition":"completeMission >= 5"
      }];
      
      public function AchievementList()
      {
         super();
      }
      
      public static function getAchievementByName(param1:String) : Object
      {
         var _loc2_:* = null;
         var _loc3_:* = 0;
         while(_loc3_ < ACHIEVEMENT_DATA.length)
         {
            if(ACHIEVEMENT_DATA[_loc3_].codeName == param1)
            {
               _loc2_ = ACHIEVEMENT_DATA[_loc3_];
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public static function checkAchievementGain(param1:Object, param2:Object) : Boolean
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc13_:* = undefined;
         var _loc14_:* = undefined;
         var _loc15_:* = undefined;
         var _loc16_:* = undefined;
         var _loc17_:* = undefined;
         var _loc18_:* = undefined;
         var _loc3_:* = false;
         var _loc4_:* = param2.clearCondition;
         var _loc5_:* = new Array();
         while(_loc4_.indexOf(" ") >= 0)
         {
            _loc7_ = _loc4_.substr(0,_loc4_.indexOf(" "));
            _loc4_ = _loc4_.substr(_loc4_.indexOf(" ") + 1);
            _loc5_.push(_loc7_);
         }
         if(_loc4_.length > 0)
         {
            _loc5_.push(_loc4_);
         }
         var _loc6_:* = 0;
         for(; _loc6_ < _loc5_.length; _loc6_++)
         {
            if(["cityUnlock","statisfied","popularity","completeMission","spVisitor","extraUpgrade","upgradeBooth","country","brokenBooth","foodCenterType","leavingAngry","villainAllCountry","cashAll"].indexOf(_loc5_[_loc6_]) >= 0)
            {
               _loc8_ = 0;
               switch(_loc5_[_loc6_])
               {
                  case "cityUnlock":
                     _loc8_ = param1.cityUnlocked.length;
                     break;
                  case "statisfied":
                     _loc8_ = MissionList.getStatisfiedVisitor(param1.currentGameplay).length;
                     break;
                  case "popularity":
                     _loc8_ = Math.round(param1.currentGameplay.popularity);
                     break;
                  case "completeMission":
                     _loc8_ = param1.getNumberCompleteMission();
                     break;
                  case "villainAllCountry":
                     _loc8_ = param1.getLowestVillainCaptured();
                     break;
                  case "spVisitor":
                     _loc8_ = param1.getSpecialVisitorAlreadyVisit();
                     break;
                  case "upgradeBooth":
                     _loc8_ = param1.upgradeTime;
                     break;
                  case "extraUpgrade":
                     _loc8_ = param1.currentGameplay.upgradePurchaseList.length;
                     break;
                  case "cashAll":
                     _loc8_ = param1.getLowestCash();
                     break;
                  case "country":
                     _loc11_ = param1.currentGameplay.main;
                     _loc8_ = _loc11_.country;
                     break;
                  case "brokenBooth":
                     _loc8_ = param1.currentGameplay.getBrokenBooth().length;
                     break;
                  case "foodCenterType":
                     _loc8_ = param1.getKindOfFoodCenter();
                     break;
                  case "leavingAngry":
                     _loc8_ = param1.currentGameplay.lostVisitor;
               }
               _loc6_++;
               _loc9_ = _loc5_[_loc6_];
               _loc6_++;
               _loc10_ = _loc8_ as Number ? Number(_loc5_[_loc6_]) : _loc5_[_loc6_];
               _loc3_ = _loc9_ == "==" ? _loc8_ == _loc10_ : (_loc9_ == "<" ? _loc8_ < _loc10_ : (_loc9_ == ">" ? _loc8_ > _loc10_ : (_loc9_ == "<=" ? _loc8_ <= _loc10_ : (_loc9_ == ">=" ? _loc8_ >= _loc10_ : false))));
               continue;
            }
            if(["boothComplete","spVisitorComplete","secretAchievement"].indexOf(_loc5_[_loc6_]) >= 0)
            {
               switch(_loc5_[_loc6_])
               {
                  case "boothComplete":
                     _loc3_ = param1.currentGameplay.haveAllBooth() && param1.currentGameplay.hall != null;
                     break;
                  case "spVisitorComplete":
                     _loc3_ = param1.getSpecialVisitorAlreadyVisit() >= VisitorList.SPECIAL_VISITOR_LIST.length;
                     break;
                  case "secretAchievement":
                     _loc3_ = param1.secretAchievementComplete();
               }
               continue;
            }
            if(_loc5_[_loc6_].indexOf("(") < 0)
            {
               continue;
            }
            _loc12_ = _loc5_[_loc6_].substr(0,_loc5_[_loc6_].indexOf("("));
            _loc13_ = _loc5_[_loc6_].substring(_loc5_[_loc6_].indexOf("(") + 1,_loc5_[_loc6_].indexOf(")"));
            if(["maxSecurity","maxJanitor","maxElectrician","maxEmployee"].indexOf(_loc12_) >= 0)
            {
               _loc8_ = 0;
               _loc14_ = param1.getMaxLevelEmployeeNumber("janitor",Number(_loc13_));
               _loc15_ = param1.getMaxLevelEmployeeNumber("electrician",Number(_loc13_));
               _loc16_ = param1.getMaxLevelEmployeeNumber("security",Number(_loc13_));
               _loc17_ = param1.getMaxLevelEmployeeNumber("entertainer",Number(_loc13_));
               switch(_loc12_)
               {
                  case "maxJanitor":
                     _loc8_ = _loc14_;
                     break;
                  case "maxElectrician":
                     _loc8_ = _loc15_;
                     break;
                  case "maxSecurity":
                     _loc8_ = _loc16_;
                     break;
                  case "maxEmployee":
                     _loc8_ = Math.min(Math.min(_loc14_,_loc15_),Math.min(_loc16_,_loc17_));
               }
               _loc6_++;
               _loc9_ = _loc5_[_loc6_];
               _loc6_++;
               _loc10_ = Number(_loc5_[_loc6_]);
               _loc3_ = _loc9_ == "==" ? _loc8_ == _loc10_ : (_loc9_ == "<" ? _loc8_ < _loc10_ : (_loc9_ == ">" ? _loc8_ > _loc10_ : (_loc9_ == "<=" ? _loc8_ <= _loc10_ : (_loc9_ == ">=" ? _loc8_ >= _loc10_ : false))));
               continue;
            }
            if(["extraType"].indexOf(_loc12_) < 0)
            {
               continue;
            }
            _loc18_ = _loc13_.replace(/_/g," ");
            switch(_loc12_)
            {
               case "extraType":
                  _loc3_ = param1.currentGameplay.checkUpgradeByName(_loc18_);
            }
         }
         return _loc3_;
      }
   }
}

