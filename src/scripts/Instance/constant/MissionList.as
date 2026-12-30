package Instance.constant
{
   public class MissionList
   {
      
      public static var MISSION_DATA:Array = new Array();
      
      MISSION_DATA[ShopText.MAP_INDIA] = [{
         "note":"Build a booth",
         "condition":"booth >= 1",
         "reward":50
      },{
         "note":"Have a visitor visits your mall",
         "condition":"visitor >= 1",
         "reward":100
      },{
         "note":"Hire a janitor",
         "condition":"janitor >= 1",
         "reward":100
      },{
         "note":"Hire an electrician",
         "condition":"electrician >= 1",
         "reward":100
      },{
         "note":"Build 3 booths",
         "condition":"booth >= 3",
         "reward":500
      },{
         "note":"Build a parking lot (now it\'s free)",
         "condition":"parking >= 1",
         "reward":500
      },{
         "note":"Build a restroom",
         "condition":"restroom >= 1",
         "reward":200
      },{
         "note":"Hire a security",
         "condition":"security >= 1",
         "reward":100
      },{
         "note":"Build an elevator/escalator to access upper floor",
         "condition":"elevator >= 1 || upperEscalator >= 1",
         "reward":200
      },{
         "note":"Build a booth at first floor",
         "condition":"boothFloor(0) >= 1",
         "reward":200
      },{
         "note":"Hire an entertainer",
         "condition":"entertainer >= 1",
         "reward":100
      },{
         "note":"Make at least a visitor happy",
         "condition":"statisfied >= 1",
         "reward":700
      },{
         "note":"Raise your popularity to 25%",
         "condition":"popularity >= 25",
         "reward":1000
      },{
         "note":"Have 20 visitors visit your mall",
         "condition":"visitor >= 20",
         "reward":1000
      },{
         "note":"Catch a bandit",
         "condition":"banditCaptured >= 1",
         "reward":1500
      },{
         "note":"Have one of your staff promoted",
         "condition":"staffLevel(2) >= 1",
         "reward":500
      },{
         "note":"Build a Terrace",
         "condition":"terrace >= 1",
         "reward":500
      },{
         "note":"Build an ATM",
         "condition":"atm >= 1",
         "reward":500
      },{
         "note":"A special visitor visits your mall",
         "condition":"spVisitor >= 1",
         "reward":1500
      },{
         "note":"Purchase an extra upgrade other than Basement Lv 1",
         "condition":"extraExcept(Basement_Lv_1) >= 1",
         "reward":2000
      },{
         "note":"Neutralized a villain visitor",
         "condition":"villainCaptured >= 1",
         "reward":1500
      },{
         "note":"Have one of your booth upgraded",
         "condition":"boothLevel(2) >= 1",
         "reward":2000
      },{
         "note":"Raise your popularity to 50%",
         "condition":"popularity >= 50",
         "reward":3000
      },{
         "note":"Earn $10,000 profit",
         "condition":"profit >= 10000",
         "reward":"Unlock Rusia"
      }];
      MISSION_DATA[ShopText.MAP_RUSIA] = [{
         "note":"Build tattoo shop",
         "condition":"boothType(Tattoo) >= 1",
         "reward":100
      },{
         "note":"Build Candy Castle",
         "condition":"boothType(Candy) >= 1",
         "reward":200
      },{
         "note":"Raise your popularity to 25%",
         "condition":"popularity >= 25",
         "reward":500
      },{
         "note":"Build 3 floors",
         "condition":"floorNum >= 3",
         "reward":1000
      },{
         "note":"Hire 4 entertainers",
         "condition":"entertainer >= 4",
         "reward":1500
      },{
         "note":"Have 30 visitors visit your mall",
         "condition":"visitor >= 30",
         "reward":2000
      },{
         "note":"Catch 3 bandits in one night",
         "condition":"banditCapturedOneNight >= 3",
         "reward":3000
      },{
         "note":"Promote 2 staffs",
         "condition":"staffLevel(2) >= 2",
         "reward":1000
      },{
         "note":"Build Liquor Shop",
         "condition":"boothType(Liquor) >= 1",
         "reward":400
      },{
         "note":"Purchase Super Mop (Extra Upgrade)",
         "condition":"extraType(Super_Mop)",
         "reward":2000
      },{
         "note":"Build an Arcade",
         "condition":"boothType(Arcade) >= 1",
         "reward":700
      },{
         "note":"Purchase Basement Lv 1 (Extra Upgrade)",
         "condition":"extraType(Basement_Lv_1)",
         "reward":7500
      },{
         "note":"Being visited by Lady Gogo",
         "condition":"spVisitorType(Lady_Gogo)",
         "reward":2000
      },{
         "note":"Purchase Super Shoes (Extra upgrades)",
         "condition":"extraType(Super_Shoes)",
         "reward":3000
      },{
         "note":"Have 5 upgraded booths",
         "condition":"boothLevel(2) >= 5",
         "reward":5000
      },{
         "note":"Purchase Special Trolley (Extra upgrades)",
         "condition":"extraType(Special_Trolley)",
         "reward":5000
      },{
         "note":"Build hall",
         "condition":"hall",
         "reward":5000
      },{
         "note":"Upgrade an Arcade to Lv.3",
         "condition":"boothLevelType(Arcade,3) >= 1",
         "reward":5000
      },{
         "note":"Hold Car Show Event",
         "condition":"hallEvent(Car_Show)",
         "reward":1500
      },{
         "note":"Earn $20,000 profit",
         "condition":"profit >= 10000",
         "reward":"Unlock Arabia"
      }];
      MISSION_DATA[ShopText.MAP_ARABIAN] = [{
         "note":"Build a gadget shop",
         "condition":"boothType(Gadget) >= 1",
         "reward":100
      },{
         "note":"Raise your popularity to 25%",
         "condition":"popularity >= 25",
         "reward":1000
      },{
         "note":"Have 7 booths",
         "condition":"booth >= 7",
         "reward":1000
      },{
         "note":"Upgrade an escalator to lv.3",
         "condition":"escalatorLevel(3) >= 1",
         "reward":300
      },{
         "note":"Hire 10 staffs",
         "condition":"staff >= 10",
         "reward":500
      },{
         "note":"Catch 5 bandits in one night",
         "condition":"banditCapturedOneNight >= 5",
         "reward":5000
      },{
         "note":"Promote 4 staffs",
         "condition":"staffLevel(2) >= 4",
         "reward":2000
      },{
         "note":"Have 2 upgraded elevators",
         "condition":"elevatorLevel(2) >= 2",
         "reward":200
      },{
         "note":"Hire 10 securities",
         "condition":"security >= 10",
         "reward":2500
      },{
         "note":"Neutralize 10 villain visitors",
         "condition":"villainCaptured >= 10",
         "reward":7500
      },{
         "note":"Purchase Generator Set (extra upgrade)",
         "condition":"extraType(Generator_Set)",
         "reward":6000
      },{
         "note":"Earn $15,000 profit",
         "condition":"profit >= 15000",
         "reward":5000
      },{
         "note":"Purchase Cool Mannequin (Extra Upgrade)",
         "condition":"extraType(Cool_Mannequin)",
         "reward":4000
      },{
         "note":"Build cinema & Steak Resto",
         "condition":"boothType(Cinema) >= 1 && boothType(Steak) >= 1",
         "reward":4500
      },{
         "note":"Catch 15 bandit",
         "condition":"banditCaptured >= 15",
         "reward":15000
      },{
         "note":"Make at least 30 visitors happy",
         "condition":"statisfied >= 30",
         "reward":10000
      },{
         "note":"Raise your popularity to 50%",
         "condition":"popularity >= 50",
         "reward":5000
      },{
         "note":"Build 4 parking lots",
         "condition":"parking >= 4",
         "reward":8000
      },{
         "note":"Upgrade any parking lot to VIP parking",
         "condition":"parkingLevel(3) >= 1",
         "reward":5000
      },{
         "note":"Build a subway",
         "condition":"subway >= 1",
         "reward":10000
      },{
         "note":"Earn $25,000 profit",
         "condition":"profit >= 25000",
         "reward":"Unlock Italy"
      }];
      MISSION_DATA[ShopText.MAP_ITALY] = [{
         "note":"Build music shop and toy shop",
         "condition":"boothType(Music) >= 1 && boothType(ToyStore) >= 1",
         "reward":500
      },{
         "note":"Catch 8 bandits in one night",
         "condition":"banditCapturedOneNight >= 8",
         "reward":12000
      },{
         "note":"Have 12 booths in your mall",
         "condition":"booth >= 12",
         "reward":5000
      },{
         "note":"Raise your popularity to 50%",
         "condition":"popularity >= 50",
         "reward":3000
      },{
         "note":"Have 8 upgraded booths ",
         "condition":"boothLevel(2) >= 8",
         "reward":8000
      },{
         "note":"Build 4 floor",
         "condition":"floorNum >= 4",
         "reward":2000
      },{
         "note":"Hire 30 employees",
         "condition":"staff >= 30",
         "reward":4500
      },{
         "note":"Purchase Wagyu Red Meat (Extra Upgrade)",
         "condition":"extraType(Wagyu_Red_Meat)",
         "reward":5500
      },{
         "note":"Earn $17,500 profit",
         "condition":"profit >= 17500",
         "reward":7500
      },{
         "note":"Neutralize 20 villain visitors",
         "condition":"villainCaptured >= 20",
         "reward":12000
      },{
         "note":"Purchase Prohibition Sign (Extra Upgrade)",
         "condition":"extraType(Prohibition_Sign)",
         "reward":7500
      },{
         "note":"Build 6 parking lot",
         "condition":"parking >= 6",
         "reward":10000
      },{
         "note":"Send at least $50,000 to your previous mall at once",
         "condition":"transfer >= 50000",
         "reward":10000
      },{
         "note":"Hold Event Orchestra",
         "condition":"hallEvent(Orchestra)",
         "reward":2000
      },{
         "note":"Have 10 escalator fully upgraded",
         "condition":"escalatorLevel(3) >= 10",
         "reward":5000
      },{
         "note":"Purchase Red Carpet (extra Upgrade)",
         "condition":"extraType(Red_Carpet)",
         "reward":8000
      },{
         "note":"Hold car show event at least for 4 days",
         "condition":"runEvent(Car_Show) >= 4",
         "reward":8000
      },{
         "note":"Upgrade your hall to lv.2",
         "condition":"hallLevel >= 2",
         "reward":15000
      },{
         "note":"Make at least 40 visitors happy",
         "condition":"statisfied >= 40",
         "reward":15000
      },{
         "note":"Visited by Alnord Swasanasegar",
         "condition":"spVisitorType(Alnord_Swasanasegar)",
         "reward":7500
      },{
         "note":"Earn $30.000 profit",
         "condition":"profit >= 30000",
         "reward":"Unlock U.K"
      }];
      MISSION_DATA[ShopText.MAP_BRITAIN] = [{
         "note":"Build sport shop and sushi bar",
         "condition":"boothType(Sport) >= 1 && boothType(Sushi) >= 1",
         "reward":500
      },{
         "note":"Make at least 4 good relation combo",
         "condition":"comboFound >= 4",
         "reward":2500
      },{
         "note":"Have 3 floor",
         "condition":"floorNum >= 3",
         "reward":3500
      },{
         "note":"Have 40 visitors visit your mall",
         "condition":"visitor >= 4",
         "reward":4000
      },{
         "note":"Earn $15,000 profit",
         "condition":"profit >= 15000",
         "reward":5000
      },{
         "note":"Purchase Amazing LCD TV (Extra Upgrade)",
         "condition":"extraType(Amazing_LCD_TV)",
         "reward":7000
      },{
         "note":"Have 8 VIP parking",
         "condition":"parkingLevel(3) >= 8",
         "reward":15000
      },{
         "note":"Visited by 5 special visitor in a day",
         "condition":"spVisitor >= 5",
         "reward":17000
      },{
         "note":"Buy Da Vinci\'s Art (Extra Upgrade)",
         "condition":"extraType(Da_Vinci\'s_Art)",
         "reward":10000
      },{
         "note":"Upgrade Hall to Max Level",
         "condition":"hallLevel >= 3",
         "reward":18000
      },{
         "note":"Earn $30,000 profit",
         "condition":"profit >= 30000",
         "reward":12000
      },{
         "note":"Build 8 floor",
         "condition":"floorNum >= 8",
         "reward":15000
      },{
         "note":"Have all kind of your booths",
         "condition":"boothComplete",
         "reward":20000
      },{
         "note":"Have all kind of upgraded booths",
         "condition":"boothCompleteLevel(2)",
         "reward":25000
      },{
         "note":"Purchase Broadcast (Extra Upgrade)",
         "condition":"extraType(Broadcast)",
         "reward":20000
      },{
         "note":"Purchase all your Extra Upgrades",
         "condition":"extraComplete",
         "reward":50000
      },{
         "note":"Make 50 visitors happy",
         "condition":"statisfied >= 50",
         "reward":25000
      },{
         "note":"Visited by all special visitors",
         "condition":"spVisitorComplete",
         "reward":50000
      },{
         "note":"Catch 30 bandits in one night",
         "condition":"banditCapturedOneNight >= 30",
         "reward":75000
      },{
         "note":"Earn $1.000.000 cash",
         "condition":"cash >= 1000000",
         "reward":"Final Mission"
      }];
      
      public function MissionList()
      {
         super();
      }
      
      public static function getMission(param1:String, param2:uint) : Object
      {
         var _loc3_:* = null;
         if(param1 in MISSION_DATA)
         {
            if(param2 in MISSION_DATA[param1])
            {
               _loc3_ = MISSION_DATA[param1][param2];
            }
         }
         return _loc3_;
      }
      
      public static function isLastMission(param1:String, param2:uint) : Object
      {
         var _loc3_:* = false;
         if(param1 in MISSION_DATA)
         {
            _loc3_ = param2 == MISSION_DATA[param1].length - 1;
         }
         return _loc3_;
      }
      
      public static function isAllMissionComplete(param1:String, param2:uint) : Object
      {
         var _loc3_:* = false;
         if(param1 in MISSION_DATA)
         {
            _loc3_ = param2 > MISSION_DATA[param1].length - 1;
         }
         return _loc3_;
      }
      
      public static function checkMission(param1:Object, param2:Object) : Boolean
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
         var _loc3_:* = false;
         var _loc4_:* = param2.condition;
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
         while(_loc6_ < _loc5_.length)
         {
            if(["booth","visitor","janitor","electrician","security","entertainer","staff","restroom","elevator","escalator","upperEscalator","atm","terrace","statisfied","extra","parking","subway"].indexOf(_loc5_[_loc6_]) >= 0)
            {
               _loc8_ = new Array();
               switch(_loc5_[_loc6_])
               {
                  case "booth":
                     _loc8_ = param1.boothList.concat();
                     break;
                  case "visitor":
                     _loc8_ = param1.visitorList.concat(param1.visitorVillainList.concat(param1.visitorSpecialList));
                     break;
                  case "janitor":
                     _loc8_ = param1.janitorList.concat();
                     break;
                  case "electrician":
                     _loc8_ = param1.electricianList.concat();
                     break;
                  case "security":
                     _loc8_ = param1.securityList.concat();
                     break;
                  case "entertainer":
                     _loc8_ = param1.entertainerList.concat();
                     break;
                  case "staff":
                     _loc8_ = param1.janitorList.concat(param1.electricianList.concat(param1.securityList.concat(param1.entertainerList)));
                     break;
                  case "restroom":
                     _loc8_ = param1.restroomList.concat();
                     break;
                  case "elevator":
                     _loc8_ = param1.elevatorList.concat();
                     break;
                  case "escalator":
                     _loc8_ = param1.escalatorList.concat();
                     break;
                  case "upperEscalator":
                     _loc8_ = getUpperEscalator(param1);
                     break;
                  case "atm":
                     _loc8_ = param1.atmList.concat();
                     break;
                  case "terrace":
                     _loc8_ = param1.terraceList.concat();
                     break;
                  case "parking":
                     _loc8_ = param1.parkingList.concat();
                     break;
                  case "subway":
                     _loc8_ = param1.subwayList.concat();
                     break;
                  case "statisfied":
                     _loc8_ = getStatisfiedVisitor(param1);
                     break;
                  case "extra":
                     _loc8_ = param1.upgradePurchaseList.concat();
               }
               _loc6_++;
               _loc9_ = _loc5_[_loc6_];
               _loc6_++;
               _loc10_ = Number(_loc5_[_loc6_]);
               _loc6_++;
               _loc3_ = _loc9_ == "==" ? _loc8_.length == _loc10_ : (_loc9_ == "<" ? _loc8_.length < _loc10_ : (_loc9_ == ">" ? _loc8_.length > _loc10_ : (_loc9_ == "<=" ? _loc8_.length <= _loc10_ : (_loc9_ == ">=" ? _loc8_.length >= _loc10_ : false))));
            }
            else if(["banditCaptured","popularity","spVisitor","villainCaptured","cash","profit","comboFound","floorNum","banditCapturedOneNight","transfer","hallLevel"].indexOf(_loc5_[_loc6_]) >= 0)
            {
               _loc11_ = 0;
               switch(_loc5_[_loc6_])
               {
                  case "banditCaptured":
                     _loc11_ = param1.banditCaptured;
                     break;
                  case "banditCapturedOneNight":
                     _loc11_ = param1.banditCaptured;
                     break;
                  case "popularity":
                     _loc11_ = Math.round(param1.popularity);
                     break;
                  case "villainCaptured":
                     _loc11_ = param1.villainCaptured;
                     break;
                  case "cash":
                     _loc11_ = param1.cash;
                     break;
                  case "profit":
                     _loc11_ = param1.profit;
                     break;
                  case "floorNum":
                     _loc11_ = param1.countFloorNumber();
                     break;
                  case "spVisitor":
                     _loc11_ = param1.numberSpecialVisitorVisitToday();
                     break;
                  case "transfer":
                     _loc11_ = param1.getCurrentTransferAmount();
                     break;
                  case "hallLevel":
                     _loc11_ = param1.getCurrentHallLevel();
                     break;
                  case "comboFound":
                     _loc11_ = param1.missionVar;
               }
               _loc6_++;
               _loc9_ = _loc5_[_loc6_];
               _loc6_++;
               _loc10_ = Number(_loc5_[_loc6_]);
               _loc6_++;
               _loc3_ = _loc9_ == "==" ? _loc11_ == _loc10_ : (_loc9_ == "<" ? _loc11_ < _loc10_ : (_loc9_ == ">" ? _loc11_ > _loc10_ : (_loc9_ == "<=" ? _loc11_ <= _loc10_ : (_loc9_ == ">=" ? _loc11_ >= _loc10_ : false))));
            }
            else if(["hall","boothComplete","extraComplete","safeYourMall","spVisitorComplete"].indexOf(_loc5_[_loc6_]) >= 0)
            {
               switch(_loc5_[_loc6_])
               {
                  case "hall":
                     _loc3_ = param1.hall != null;
                     break;
                  case "boothComplete":
                     _loc3_ = param1.haveAllBooth();
                     break;
                  case "extraComplete":
                     _loc3_ = param1.haveAllExtraUpgrade();
                     break;
                  case "safeYourMall":
                     _loc3_ = param1.yourMallIsSafeToday();
                     break;
                  case "spVisitorComplete":
                     _loc3_ = param1.haveAllSpecialVisitor();
               }
               _loc6_++;
            }
            else if(_loc5_[_loc6_].indexOf("(") >= 0)
            {
               _loc12_ = _loc5_[_loc6_].substr(0,_loc5_[_loc6_].indexOf("("));
               _loc13_ = _loc5_[_loc6_].substring(_loc5_[_loc6_].indexOf("(") + 1,_loc5_[_loc6_].indexOf(")"));
               if(["boothFloor","staffLevel","boothLevel","boothType","elevatorLevel","escalatorLevel","parkingLevel"].indexOf(_loc12_) >= 0)
               {
                  _loc8_ = new Array();
                  switch(_loc12_)
                  {
                     case "boothFloor":
                        _loc8_ = getBoothOnFloor(param1,_loc13_);
                        break;
                     case "staffLevel":
                        _loc8_ = getStaffLevel(param1,_loc13_);
                        break;
                     case "boothLevel":
                        _loc8_ = getBoothLevel(param1,_loc13_);
                        break;
                     case "elevatorLevel":
                        _loc8_ = getElevatorLevel(param1,_loc13_);
                        break;
                     case "escalatorLevel":
                        _loc8_ = getEscalatorLevel(param1,_loc13_);
                        break;
                     case "boothType":
                        _loc8_ = param1.getBoothOf(BoothList.compareTypeByName(_loc13_));
                        break;
                     case "parkingLevel":
                        _loc8_ = getParkingLevel(param1,_loc13_);
                  }
                  _loc6_++;
                  _loc9_ = _loc5_[_loc6_];
                  _loc6_++;
                  _loc10_ = Number(_loc5_[_loc6_]);
                  _loc6_++;
                  _loc3_ = _loc9_ == "==" ? _loc8_.length == _loc10_ : (_loc9_ == "<" ? _loc8_.length < _loc10_ : (_loc9_ == ">" ? _loc8_.length > _loc10_ : (_loc9_ == "<=" ? _loc8_.length <= _loc10_ : (_loc9_ == ">=" ? _loc8_.length >= _loc10_ : false))));
               }
               else if(["runEvent","extraExcept"].indexOf(_loc12_) >= 0)
               {
                  _loc14_ = _loc13_.replace(/_/g," ");
                  switch(_loc12_)
                  {
                     case "extraExcept":
                        _loc15_ = param1.upgradePurchaseList.concat();
                        _loc16_ = _loc15_.indexOf(param1.getUpgradeByName(_loc14_));
                        if(_loc16_ in _loc15_)
                        {
                           _loc15_.splice(_loc16_,1);
                        }
                        _loc11_ = _loc15_.length;
                        break;
                     case "runEvent":
                        _loc11_ = param1.getRunEvent(_loc14_);
                  }
                  _loc6_++;
                  _loc9_ = _loc5_[_loc6_];
                  _loc6_++;
                  _loc10_ = Number(_loc5_[_loc6_]);
                  _loc6_++;
                  _loc3_ = _loc9_ == "==" ? _loc11_ == _loc10_ : (_loc9_ == "<" ? _loc11_ < _loc10_ : (_loc9_ == ">" ? _loc11_ > _loc10_ : (_loc9_ == "<=" ? _loc11_ <= _loc10_ : (_loc9_ == ">=" ? _loc11_ >= _loc10_ : false))));
               }
               else if(["extraType","spVisitorType","hallEvent","boothCompleteLevel"].indexOf(_loc12_) >= 0)
               {
                  _loc14_ = _loc13_.replace(/_/g," ");
                  switch(_loc12_)
                  {
                     case "extraType":
                        _loc3_ = param1.checkUpgradeByName(_loc14_);
                        break;
                     case "spVisitorType":
                        _loc3_ = param1.haveSpecialVisitorByName(_loc14_);
                        break;
                     case "hallEvent":
                        _loc3_ = param1.haveCurrentEvent(_loc14_);
                        break;
                     case "boothCompleteLevel":
                        _loc3_ = param1.haveAllBooth(Number(_loc14_));
                  }
                  _loc6_++;
               }
               else if(_loc13_.indexOf(",") >= 0)
               {
                  _loc17_ = new Array();
                  _loc14_ = _loc13_.replace(/_/g," ");
                  while(_loc14_.indexOf(",") >= 0)
                  {
                     _loc17_.push(_loc14_.substr(0,_loc14_.indexOf(",")));
                     _loc14_ = _loc14_.substr(_loc14_.indexOf(",") + 1);
                  }
                  if(_loc14_.length > 0)
                  {
                     _loc17_.push(_loc14_);
                  }
                  switch(_loc12_)
                  {
                     case "boothLevelType":
                        _loc8_ = param1.getBoothTypeByLevel(BoothList.compareTypeByName(_loc17_[0]),Number(_loc17_[1]));
                  }
                  _loc6_++;
                  _loc9_ = _loc5_[_loc6_];
                  _loc6_++;
                  _loc10_ = Number(_loc5_[_loc6_]);
                  _loc6_++;
                  _loc3_ = _loc9_ == "==" ? _loc8_.length == _loc10_ : (_loc9_ == "<" ? _loc8_.length < _loc10_ : (_loc9_ == ">" ? _loc8_.length > _loc10_ : (_loc9_ == "<=" ? _loc8_.length <= _loc10_ : (_loc9_ == ">=" ? _loc8_.length >= _loc10_ : false))));
               }
               else
               {
                  _loc6_++;
               }
            }
            else
            {
               if(_loc5_[_loc6_] == "||")
               {
                  if(_loc3_)
                  {
                     break;
                  }
               }
               else if(_loc5_[_loc6_] == "&&")
               {
                  if(!_loc3_)
                  {
                     break;
                  }
               }
               _loc6_++;
            }
         }
         return _loc3_;
      }
      
      public static function getStatisfiedVisitor(param1:Object) : Array
      {
         var _loc2_:* = new Array();
         var _loc3_:* = param1.visitorList.concat(param1.visitorVillainList.concat(param1.visitorSpecialList));
         var _loc4_:* = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].statification == 3)
            {
               _loc2_.push(_loc3_[_loc4_]);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function getBoothOnFloor(param1:Object, param2:int) : Array
      {
         var _loc5_:* = undefined;
         var _loc3_:* = new Array();
         var _loc4_:* = 0;
         while(_loc4_ < param1.boothList.length)
         {
            _loc5_ = param1.boothList[_loc4_];
            if(param1.floorList.indexOf(_loc5_.onFloor) == param2)
            {
               _loc3_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getStaffLevel(param1:Object, param2:uint) : Array
      {
         var _loc6_:* = undefined;
         var _loc3_:* = new Array();
         var _loc4_:* = param1.janitorList.concat(param1.electricianList.concat(param1.securityList.concat(param1.entertainerList)));
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.employeeLevel >= param2)
            {
               _loc3_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function getBoothLevel(param1:Object, param2:uint) : Array
      {
         var _loc6_:* = undefined;
         var _loc3_:* = new Array();
         var _loc4_:* = param1.boothList;
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.boothLevel >= param2)
            {
               _loc3_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function getEscalatorLevel(param1:Object, param2:uint) : Array
      {
         var _loc6_:* = undefined;
         var _loc3_:* = new Array();
         var _loc4_:* = param1.escalatorList;
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.boothLevel >= param2)
            {
               _loc3_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function getElevatorLevel(param1:Object, param2:uint) : Array
      {
         var _loc6_:* = undefined;
         var _loc3_:* = new Array();
         var _loc4_:* = param1.elevatorList;
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.boothLevel >= param2)
            {
               _loc3_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function getParkingLevel(param1:Object, param2:uint) : Array
      {
         var _loc6_:* = undefined;
         var _loc3_:* = new Array();
         var _loc4_:* = param1.parkingList;
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.boothLevel >= param2)
            {
               _loc3_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function getUpperEscalator(param1:Object) : Array
      {
         var _loc4_:* = undefined;
         var _loc2_:* = [];
         var _loc3_:* = 0;
         while(_loc3_ < param1.escalatorList.length)
         {
            _loc4_ = param1.escalatorList[_loc3_];
            if(_loc4_.y <= 0)
            {
               _loc2_.push(_loc4_);
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

