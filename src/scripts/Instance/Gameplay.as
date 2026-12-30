package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.getDefinitionByName;
   import greensock.*;
   import greensock.easing.*;
   
   public class Gameplay extends MovieClip
   {
      
      internal const GAME_EXECUTE:* = 9;
      
      internal const MAX_VISITOR:* = 150;
      
      internal const ALARM_DELAY:* = 20;
      
      internal var _gameSpeed:int;
      
      internal var _gameHour:int;
      
      internal var _gameMinute:int;
      
      internal var ctr:int;
      
      internal var _mostLeft:Number;
      
      internal var _mostRight:Number;
      
      internal var _mostBottom:Number;
      
      internal var _bottomPosition:Number;
      
      internal var _gameHeight:Number;
      
      internal var leftKeyIsPressed1:Boolean;
      
      internal var leftKeyIsPressed2:Boolean;
      
      internal var rightKeyIsPressed1:Boolean;
      
      internal var rightKeyIsPressed2:Boolean;
      
      internal var upKeyIsPressed1:Boolean;
      
      internal var upKeyIsPressed2:Boolean;
      
      internal var downKeyIsPressed1:Boolean;
      
      internal var downKeyIsPressed2:Boolean;
      
      internal var bgScreen:MovieClip;
      
      internal var containerBackground:MovieClip;
      
      internal var _containerEmpty:MovieClip;
      
      internal var _containerBooth:MovieClip;
      
      internal var _containerPillar:MovieClip;
      
      internal var _containerFloor:MovieClip;
      
      internal var _containerBasement:MovieClip;
      
      internal var _containerCar:MovieClip;
      
      internal var _containerCarSlope:MovieClip;
      
      internal var _containerSlope:MovieClip;
      
      internal var _containerBEscalator:Array = new Array();
      
      internal var _containerBVisitor:Array = new Array();
      
      internal var _containerEscalator:Array = new Array();
      
      internal var _containerTrash:Array = new Array();
      
      internal var _containerVisitor:Array = new Array();
      
      internal var containerBuildLimit:MovieClip;
      
      internal var _containerLegend:MovieClip;
      
      internal var _containerConversation:MovieClip;
      
      internal var _containerBonus:MovieClip;
      
      internal var leftLimitClip:MovieClip;
      
      internal var rightLimitClip:MovieClip;
      
      internal var sky:MovieClip;
      
      internal var _buildSymbol:MovieClip;
      
      internal var _hireSymbol:MovieClip;
      
      internal var currentEntertainerFrame:int;
      
      internal var _emptyList:Array = new Array();
      
      internal var _boothList:Array = new Array();
      
      internal var _elevatorList:Array = new Array();
      
      internal var _restroomList:Array = new Array();
      
      internal var _atmList:Array = new Array();
      
      internal var _parkingList:Array = new Array();
      
      internal var _subwayList:Array = new Array();
      
      internal var _escalatorList:Array = new Array();
      
      internal var _terraceList:Array = new Array();
      
      internal var _facilityList:Array = new Array();
      
      internal var _pillarList:Array = new Array();
      
      internal var _floorList:Array = new Array();
      
      internal var _basementList:Array = new Array();
      
      internal var _trashList:Array = new Array();
      
      internal var _carList:Array = new Array();
      
      internal var _hall:MovieClip;
      
      internal var _basementBG:Array = new Array();
      
      internal var _visitorList:Array = new Array();
      
      internal var _visitorVillainList:Array = new Array();
      
      internal var _visitorSpecialList:Array = new Array();
      
      internal var _specialVisitorCanAppear:Array = new Array();
      
      internal var specialVisitorVisitToday:Array = new Array();
      
      internal var _specialVisitorAlreadyVisit:Array = new Array();
      
      internal var _banditList:Array = new Array();
      
      internal var _janitorList:Array = new Array();
      
      internal var _electricianList:Array = new Array();
      
      internal var _securityList:Array = new Array();
      
      internal var _entertainerList:Array = new Array();
      
      internal var _chanceVisitorAppear:Number;
      
      internal var _popularity:Number;
      
      internal var _boothPopularity:Number;
      
      internal var _visitorPopularity:Number;
      
      internal var _boothCompletionPopularity:Number;
      
      internal var _nextDayPopularity:Number;
      
      internal var _main:MovieClip;
      
      internal var _maxVisitor:int;
      
      internal var _alarmTrigger:Boolean;
      
      internal var _humanFocus:MovieClip;
      
      internal var alarmDelay:int;
      
      internal var triggerBooth:MovieClip;
      
      internal var _canScroll:Boolean;
      
      internal var _cash:Number;
      
      internal var _cashSpent:Number;
      
      internal var _extraUpgradeList:Array = new Array();
      
      internal var _upgradePurchaseList:Array = new Array();
      
      internal var _buildBoothReport:Number;
      
      internal var _buildFacilityReport:Number;
      
      internal var _upgradeReport:Number;
      
      internal var _hireReport:Number;
      
      internal var _extraReport:Number;
      
      internal var _transferInReport:Number;
      
      internal var _transferOutReport:Number;
      
      internal var _miscInReport:Number;
      
      internal var _miscOutReport:Number;
      
      internal var _lastBoothReport:Array = new Array();
      
      internal var _lastBuildBoothReport:Number;
      
      internal var _lastBuildFacilityReport:Number;
      
      internal var _lastUpgradeReport:Number;
      
      internal var _lastHireReport:Number;
      
      internal var _lastStaffReport:Array = new Array();
      
      internal var _lastExtraReport:Number;
      
      internal var _lastTransferInReport:Number;
      
      internal var _lastTransferOutReport:Number;
      
      internal var _lastMiscInReport:Number;
      
      internal var _lastMiscOutReport:Number;
      
      // 9.10: despesas fixas do ultimo dia (runtime only, nao salvas)
      internal var _lastRentExpense:Number = 0;
      internal var _lastElectricityExpense:Number = 0;
      internal var _lastWaterExpense:Number = 0;
      internal var _lastMaintenanceExpense:Number = 0;
      
      internal var _lastHallIsExist:Boolean;
      
      internal var _lastHallVisitorVisit:Number;
      
      internal var _lastHallRevenue:Number;
      
      internal var _lastHallEventCost:Number;
      
      internal var _profit:Number;
      
      internal var banditDelay:int;
      
      internal var lastNotification:String;
      
      internal var _banditCaptured:int;
      
      internal var _villainCaptured:int;
      
      internal var _totalBanditCaptured:int;
      
      internal var _totalVillainCaptured:int;
      
      internal var _crime:Number;
      
      internal var _yourMallIsSafe:Boolean;
      
      internal var _lostVisitor:Number;
      
      internal var movingStaff:MovieClip;
      
      internal var _firstVisit:Boolean;
      
      internal var _missionActive:uint;
      
      internal var _missionVar:Number;
      
      internal var achieveDay:uint;
      
      public var theRoot:Object;
      
      internal var justSelect:Boolean;
      
      public function Gameplay()
      {
         super();
         _gameSpeed = 1;
         _gameHour = DefaultSetting.HOUR_OPEN;
         _gameMinute = 0;
         _gameHeight = 1584;
         _buildSymbol = null;
         _hireSymbol = null;
         _chanceVisitorAppear = 0;
         _popularity = 0;
         _boothPopularity = 0;
         _visitorPopularity = 0;
         _boothCompletionPopularity = 0;
         _maxVisitor = 0;
         _alarmTrigger = false;
         _canScroll = true;
         _cash = 50000;
         _cashSpent = 0;
         _nextDayPopularity = 0;
         _buildBoothReport = 0;
         _buildFacilityReport = 0;
         _upgradeReport = 0;
         _hireReport = 0;
         _extraReport = 0;
         _transferInReport = 0;
         _transferOutReport = 0;
         _miscInReport = 0;
         _miscOutReport = 0;
         _lastBoothReport = [];
         _lastBuildBoothReport = 0;
         _lastBuildFacilityReport = 0;
         _lastUpgradeReport = 0;
         _lastHireReport = 0;
         _lastStaffReport.push({
            "staffType":"Janitor",
            "single":"",
            "multi":"s",
            "staffNumber":0,
            "staffPaid":0
         });
         _lastStaffReport.push({
            "staffType":"Electrician",
            "single":"",
            "multi":"s",
            "staffNumber":0,
            "staffPaid":0
         });
         _lastStaffReport.push({
            "staffType":"Securit",
            "single":"y",
            "multi":"ies",
            "staffNumber":0,
            "staffPaid":0
         });
         _lastStaffReport.push({
            "staffType":"Entertainer",
            "single":"",
            "multi":"s",
            "staffNumber":0,
            "staffPaid":0
         });
         _lastExtraReport = 0;
         _lastTransferInReport = 0;
         _lastTransferOutReport = 0;
         _lastMiscInReport = 0;
         _lastMiscOutReport = 0;
         _lastHallIsExist = false;
         _lastHallVisitorVisit = 0;
         _lastHallRevenue = 0;
         _lastHallEventCost = 0;
         alarmDelay = ALARM_DELAY;
         triggerBooth = null;
         banditDelay = 15;
         lastNotification = "";
         _firstVisit = true;
         _banditCaptured = 0;
         _villainCaptured = 0;
         _totalBanditCaptured = 0;
         _totalVillainCaptured = 0;
         _profit = 0;
         _crime = 0;
         _yourMallIsSafe = false;
         _missionVar = 0;
         _lostVisitor = 0;
         containerBackground = new MovieClip();
         addChild(containerBackground);
         _containerEmpty = new MovieClip();
         addChild(_containerEmpty);
         _containerBooth = new MovieClip();
         addChild(_containerBooth);
         _containerPillar = new MovieClip();
         addChild(_containerPillar);
         _containerFloor = new MovieClip();
         addChild(_containerFloor);
         _containerBasement = new MovieClip();
         addChild(_containerBasement);
         _containerCarSlope = new MovieClip();
         addChild(_containerCarSlope);
         _containerSlope = new MovieClip();
         addChild(_containerSlope);
         _containerCar = new MovieClip();
         addChild(_containerCar);
         _containerEscalator.push(new MovieClip());
         addChild(_containerEscalator[0]);
         _containerTrash.push(new MovieClip());
         addChild(_containerTrash[0]);
         _containerVisitor.push(new MovieClip());
         addChild(_containerVisitor[0]);
         containerBuildLimit = new MovieClip();
         addChild(containerBuildLimit);
         containerBuildLimit.mouseChildren = false;
         containerBuildLimit.mouseEnabled = false;
         _containerLegend = new MovieClip();
         addChild(_containerLegend);
         _containerLegend.mouseChildren = false;
         _containerLegend.mouseEnabled = false;
         _containerConversation = new MovieClip();
         addChild(_containerConversation);
         _containerConversation.mouseChildren = false;
         _containerConversation.mouseEnabled = false;
         _containerBonus = new MovieClip();
         addChild(_containerBonus);
         _missionActive = 0;
         leftKeyIsPressed1 = false;
         leftKeyIsPressed2 = false;
         rightKeyIsPressed1 = false;
         rightKeyIsPressed2 = false;
         upKeyIsPressed1 = false;
         upKeyIsPressed2 = false;
         downKeyIsPressed1 = false;
         downKeyIsPressed2 = false;
         currentEntertainerFrame = 0;
         ctr = 0;
         createStreet();
         destroyStreet();
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
         addEventListener(BoothEvent.BECOMES_ROBBED,checkBoothRobbed);
         addEventListener(VisitorEvent.ARRESTED,banditIsArrested);
         addEventListener(VisitorEvent.BEGIN_TRANSFORM_TO_NORMAL,villainIsArrested);
         addEventListener(VisitorEvent.BEGIN_FIRE,fireStaff);
      }
      
      internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         addEventListener(Event.ENTER_FRAME,UpdateGameTime);
         addEventListener(Event.ENTER_FRAME,ScrollScreen);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,keyboardIsDown);
         stage.addEventListener(KeyboardEvent.KEY_UP,keyboardIsUp);
         stage.addEventListener(MouseEvent.MOUSE_WHEEL,mouseWheelScroll);
         addEventListener(Event.ENTER_FRAME,checkEscalatorCanClick);
         setExtraUpgradeList();
         createStreet();
         createBackground();
         createBasement();
         firstParkingLot();
         _bottomPosition = main.screenArea.height - 90;
         _gameSpeed = 1;
         _firstVisit = false;
         var _loc3_:* = 0;
         while(_loc3_ < _boothList.length)
         {
            _boothList[_loc3_].addEventListener(BoothEvent.DESTROYED,boothOnDestroyed);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _restroomList.length)
         {
            _restroomList[_loc3_].addEventListener(BoothEvent.DESTROYED,restroomOnDestroyed);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _elevatorList.length)
         {
            _elevatorList[_loc3_].addEventListener(BoothEvent.DESTROYED,elevatorOnDestroyed);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _escalatorList.length)
         {
            _escalatorList[_loc3_].addEventListener(BoothEvent.DESTROYED,escalatorOnDestroyed);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _atmList.length)
         {
            _atmList[_loc3_].addEventListener(BoothEvent.DESTROYED,boothOnDestroyed);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _terraceList.length)
         {
            _terraceList[_loc3_].addEventListener(BoothEvent.DESTROYED,boothOnDestroyed);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _parkingList.length)
         {
            _parkingList[_loc3_].addEventListener(BoothEvent.DESTROYED,parkingLotOnDestroyed);
            _loc3_++;
         }
         if(_hall != null)
         {
            _hall.addEventListener(BoothEvent.DESTROYED,hallOnDestroyed);
         }
         while(_containerLegend.numChildren > 0)
         {
            _containerLegend.removeChildAt(0);
         }
         while(_containerConversation.numChildren > 0)
         {
            _containerConversation.removeChildAt(0);
         }
         var _loc4_:* = _janitorList.concat(_electricianList.concat(_securityList.concat(_entertainerList)));
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc4_[_loc3_].canBePromoted())
            {
               _loc4_[_loc3_].showExpSymbol();
            }
            _loc3_++;
         }
         if(!theRoot.achievementIsGain(AchievementList.getAchievementByName("loser of the years")))
         {
            achieveDay = 0;
            addEventListener(ShopGameEvent.CHANGE_DAY,checkSuccessAchievement);
            addEventListener(ShopGameEvent.POPULARITY_UPDATE,checkFailAchievement);
         }
         addEventListener(Event.REMOVED_FROM_STAGE,removedCheck);
      }
      
      internal function checkSuccessAchievement(param1:ShopGameEvent) : void
      {
         if(AchievementList.checkAchievementGain(theRoot,AchievementList.getAchievementByName("loser of the years")))
         {
            var _loc3_:Number = achieveDay + 1;
            achieveDay = _loc3_;
            if(achieveDay >= 3)
            {
               theRoot.unlockAchievement("loser of the years");
               removeEventListener(ShopGameEvent.CHANGE_DAY,checkSuccessAchievement);
               removeEventListener(ShopGameEvent.POPULARITY_UPDATE,checkFailAchievement);
            }
         }
      }
      
      internal function checkFailAchievement(param1:ShopGameEvent) : void
      {
         if(!AchievementList.checkAchievementGain(theRoot,AchievementList.getAchievementByName("loser of the years")))
         {
            achieveDay = 0;
         }
      }
      
      internal function firstCheck() : void
      {
         var _loc1_:* = undefined;
         if(_firstVisit)
         {
            _loc1_ = theRoot.cityUnlocked.length;
            if(_loc1_ == 1)
            {
               upgradePurchaseList.push(getUpgradeByName("Basement Lv 1"));
            }
         }
      }
      
      internal function firstParkingLot() : void
      {
         var _loc1_:* = undefined;
         if(_firstVisit && 0 in _basementList)
         {
            _loc1_ = new FacilityEscalator();
            _loc1_.world = this;
            _loc1_.x = 0;
            _loc1_.y = _basementList[0].y;
            _loc1_.scaleX = 1;
            sortAddEscalator(_loc1_);
            _escalatorList.push(_loc1_);
            _facilityList.push(_loc1_);
            _loc1_.addEventListener(BoothEvent.DESTROYED,escalatorOnDestroyed);
            _loc1_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
            dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
            this.boothPopularity += 10;
         }
      }
      
      internal function setExtraUpgradeList() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _extraUpgradeList = UpgradeList.UPGRADE_AVAILABLE.concat();
         var _loc1_:* = theRoot.cityUnlocked.length;
         var _loc2_:* = 0;
         while(_loc2_ < UpgradeList.UPGRADE_AVAILABLE.length)
         {
            _loc3_ = UpgradeList.UPGRADE_AVAILABLE[_loc2_];
            if(_loc3_.unlock > _loc1_)
            {
               _loc4_ = _extraUpgradeList.indexOf(_loc3_);
               if(_loc4_ >= 0)
               {
                  _extraUpgradeList.splice(_loc4_,1);
               }
            }
            _loc2_++;
         }
      }
      
      internal function removedCheck(param1:Event) : void
      {
         destroyStreet();
         removeEventListener(Event.ENTER_FRAME,UpdateGameTime);
         removeEventListener(Event.ENTER_FRAME,ScrollScreen);
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,keyboardIsDown);
         stage.removeEventListener(KeyboardEvent.KEY_UP,keyboardIsUp);
         stage.removeEventListener(MouseEvent.MOUSE_WHEEL,mouseWheelScroll);
         removeEventListener(Event.ENTER_FRAME,checkEscalatorCanClick);
         removeEventListener(Event.REMOVED_FROM_STAGE,removedCheck);
         removeEventListener(ShopGameEvent.CHANGE_DAY,checkSuccessAchievement);
         removeEventListener(ShopGameEvent.POPULARITY_UPDATE,checkFailAchievement);
         disableMissionListener();
         this.gameSpeed = 0;
         var _loc2_:* = 0;
         while(_loc2_ < _boothList.length)
         {
            _boothList[_loc2_].removeEventListener(BoothEvent.DESTROYED,boothOnDestroyed);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _restroomList.length)
         {
            _restroomList[_loc2_].removeEventListener(BoothEvent.DESTROYED,restroomOnDestroyed);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _elevatorList.length)
         {
            _elevatorList[_loc2_].removeEventListener(BoothEvent.DESTROYED,elevatorOnDestroyed);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _escalatorList.length)
         {
            _escalatorList[_loc2_].removeEventListener(BoothEvent.DESTROYED,escalatorOnDestroyed);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _atmList.length)
         {
            _atmList[_loc2_].removeEventListener(BoothEvent.DESTROYED,boothOnDestroyed);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _terraceList.length)
         {
            _terraceList[_loc2_].removeEventListener(BoothEvent.DESTROYED,boothOnDestroyed);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _parkingList.length)
         {
            _parkingList[_loc2_].removeEventListener(BoothEvent.DESTROYED,parkingLotOnDestroyed);
            _loc2_++;
         }
         if(_hall != null)
         {
            _hall.removeEventListener(BoothEvent.DESTROYED,hallOnDestroyed);
         }
         theRoot = null;
      }
      
      internal function destroyStreet() : void
      {
         while(containerBackground.numChildren > 0)
         {
            containerBackground.removeChildAt(0);
         }
      }
      
      internal function createStreet() : void
      {
         var _loc1_:* = new dll_Street();
         _loc1_.x = 0;
         _loc1_.y = 0;
         var _loc2_:* = _main;
         var _loc3_:* = _loc2_ != null && _loc2_.country == ShopText.MAP_ARABIAN ? dll_Tree2 : dll_Tree1;
         containerBackground.addChild(_loc1_);
         addObject(dll_streetlamp,_loc1_.x,_loc1_.y);
         addObject(_loc3_,_loc1_.x - _loc1_.width / 2,_loc1_.y);
         var _loc4_:* = _loc1_;
         var _loc5_:* = _loc1_;
         _mostLeft = _loc1_.x - _loc1_.width / 2;
         _mostRight = _loc1_.x + _loc1_.width / 2;
         var _loc6_:* = 0;
         while(_loc6_ < 3)
         {
            _loc1_ = new dll_Street();
            _loc1_.x = _loc4_.x + _loc4_.width;
            _loc1_.y = 0;
            containerBackground.addChild(_loc1_);
            _loc4_ = _loc1_;
            _mostRight = _loc1_.x + _loc1_.width / 2;
            addObject(dll_streetlamp,_loc1_.x,_loc1_.y);
            addObject(_loc3_,_loc1_.x - _loc1_.width / 2,_loc1_.y);
            _loc1_ = new dll_Street();
            _loc1_.x = _loc5_.x - _loc5_.width;
            _loc1_.y = 0;
            containerBackground.addChild(_loc1_);
            _loc5_ = _loc1_;
            _mostLeft = _loc1_.x - _loc1_.width / 2;
            addObject(dll_streetlamp,_loc1_.x,_loc1_.y);
            addObject(_loc3_,_loc1_.x - _loc1_.width / 2,_loc1_.y);
            _loc6_++;
         }
         addObject(_loc3_,_mostRight,_loc1_.y);
         _loc1_ = new dll_Sky();
         _loc1_.x = 0;
         _loc1_.y = -_gameHeight;
         _loc1_.width = this.width;
         _loc1_.visible = false;
         addChild(_loc1_);
         sky = _loc1_;
         leftLimitClip = new MovieClip();
         leftLimitClip.x = _mostLeft + 108;
         leftLimitClip.y = 84 * 3;
         leftLimitClip.graphics.clear();
         leftLimitClip.graphics.beginFill(16777215);
         leftLimitClip.graphics.drawRect(-108,-(_gameHeight + 84 * 3),100,_gameHeight + 84 * 3);
         leftLimitClip.graphics.endFill();
         leftLimitClip.visible = false;
         containerBuildLimit.addChild(leftLimitClip);
         rightLimitClip = new MovieClip();
         rightLimitClip.x = _mostRight - 108;
         rightLimitClip.y = 84 * 3;
         rightLimitClip.graphics.clear();
         rightLimitClip.graphics.beginFill(16777215);
         rightLimitClip.graphics.drawRect(108,-(_gameHeight + 84 * 3),100,_gameHeight + 84 * 3);
         rightLimitClip.graphics.endFill();
         rightLimitClip.visible = false;
         containerBuildLimit.addChild(rightLimitClip);
         containerBuildLimit.graphics.clear();
         containerBuildLimit.graphics.lineStyle(1,16711680);
         var _loc7_:* = true;
         var _loc8_:* = 84 * 3;
         while(_loc8_ > -_gameHeight)
         {
            if(_loc7_)
            {
               containerBuildLimit.graphics.moveTo(_mostLeft + 108,_loc8_);
               containerBuildLimit.graphics.lineTo(_mostLeft + 108,_loc8_ - 12);
               containerBuildLimit.graphics.moveTo(_mostRight - 108,_loc8_);
               containerBuildLimit.graphics.lineTo(_mostRight - 108,_loc8_ - 12);
            }
            _loc7_ = !_loc7_;
            _loc8_ -= 12;
         }
         _loc1_ = new dll_ground();
         _loc1_.x = 0;
         _loc1_.y = 12;
         _loc1_.groundBottom.height = 250;
         containerBackground.addChild(_loc1_);
         _loc4_ = _loc1_;
         _loc5_ = _loc1_;
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            _loc1_ = new dll_ground();
            _loc1_.x = _loc4_.x + _loc4_.width;
            _loc1_.y = 12;
            containerBackground.addChild(_loc1_);
            _loc1_.groundBottom.height = 250;
            _loc4_ = _loc1_;
            _loc1_ = new dll_ground();
            _loc1_.x = _loc5_.x - _loc5_.width;
            _loc1_.y = 12;
            containerBackground.addChild(_loc1_);
            _loc1_.groundBottom.height = 250;
            _loc5_ = _loc1_;
            _loc6_++;
         }
         _mostBottom = 24 + 12 + 72;
      }
      
      internal function createBackground() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _main;
         switch(_loc1_.country)
         {
            case ShopText.MAP_INDIA:
               _loc2_ = GameBackground2;
               break;
            case ShopText.MAP_RUSIA:
               _loc2_ = GameBackground3;
               break;
            case ShopText.MAP_ARABIAN:
               _loc2_ = GameBackground1;
               break;
            case ShopText.MAP_ITALY:
               _loc2_ = GameBackground3;
               break;
            case ShopText.MAP_BRITAIN:
               _loc2_ = GameBackground1;
               break;
            default:
               _loc3_ = new GameBackground1();
         }
         _loc3_ = new _loc2_();
         _loc3_.x = 0;
         _loc3_.y = 0;
         var _loc4_:* = -_loc3_.width;
         var _loc5_:* = _loc3_.width;
         _loc1_.backContainer.addChild(_loc3_);
         var _loc6_:* = Math.abs(_mostRight - mostLeft);
         while(_loc1_.backContainer.width < _loc6_ * 0.75)
         {
            _loc3_ = new _loc2_();
            _loc3_.x = _loc4_;
            _loc3_.y = 0;
            _loc4_ -= _loc3_.width;
            _loc1_.backContainer.addChild(_loc3_);
            _loc3_ = new _loc2_();
            _loc3_.x = _loc5_;
            _loc3_.y = 0;
            _loc5_ += _loc3_.width;
            _loc1_.backContainer.addChild(_loc3_);
         }
      }
      
      internal function createBasement() : void
      {
         _basementBG = [];
         if(checkUpgradeByName("Basement Lv 1"))
         {
            addBasementParkingLevel1();
         }
         if(checkUpgradeByName("Basement Lv 2"))
         {
            addBasementParkingLevel2();
         }
         if(checkUpgradeByName("Basement Lv 3"))
         {
            addBasementParkingLevel3();
         }
      }
      
      internal function addBasementParkingLevel1(param1:Boolean = false) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = new BasementParkingLotEmpty();
         _loc2_.x = 0;
         _loc2_.y = 12 + 72;
         _loc2_.mouseEnabled = false;
         _loc2_.mouseChildren = false;
         _basementBG.push(_loc2_);
         containerBackground.addChild(_loc2_);
         if(param1)
         {
            TweenLite.from(_loc2_.maskArea,0.8,{
               "height":0,
               "ease":Linear.easeNone
            });
         }
         if(_basementList.length <= 0)
         {
            _loc2_ = new Floor();
            _loc2_.y = 12 + 72;
            _loc2_.setWidth(816);
            _containerBasement.addChild(_loc2_);
            _basementList.push(_loc2_);
            _loc3_ = getChildIndex(_containerVisitor[0]);
            _containerBVisitor.push(new MovieClip());
            addChildAt(_containerBVisitor[_containerBVisitor.length - 1],_loc3_ + 1);
            _containerBEscalator.push(new MovieClip());
            addChildAt(_containerBEscalator[_containerBEscalator.length - 1],_loc3_ + 1);
            if(param1)
            {
               _loc4_ = new FacilityEscalator();
               _loc4_.world = this;
               _loc4_.x = 0;
               _loc4_.y = _loc2_.y;
               _loc4_.scaleX = 1;
               sortAddEscalator(_loc4_);
               _escalatorList.push(_loc4_);
               _facilityList.push(_loc4_);
               _loc4_.addEventListener(BoothEvent.DESTROYED,escalatorOnDestroyed);
               _loc4_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
               dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
               TweenLite.from(_loc2_,0.8,{
                  "y":12,
                  "ease":Linear.easeNone
               });
            }
         }
      }
      
      internal function addBasementParkingLevel2(param1:Boolean = false) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = new BasementParkingLotEmpty();
         _loc2_.x = 0;
         _loc2_.y = (12 + 72) * 2;
         _loc2_.mouseEnabled = false;
         _loc2_.mouseChildren = false;
         _basementBG.push(_loc2_);
         containerBackground.addChild(_loc2_);
         if(param1)
         {
            TweenLite.from(_loc2_.maskArea,0.8,{
               "height":0,
               "ease":Linear.easeNone
            });
         }
         if(_basementList.length == 1)
         {
            _loc2_ = new Floor();
            _loc2_.y = (12 + 72) * 2;
            _loc2_.setWidth(816);
            _containerBasement.addChild(_loc2_);
            _basementList.push(_loc2_);
            _loc3_ = getChildIndex(_containerBVisitor[0]);
            _containerBVisitor.push(new MovieClip());
            addChildAt(_containerBVisitor[_containerBVisitor.length - 1],_loc3_ + 1);
            _containerBEscalator.push(new MovieClip());
            addChildAt(_containerBEscalator[_containerBEscalator.length - 1],_loc3_ + 1);
            if(param1)
            {
               _loc4_ = new FacilityEscalator();
               _loc4_.world = this;
               _loc4_.x = 0;
               _loc4_.y = _loc2_.y;
               _loc4_.scaleX = 1;
               sortAddEscalator(_loc4_);
               _escalatorList.push(_loc4_);
               _facilityList.push(_loc4_);
               _loc4_.addEventListener(BoothEvent.DESTROYED,escalatorOnDestroyed);
               _loc4_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
               dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
               TweenLite.from(_loc2_,0.8,{
                  "y":12 + 72,
                  "ease":Linear.easeNone
               });
            }
         }
         _mostBottom += 12 + 72;
      }
      
      internal function addBasementParkingLevel3(param1:Boolean = false) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = new BasementParkingLotEmpty();
         _loc2_.x = 0;
         _loc2_.y = (12 + 72) * 3;
         _loc2_.mouseEnabled = false;
         _loc2_.mouseChildren = false;
         _basementBG.push(_loc2_);
         containerBackground.addChild(_loc2_);
         if(param1)
         {
            TweenLite.from(_loc2_.maskArea,0.8,{
               "height":0,
               "ease":Linear.easeNone
            });
         }
         if(_basementList.length == 2)
         {
            _loc2_ = new Floor();
            _loc2_.y = (12 + 72) * 3;
            _loc2_.setWidth(816);
            _containerBasement.addChild(_loc2_);
            _basementList.push(_loc2_);
            _loc3_ = getChildIndex(_containerBVisitor[1]);
            _containerBVisitor.push(new MovieClip());
            addChildAt(_containerBVisitor[_containerBVisitor.length - 1],_loc3_ + 1);
            _containerBEscalator.push(new MovieClip());
            addChildAt(_containerBEscalator[_containerBEscalator.length - 1],_loc3_ + 1);
            if(param1)
            {
               _loc4_ = new FacilityEscalator();
               _loc4_.world = this;
               _loc4_.x = 0;
               _loc4_.y = _loc2_.y;
               _loc4_.scaleX = 1;
               sortAddEscalator(_loc4_);
               _escalatorList.push(_loc4_);
               _facilityList.push(_loc4_);
               _loc4_.addEventListener(BoothEvent.DESTROYED,escalatorOnDestroyed);
               _loc4_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
               dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
               TweenLite.from(_loc2_,0.8,{
                  "y":(12 + 72) * 2,
                  "ease":Linear.easeNone
               });
            }
         }
         _mostBottom += 12 + 72;
      }
      
      internal function banditIsArrested(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = _banditList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _banditList.splice(_loc3_,1);
         }
         _loc2_.parent.removeChild(_loc2_);
         var _loc4_:* = _main;
         this.crime += VisitorList.getCrimeIncrement(_loc4_.country);
         var _loc6_:int = int(_totalBanditCaptured + 1);
         _totalBanditCaptured = _loc6_;
      }
      
      internal function villainIsArrested(param1:VisitorEvent) : void
      {
         var _loc3_:int = int(_totalVillainCaptured + 1);
         _totalVillainCaptured = _loc3_;
      }
      
      public function addExtraUpgrade(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _upgradePurchaseList.push(param1);
         theRoot.playSound(SFXPromote);
         var _loc2_:* = _main;
         if(UpgradeList.UPGRADE_AVAILABLE.indexOf(param1) == 3)
         {
            addBasementParkingLevel1(true);
            _loc2_.GameInterface.activeCCTVOnPoint(this,new Point(0,84 + 20),_loc2_.GameInterface.CCTV_WIDTH * 1.5,_loc2_.GameInterface.CCTV_HEIGHT * 1.5);
         }
         if(UpgradeList.UPGRADE_AVAILABLE.indexOf(param1) == 4)
         {
            addBasementParkingLevel2(true);
            _loc2_.GameInterface.activeCCTVOnPoint(this,new Point(0,84 * 2 + 20),_loc2_.GameInterface.CCTV_WIDTH * 1.5,_loc2_.GameInterface.CCTV_HEIGHT * 1.5);
         }
         if(UpgradeList.UPGRADE_AVAILABLE.indexOf(param1) == 5)
         {
            addBasementParkingLevel3(true);
            _loc2_.GameInterface.activeCCTVOnPoint(this,new Point(0,84 * 3 + 20),_loc2_.GameInterface.CCTV_WIDTH * 1.5,_loc2_.GameInterface.CCTV_HEIGHT * 1.5);
         }
         if(UpgradeList.UPGRADE_AVAILABLE.indexOf(param1) == 21)
         {
            for(_loc3_ in _securityList)
            {
               _loc4_ = _securityList[_loc3_];
               _loc4_.checkCurrentAnimation();
               _loc4_.gotoAndStop(_loc4_.employeeLevel + 3);
               _loc4_.correctCurrentAnimation();
            }
         }
         dispatchEvent(new ShopGameEvent(ShopGameEvent.PURCHASE_EXTRA_UPGRADE,null,null,UpgradeList.UPGRADE_AVAILABLE.indexOf(param1)));
      }
      
      internal function fireStaff(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = _janitorList.indexOf(_loc2_);
         var _loc4_:* = _electricianList.indexOf(_loc2_);
         var _loc5_:* = _securityList.indexOf(_loc2_);
         var _loc6_:* = _entertainerList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _janitorList.splice(_loc3_,1);
         }
         if(_loc4_ >= 0)
         {
            _electricianList.splice(_loc4_,1);
         }
         if(_loc5_ >= 0)
         {
            _securityList.splice(_loc5_,1);
         }
         if(_loc6_ >= 0)
         {
            _entertainerList.splice(_loc6_,1);
         }
         _loc2_.dispatchEvent(new ShopGameEvent(ShopGameEvent.FIRE_STAFF));
      }
      
      internal function addObject(param1:Class, param2:Number, param3:Number) : void
      {
         var _loc4_:* = new param1();
         _loc4_.x = param2;
         _loc4_.y = param3;
         containerBackground.addChildAt(_loc4_,0);
      }
      
      internal function UpdateGameTime(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         ctr += _gameSpeed;
         if(ctr >= DefaultSetting.FRAMES_PER_GAME_MINUTE)
         {
            ctr -= DefaultSetting.FRAMES_PER_GAME_MINUTE;
            var _loc5_:int = int(_gameMinute + 1);
            _gameMinute = _loc5_;
            if(_gameMinute >= 60)
            {
               _loc5_ = int(_gameHour + 1);
               _gameHour = _loc5_;
               if(_gameHour >= 24)
               {
                  _gameHour = 0;
               }
               _gameMinute = 0;
            }
            loadMaxVisitor();
            _chanceVisitorAppear = _popularity * DefaultSetting.VISITOR_WEIGHT_BY_HOUR[_gameHour] * DefaultSetting.VISITOR_CHANCE_FACTOR;
            if(_hall != null && Boolean(_hall.boothOpen))
            {
               _chanceVisitorAppear *= 1.2;
            }
            _chanceVisitorAppear *= _maxVisitor / (_maxVisitor + getNumberVisitor());
            checkSpecialVisitor();
            createRandomVisitor();
            createBandit();
            checkAlarm();
            if(_gameHour == 0 && _gameMinute == 0)
            {
               popularity += _nextDayPopularity;
               _nextDayPopularity = 0;
            }
            if(_gameHour == DefaultSetting.HOUR_CLOSE && _gameMinute == 0)
            {
               _yourMallIsSafe = true;
            }
            dispatchEvent(new ShopGameEvent(ShopGameEvent.UPDATE));
         }
      }
      
      internal function checkAlarm() : void
      {
         if(_alarmTrigger)
         {
            if(alarmDelay-- <= 0 || _banditList.length <= 0)
            {
               _alarmTrigger = false;
               triggerBooth.alarmTrigger = false;
               triggerBooth = null;
               dispatchEvent(new ShopGameEvent(ShopGameEvent.ALARM_STOPPED));
            }
         }
      }
      
      internal function checkEscalatorCanClick(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = null;
         var _loc3_:* = 0;
         while(_loc3_ < _escalatorList.length)
         {
            _loc4_ = _escalatorList[_loc3_];
            _loc4_.parent.mouseEnabled = false;
            _loc4_.parent.mouseChildren = false;
            if(Boolean(_loc4_.colEscalator.hitTestPoint(stage.mouseX,stage.mouseY,true)) || Boolean(_loc4_.isHitVisitor(new Point(stage.mouseX,stage.mouseY))))
            {
               _loc2_ = _loc4_.parent;
            }
            _loc3_++;
         }
         if(_loc2_ != null)
         {
            _loc2_.mouseEnabled = true;
            _loc2_.mouseChildren = true;
         }
      }
      
      internal function checkSpecialVisitor() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = 0;
         while(_loc1_ < VisitorList.SPECIAL_VISITOR_LIST.length)
         {
            _loc2_ = VisitorList.SPECIAL_VISITOR_LIST[_loc1_];
            if(_specialVisitorCanAppear.indexOf(_loc2_) < 0)
            {
               if(checkSpecialVisitorAvailable(_loc2_))
               {
                  _specialVisitorCanAppear.push(_loc2_);
               }
            }
            else if(!checkSpecialVisitorAvailable(_loc2_))
            {
               _loc3_ = _specialVisitorCanAppear.indexOf(_loc2_);
               if(_loc3_ in _specialVisitorCanAppear)
               {
                  _specialVisitorCanAppear.splice(_loc3_,1);
               }
            }
            _loc1_++;
         }
      }
      
      internal function checkSpecialVisitorAvailable(param1:Class) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:* = !haveSpecialVisitorOf(param1) && specialVisitorVisitToday.indexOf(param1) < 0;
         var _loc4_:* = false;
         if(param1 == VisitorAlnord)
         {
            _loc4_ = popularity >= 45 && (_totalBanditCaptured >= 25 && _totalVillainCaptured >= 10 || _totalBanditCaptured + _totalVillainCaptured >= 100) && freeParkingLotIsAvailable() && checkUpgradeByName("Red Carpet") && theRoot.numberCountryData() >= 4 && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorChuckNourish)
         {
            _loc4_ = popularity >= 40 && _totalBanditCaptured + totalVillainCaptured >= 15 && _securityList.length >= 5 && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorDustbinBiebir)
         {
            _loc4_ = popularity >= 30 && haveAnyBuildOf([BoothBabyShop,BoothSalon,BoothCandy]) && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorKateCentertown)
         {
            _loc4_ = popularity >= 30 && freeParkingLotIsAvailable() && getJanitorTotalLevel() >= 10 && _restroomList.length >= 5 && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorKatyBerry)
         {
            _loc4_ = popularity >= 30 && haveAnyBuildOf([BoothSalon,BoothMusic,BoothDrugStore]) && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorKezya)
         {
            _loc4_ = popularity >= 30 && numberKindOfBooth() >= 5 && haveAnyBuildOf([BoothMusic]) && haveAnyBuildOf([BoothLiquor]) && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorLadyGogo)
         {
            _loc4_ = popularity >= 20 && haveAnyBuildOf([BoothArcade]) && haveAnyBuildOf([BoothTattoo,BoothSushi,BoothCandy]) && _boothList.length >= 5 && freeParkingLotIsAvailable() && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorMeleeCyrus)
         {
            _loc4_ = popularity >= 35 && haveAnyBuildOf([BoothJewelry]) && haveAnyBuildOf([BoothBoutique]) && _boothList.length >= 5 && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorMrPeanut)
         {
            _loc4_ = freeParkingLotIsAvailable() && numberKindOfBooth() >= 8 && theRoot.numberCountryData() >= 2 && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         if(param1 == VisitorSteveWork)
         {
            _loc4_ = popularity >= 25 && haveAnyBuildOf([BoothGadget]) && haveAnyBuildOf([BoothCinema]) && (_gameHour >= DefaultSetting.HOUR_OPEN && _gameHour < DefaultSetting.HOUR_CLOSE);
         }
         return _loc3_ && _loc4_;
      }
      
      public function getJanitorTotalLevel() : Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc2_ < _janitorList.length)
         {
            _loc1_ += _janitorList[_loc2_].employeeLevel;
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function numberKindOfBooth() : Number
      {
         var _loc3_:* = undefined;
         var _loc1_:* = new Array();
         var _loc2_:* = 0;
         while(_loc2_ < _boothList.length)
         {
            _loc3_ = Utility.getClass(_boothList[_loc2_]);
            if(_loc1_.indexOf(_loc3_) < 0)
            {
               _loc1_.push(_loc3_);
            }
            _loc2_++;
         }
         return _loc1_.length;
      }
      
      public function freeParkingLotIsAvailable() : Boolean
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = false;
         var _loc2_:* = 0;
         while(_loc2_ < _parkingList.length)
         {
            _loc3_ = _parkingList[_loc2_];
            _loc4_ = false;
            _loc5_ = 0;
            while(_loc5_ < _loc3_.carQueue.length)
            {
               _loc6_ = _loc3_.carQueue[_loc5_];
               if(_loc6_ == null)
               {
                  _loc4_ = true;
                  break;
               }
               _loc5_++;
            }
            if(_loc4_)
            {
               _loc1_ = true;
               break;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function haveAnyBuildOf(param1:Array) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:* = _boothList.concat(_facilityList);
         if(hall != null)
         {
            _loc3_.push(hall);
         }
         var _loc4_:* = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(param1.indexOf(Utility.getClass(_loc3_[_loc4_])) >= 0)
            {
               _loc2_ = true;
               break;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function haveSpecialVisitorOf(param1:Class) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:* = 0;
         while(_loc3_ < _visitorSpecialList.length)
         {
            if(_visitorSpecialList[_loc3_] is param1)
            {
               _loc2_ = true;
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      internal function createRandomVisitor() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = main;
         var _loc2_:* = _loc1_.country;
         if(getNumberVisitor() < _maxVisitor)
         {
            _loc3_ = 0;
            if(_specialVisitorCanAppear.length > 0)
            {
               _loc3_ = Math.max(6 * _specialVisitorCanAppear.length,Math.max(15 - _visitorSpecialList.length * 2,5));
               if(checkUpgradeByName("Red Carpet"))
               {
                  _loc3_ *= 1.5;
               }
            }
            if(Calculate.chance(_loc3_))
            {
               addSpecialVisitor(true);
            }
            else
            {
               _loc4_ = 0;
               while(_loc4_ < 3)
               {
                  if(Calculate.chance(_chanceVisitorAppear - _loc4_ * 20))
                  {
                     _loc5_ = Math.min(Math.max((_cashSpent - 50000) / 5000,0),20);
                     if(theRoot.dayPass > 7)
                     {
                        if(checkUpgradeByName("Prohibition Sign"))
                        {
                           _loc5_ *= 0.75;
                        }
                        if(haveSpecialVisitorOf(VisitorChuckNourish))
                        {
                           _loc5_ *= 0.8;
                        }
                        if(haveSpecialVisitorOf(VisitorAlnord))
                        {
                           _loc5_ *= 0.5;
                        }
                     }
                     else
                     {
                        _loc5_ = 0;
                     }
                     if(Calculate.chance(_loc5_))
                     {
                        addVisitor(VisitorList.getRandomVillainList(),true);
                     }
                     else
                     {
                        addVisitor(VisitorList.getRandomVisitorList(_loc2_),true);
                     }
                  }
                  _loc4_++;
               }
               if(Calculate.chance(_chanceVisitorAppear))
               {
                  createExtraVisitor();
               }
            }
         }
      }
      
      public function getNumberVisitor() : Number
      {
         return _visitorList.length + _visitorVillainList.length + _visitorSpecialList.length;
      }
      
      internal function createExtraVisitor() : void
      {
         var _loc1_:* = main;
         var _loc2_:* = _loc1_.country;
         if(haveSpecialVisitorOf(VisitorDustbinBiebir))
         {
            if(Calculate.chance(15))
            {
               addVisitor(VisitorList.getRandomFemaleVisitorList(_loc2_),true);
            }
         }
         if(haveSpecialVisitorOf(VisitorKatyBerry))
         {
            if(Calculate.chance(15))
            {
               addVisitor(VisitorList.getRandomMaleVisitorList(_loc2_),true);
            }
         }
      }
      
      internal function createBandit() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(_gameHour >= DefaultSetting.HOUR_CLOSE || _gameHour < 5 && (_gameHour < 4 || _gameMinute < 30))
         {
            if(banditDelay-- <= 0 && !_alarmTrigger)
            {
               _loc1_ = 1;
               if(checkUpgradeByName("Awsome CCTV"))
               {
                  _loc1_ = 0.75;
               }
               _loc2_ = 30 + _crime / 100 * 60;
               if(Calculate.chance(_loc2_ * _loc1_))
               {
                  addBandit(getRandomBandit());
               }
               banditDelay = 15 - Math.round(_crime / 100 * 10);
            }
         }
      }
      
      internal function getRandomBandit() : Class
      {
         var _loc1_:* = null;
         var _loc2_:* = _main;
         return VisitorList.getRandomBanditOnCountry(_loc2_.country);
      }
      
      internal function addVisitor(param1:Class, param2:Boolean = false) : void
      {
         var _loc3_:* = new param1();
         var _loc4_:* = Math.floor(Math.random() * 2);
         _loc3_.world = this;
         _loc3_.mayHaveCar = param2;
         if(_loc4_ == 0)
         {
            _loc3_.x = _mostLeft;
            _loc3_.dirrection = HumanObject.RIGHT;
         }
         else
         {
            _loc3_.x = _mostRight;
            _loc3_.dirrection = HumanObject.LEFT;
         }
         _loc3_.walk = true;
         _containerVisitor[0].addChild(_loc3_);
         _loc3_.addEventListener(VisitorEvent.ON_OUT_WORLD,visitorOutWorld);
         if(VisitorList.compareTypeOfVisitor(param1) == VisitorList.NORMAL)
         {
            _visitorList.push(_loc3_);
         }
         else if(VisitorList.compareTypeOfVisitor(param1) == VisitorList.VILLAIN)
         {
            _visitorVillainList.push(_loc3_);
         }
         dispatchEvent(new ShopGameEvent(ShopGameEvent.VISITOR_ARRIVE));
      }
      
      internal function addSpecialVisitor(param1:Boolean = false) : void
      {
         var _loc2_:* = Math.floor(Math.random() * _specialVisitorCanAppear.length);
         specialVisitorVisitToday.push(_specialVisitorCanAppear[_loc2_]);
         if(_specialVisitorAlreadyVisit.indexOf(_specialVisitorCanAppear[_loc2_]) < 0)
         {
            _specialVisitorAlreadyVisit.push(_specialVisitorCanAppear[_loc2_]);
         }
         var _loc3_:* = new _specialVisitorCanAppear[_loc2_]();
         var _loc4_:* = Math.floor(Math.random() * 2);
         _loc3_.world = this;
         _loc3_.mayHaveCar = param1;
         if(_loc4_ == 0)
         {
            _loc3_.x = _mostLeft;
            _loc3_.dirrection = HumanObject.RIGHT;
         }
         else
         {
            _loc3_.x = _mostRight;
            _loc3_.dirrection = HumanObject.LEFT;
         }
         _loc3_.walk = true;
         _containerVisitor[0].addChild(_loc3_);
         _loc3_.addEventListener(VisitorEvent.ON_OUT_WORLD,visitorOutWorld);
         _visitorSpecialList.push(_loc3_);
         showNotification(_loc3_.visitorName + " arrive");
         dispatchEvent(new ShopGameEvent(ShopGameEvent.VISITOR_ARRIVE));
      }
      
      public function createCar(param1:MovieClip, param2:String = "random") : void
      {
         var _loc3_:* = new Cars();
         _loc3_.world = this;
         param1.car = _loc3_;
         _loc3_.x = param1.x;
         _loc3_.carType = param2;
         _loc3_.scaleX = param1.scaleX;
         _loc3_.onFloor = null;
         _containerCar.addChild(_loc3_);
         param1.x = 0;
         param1.y = 0;
         param1.rideCar = true;
         param1.walk = false;
         param1.scaleX = 1;
         _carList.push(_loc3_);
         _loc3_.containerDriver.addChild(param1);
      }
      
      internal function addBandit(param1:Class) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(param1 != null)
         {
            _loc2_ = new param1();
            _loc3_ = Math.floor(Math.random() * 2);
            _loc2_.world = this;
            if(_loc3_ == 0)
            {
               _loc2_.x = _mostLeft;
               _loc2_.dirrection = HumanObject.RIGHT;
            }
            else
            {
               _loc2_.x = _mostRight;
               _loc2_.dirrection = HumanObject.LEFT;
            }
            _loc2_.walk = true;
            _containerVisitor[0].addChild(_loc2_);
            _loc2_.addEventListener(VisitorEvent.ON_OUT_WORLD,visitorOutWorld);
            _banditList.push(_loc2_);
         }
      }
      
      internal function addTrash(param1:Number, param2:Number, param3:Number) : *
      {
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc4_:Boolean = true;
         var _loc5_:* = null;
         var _loc6_:* = 0;
         if(checkUpgradeByName("Air Refresher"))
         {
            param3 *= 0.5;
         }
         if(haveSpecialVisitorOf(VisitorKateCentertown))
         {
            param3 *= 0.8;
         }
         var _loc7_:* = 0;
         while(_loc7_ < _trashList.length)
         {
            _loc8_ = _trashList[_loc7_];
            if(_loc8_.janitorOnDuty == null || _loc8_.janitorOnDuty != null && !_loc8_.janitorOnDuty.cleaning)
            {
               if(_loc8_.y == param2)
               {
                  if(_loc5_ == null)
                  {
                     _loc5_ = _loc8_;
                  }
                  else if(Math.abs(_loc5_.x - param1) > Math.abs(_loc8_.x - param1))
                  {
                     _loc5_ = _loc8_;
                  }
                  else if(Math.abs(_loc5_.x - param1) == Math.abs(_loc8_.x - param1))
                  {
                     if(Calculate.chance(50))
                     {
                        _loc5_ = _loc8_;
                     }
                  }
               }
            }
            _loc7_++;
         }
         if(_loc5_ != null)
         {
            if(Math.abs(_loc5_.x - param1) <= 75)
            {
               _loc4_ = false;
               if(_loc5_.trashLevel < 10)
               {
                  _loc5_.x = param1;
               }
               _loc5_.trashLevel += param3;
            }
         }
         if(_loc4_)
         {
            _loc9_ = new Trash();
            _loc9_.world = this;
            _loc9_.x = param1;
            _loc9_.y = param2;
            _loc9_.trashLevel = param3;
            if(_loc9_.y == 0)
            {
               _loc9_.onFloor = null;
            }
            else
            {
               _loc7_ = 0;
               while(_loc7_ < _floorList.length)
               {
                  if(_floorList[_loc7_].y == _loc9_.y)
                  {
                     _loc9_.onFloor = _floorList[_loc7_];
                     break;
                  }
                  _loc7_++;
               }
            }
            _containerTrash[_floorList.indexOf(_loc9_.onFloor) + 1].addChild(_loc9_);
            _trashList.push(_loc9_);
         }
      }
      
      public function visitorOutWorld(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.target;
         _loc2_.removeEventListener(VisitorEvent.ON_OUT_WORLD,visitorOutWorld);
         if(_loc2_.statification == 0)
         {
            var _loc6_:Number = _lostVisitor + 1;
            _lostVisitor = _loc6_;
         }
         var _loc3_:* = _visitorList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _visitorList.splice(_loc3_,1);
            dispatchEvent(new ShopGameEvent(ShopGameEvent.VISITOR_LEAVE));
         }
         _loc3_ = _visitorVillainList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _visitorVillainList.splice(_loc3_,1);
            dispatchEvent(new ShopGameEvent(ShopGameEvent.VISITOR_LEAVE));
         }
         _loc3_ = _visitorSpecialList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _visitorSpecialList.splice(_loc3_,1);
            dispatchEvent(new ShopGameEvent(ShopGameEvent.VISITOR_LEAVE));
         }
         var _loc4_:* = _banditList.indexOf(_loc2_);
         if(_loc4_ >= 0)
         {
            _banditList.splice(_loc4_,1);
         }
         if(_loc2_ as Bandit)
         {
            if(_loc2_.bounty > 0)
            {
               _yourMallIsSafe = false;
            }
         }
         _loc2_.parent.removeChild(_loc2_);
      }
      
      internal function checkBoothRobbed(param1:BoothEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.target;
         if(!_loc2_.boothIsBroken)
         {
            _loc3_ = _loc2_.boothLevel * 20;
            if(checkUpgradeByName("Sensitive Alarm"))
            {
               _loc3_ += 20;
            }
            if(Calculate.chance(_loc3_))
            {
               triggerBooth = _loc2_;
               triggerBooth.alarmTrigger = true;
               _alarmTrigger = true;
               alarmDelay = ALARM_DELAY;
               triggerBooth.dispatchEvent(new BoothEvent(BoothEvent.ALARM_TRIGGERED));
            }
         }
      }
      
      internal function keyboardIsDown(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.LEFT)
         {
            if(!leftKeyIsPressed1)
            {
               leftKeyIsPressed1 = true;
            }
         }
         if(_loc2_ == 65)
         {
            if(!leftKeyIsPressed2)
            {
               leftKeyIsPressed2 = true;
            }
         }
         if(_loc2_ == Keyboard.RIGHT)
         {
            if(!rightKeyIsPressed1)
            {
               rightKeyIsPressed1 = true;
            }
         }
         if(_loc2_ == 68)
         {
            if(!rightKeyIsPressed2)
            {
               rightKeyIsPressed2 = true;
            }
         }
         if(_loc2_ == Keyboard.UP)
         {
            if(!upKeyIsPressed1)
            {
               upKeyIsPressed1 = true;
            }
         }
         if(_loc2_ == 87)
         {
            if(!upKeyIsPressed2)
            {
               upKeyIsPressed2 = true;
            }
         }
         if(_loc2_ == Keyboard.DOWN)
         {
            if(!downKeyIsPressed1)
            {
               downKeyIsPressed1 = true;
            }
         }
         if(_loc2_ == 83)
         {
            if(!downKeyIsPressed2)
            {
               downKeyIsPressed2 = true;
            }
         }
      }
      
      internal function keyboardIsUp(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.LEFT)
         {
            if(leftKeyIsPressed1)
            {
               leftKeyIsPressed1 = false;
            }
         }
         if(_loc2_ == 65)
         {
            if(leftKeyIsPressed2)
            {
               leftKeyIsPressed2 = false;
            }
         }
         if(_loc2_ == Keyboard.RIGHT)
         {
            if(rightKeyIsPressed1)
            {
               rightKeyIsPressed1 = false;
            }
         }
         if(_loc2_ == 68)
         {
            if(rightKeyIsPressed2)
            {
               rightKeyIsPressed2 = false;
            }
         }
         if(_loc2_ == Keyboard.UP)
         {
            if(upKeyIsPressed1)
            {
               upKeyIsPressed1 = false;
            }
         }
         if(_loc2_ == 87)
         {
            if(upKeyIsPressed2)
            {
               upKeyIsPressed2 = false;
            }
         }
         if(_loc2_ == Keyboard.DOWN)
         {
            if(downKeyIsPressed1)
            {
               downKeyIsPressed1 = false;
            }
         }
         if(_loc2_ == 83)
         {
            if(downKeyIsPressed2)
            {
               downKeyIsPressed2 = false;
            }
         }
      }
      
      internal function ScrollScreen(param1:Event) : void
      {
         var _loc2_:* = undefined;
         if(_humanFocus == null)
         {
            if(_canScroll)
            {
               if(leftKeyIsPressed1)
               {
                  this.x += 15;
               }
               if(leftKeyIsPressed2)
               {
                  this.x += 15;
               }
               if(rightKeyIsPressed1)
               {
                  this.x -= 15;
               }
               if(rightKeyIsPressed2)
               {
                  this.x -= 15;
               }
               if(upKeyIsPressed1)
               {
                  this.y += 15;
               }
               if(upKeyIsPressed2)
               {
                  this.y += 15;
               }
               if(downKeyIsPressed1)
               {
                  this.y -= 15;
               }
               if(downKeyIsPressed2)
               {
                  this.y -= 15;
               }
               if(upKeyIsPressed1 || upKeyIsPressed2 || leftKeyIsPressed1 || leftKeyIsPressed2 || rightKeyIsPressed1 || rightKeyIsPressed2 || downKeyIsPressed1 || downKeyIsPressed2)
               {
                  dispatchEvent(new ShopGameEvent(ShopGameEvent.SCROLL_WITH_KEY));
               }
            }
         }
         else if(_humanFocus.parent != null)
         {
            _loc2_ = this.globalToLocal(_humanFocus.parent.localToGlobal(new Point(_humanFocus.x,_humanFocus.y)));
            this.x = -_loc2_.x + stage.stageWidth / 2;
            this.y = -_loc2_.y + _bottomPosition - 20;
         }
      }
      
      internal function mouseWheelScroll(param1:MouseEvent) : void
      {
         trace(param1.delta);
      }
      
      internal function checkCollitionBuilding(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.parent != null && _loc2_ != null)
         {
            if(_loc2_ is BuildEscalator)
            {
               _loc2_.canBuild = escalatorCollitionCheck(_loc2_);
            }
            else if(_loc2_ is BuildParkingLot || _loc2_ is BuildSubway)
            {
               _loc2_.canBuild = parkingLotCollitionCheck(_loc2_);
            }
            else
            {
               _loc2_.canBuild = collitionCheck(_loc2_);
            }
         }
         else
         {
            _loc2_.removeEventListener(Event.ENTER_FRAME,checkCollitionBuilding);
         }
      }
      
      internal function parkingLotCollitionCheck(param1:DisplayObject) : Boolean
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc2_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         var _loc3_:* = false;
         var _loc4_:* = param1;
         var _loc5_:* = 0;
         while(_loc5_ < _basementList.length)
         {
            if(_loc2_.y == _basementList[_loc5_].y)
            {
               _loc3_ = true;
               break;
            }
            _loc5_++;
         }
         if(_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _basementBG.length)
            {
               _loc6_ = _basementBG[_loc5_];
               _loc7_ = 0;
               while(_loc7_ < _loc6_.unbuildableClip.length)
               {
                  _loc8_ = _loc6_.unbuildableClip[_loc7_];
                  if(_loc4_.buildBody.hitTestObject(_loc8_))
                  {
                     _loc9_ = globalToLocal(_loc8_.parent.localToGlobal(new Point(_loc8_.x,_loc8_.y)));
                     if(_loc2_.y != _loc9_.y)
                     {
                        _loc3_ = false;
                        break;
                     }
                     if(Math.abs(_loc2_.x - _loc9_.x) < _loc8_.width / 2 + _loc4_.width / 2)
                     {
                        _loc3_ = false;
                        break;
                     }
                  }
                  _loc7_++;
               }
               if(!_loc3_)
               {
                  break;
               }
               _loc5_++;
            }
            if(_loc3_)
            {
               _loc5_ = 0;
               while(_loc5_ < _parkingList.length)
               {
                  if(_loc4_.buildBody.hitTestObject(_parkingList[_loc5_].parkingColArea))
                  {
                     if(_loc2_.y != _parkingList[_loc5_].y)
                     {
                        _loc3_ = false;
                        break;
                     }
                     if(Math.abs(_loc2_.x - _parkingList[_loc5_].x) < _parkingList[_loc5_].parkingColArea.width / 2 + _loc4_.width / 2)
                     {
                        _loc3_ = false;
                        break;
                     }
                  }
                  _loc5_++;
               }
               if(_loc3_)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _subwayList.length)
                  {
                     if(_loc4_.buildBody.hitTestObject(_subwayList[_loc5_].subwayColArea))
                     {
                        if(_loc2_.y != _subwayList[_loc5_].y)
                        {
                           _loc3_ = false;
                           break;
                        }
                        if(Math.abs(_loc2_.x - _subwayList[_loc5_].x) < _subwayList[_loc5_].subwayColArea.width / 2 + _loc4_.width / 2)
                        {
                           _loc3_ = false;
                           break;
                        }
                     }
                     _loc5_++;
                  }
               }
            }
         }
         return Boolean(_loc3_) && !(param1.hitTestObject(leftLimitClip) || param1.hitTestObject(rightLimitClip));
      }
      
      internal function collitionCheck(param1:DisplayObject) : *
      {
         var _loc5_:* = undefined;
         var _loc2_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         var _loc3_:* = (_loc2_.y == 0 || param1 is ExpandElevatorSymbol) && !(param1.hitTestObject(leftLimitClip) || param1.hitTestObject(rightLimitClip));
         var _loc4_:* = param1;
         if(!_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _floorList.length)
            {
               if(_loc2_.y == _floorList[_loc5_].y && _loc2_.x - param1.width / 2 >= _floorList[_loc5_].x - _floorList[_loc5_].width / 2 && _loc2_.x + param1.width / 2 <= _floorList[_loc5_].x + _floorList[_loc5_].width / 2)
               {
                  _loc3_ = true;
                  break;
               }
               _loc5_++;
            }
         }
         if(_loc3_)
         {
            _loc3_ = !param1.hitTestObject(sky);
         }
         if(_loc3_)
         {
            if(!(param1 is BuildElevator))
            {
               if(hall != null)
               {
                  _loc3_ = !_loc4_.buildBody.hitTestObject(_hall.hallColArea);
               }
               if(_loc3_)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _boothList.length)
                  {
                     if(_loc4_.buildBody.hitTestObject(_boothList[_loc5_].colArea))
                     {
                        _loc3_ = false;
                        break;
                     }
                     _loc5_++;
                  }
                  if(_loc3_)
                  {
                     _loc5_ = 0;
                     while(_loc5_ < _elevatorList.length)
                     {
                        if(_elevatorList[_loc5_].hitElevatorBody(_loc4_.buildBody))
                        {
                           _loc3_ = false;
                           break;
                        }
                        _loc5_++;
                     }
                     if(_loc3_)
                     {
                        _loc5_ = 0;
                        while(_loc5_ < _restroomList.length)
                        {
                           if(_loc4_.buildBody.hitTestObject(_restroomList[_loc5_]))
                           {
                              _loc3_ = false;
                              break;
                           }
                           _loc5_++;
                        }
                        if(_loc3_)
                        {
                           _loc5_ = 0;
                           while(_loc5_ < _atmList.length)
                           {
                              if(_loc4_.buildBody.hitTestObject(_atmList[_loc5_].colArea))
                              {
                                 _loc3_ = false;
                                 break;
                              }
                              _loc5_++;
                           }
                           if(_loc3_)
                           {
                              _loc5_ = 0;
                              while(_loc5_ < _terraceList.length)
                              {
                                 if(_loc4_.buildBody.hitTestObject(_terraceList[_loc5_].colArea))
                                 {
                                    _loc3_ = false;
                                    break;
                                 }
                                 _loc5_++;
                              }
                           }
                        }
                     }
                  }
               }
            }
            else
            {
               _loc3_ = elevatorCollitionCheck(param1);
            }
         }
         return _loc3_;
      }
      
      internal function escalatorCollitionCheck(param1:DisplayObject) : Boolean
      {
         var _loc10_:* = undefined;
         var _loc2_:* = param1;
         var _loc3_:* = globalToLocal(new Point(param1.x,param1.y));
         var _loc4_:* = globalToLocal(_loc2_.localToGlobal(new Point(_loc2_.lowerPosition.x,_loc2_.lowerPosition.y)));
         var _loc5_:* = globalToLocal(_loc2_.localToGlobal(new Point(_loc2_.upperPosition.x,_loc2_.upperPosition.y)));
         var _loc6_:* = -1;
         var _loc7_:* = _loc3_.y == 0 && !(param1.hitTestObject(leftLimitClip) || param1.hitTestObject(rightLimitClip));
         var _loc8_:* = false;
         if(!_loc7_)
         {
            _loc10_ = 0;
            while(_loc10_ < _floorList.length)
            {
               if(_loc4_.y == _floorList[_loc10_].y && _loc3_.x - _loc2_.width / 2 >= _floorList[_loc10_].x - _floorList[_loc10_].width / 2 && _loc3_.x + _loc2_.width / 2 <= _floorList[_loc10_].x + _floorList[_loc10_].width / 2)
               {
                  _loc7_ = true;
                  _loc6_ = _loc10_;
                  break;
               }
               _loc10_++;
            }
         }
         if(_loc7_)
         {
            if(_loc6_ + 1 in _floorList)
            {
               if(_loc5_.y == _floorList[_loc6_ + 1].y && _loc3_.x - _loc2_.buildBody.width / 2 >= _floorList[_loc6_ + 1].x - _floorList[_loc6_ + 1].width / 2 && _loc3_.x + _loc2_.buildBody.width / 2 <= _floorList[_loc6_ + 1].x + _floorList[_loc6_ + 1].width / 2)
               {
                  _loc8_ = true;
               }
            }
         }
         else
         {
            _loc10_ = 0;
            while(_loc10_ < _basementList.length)
            {
               if(_loc4_.y == _basementList[_loc10_].y && _loc3_.x - _loc2_.width / 2 >= _basementList[_loc10_].x - _basementList[_loc10_].width / 2 + 108 + 12 && _loc3_.x + _loc2_.width / 2 <= _basementList[_loc10_].x + _basementList[_loc10_].width / 2 - 108 - 12)
               {
                  _loc7_ = true;
                  _loc6_ = _loc10_;
                  break;
               }
               _loc10_++;
            }
            if(_loc7_)
            {
               if(_loc6_ == 0)
               {
                  if(_loc5_.y == 0)
                  {
                     _loc8_ = true;
                  }
               }
               else if(_loc5_.y == _basementList[_loc6_ - 1].y && _loc3_.x - _loc2_.buildBody.width / 2 >= _basementList[_loc6_ - 1].x - _basementList[_loc6_ - 1].width / 2 && _loc3_.x + _loc2_.buildBody.width / 2 <= _basementList[_loc6_ - 1].x + _basementList[_loc6_ - 1].width / 2)
               {
                  _loc8_ = true;
               }
            }
         }
         var _loc9_:* = _loc7_ && _loc8_;
         if(_loc9_)
         {
            _loc10_ = 0;
            while(_loc10_ < _elevatorList.length)
            {
               if(_elevatorList[_loc10_].hitElevatorBody(_loc2_.buildBody))
               {
                  _loc9_ = false;
                  break;
               }
               _loc10_++;
            }
            if(_loc9_)
            {
               _loc10_ = 0;
               while(_loc10_ < _escalatorList.length)
               {
                  if(_loc2_.buildBody.hitTestObject(_escalatorList[_loc10_].colBuild))
                  {
                     _loc9_ = false;
                     break;
                  }
                  _loc10_++;
               }
            }
         }
         return _loc9_;
      }
      
      internal function elevatorCollitionCheck(param1:DisplayObject) : Boolean
      {
         var _loc4_:* = undefined;
         var _loc2_:* = true;
         var _loc3_:* = param1;
         if(hall != null)
         {
            _loc2_ = !(Boolean(_loc3_.buildBody1.hitTestObject(hall.hallColArea)) || Boolean(_loc3_.buildBody2.hitTestObject(hall.hallColArea)));
         }
         if(_loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < _boothList.length)
            {
               if(Boolean(_loc3_.buildBody1.hitTestObject(_boothList[_loc4_].colArea)) || Boolean(_loc3_.buildBody2.hitTestObject(_boothList[_loc4_].colArea)))
               {
                  _loc2_ = false;
                  break;
               }
               _loc4_++;
            }
            if(_loc2_)
            {
               _loc4_ = 0;
               while(_loc4_ < _elevatorList.length)
               {
                  if(Boolean(_elevatorList[_loc4_].hitElevatorBody(_loc3_.buildBody1)) || Boolean(_elevatorList[_loc4_].hitElevatorBody(_loc3_.buildBody2)))
                  {
                     _loc2_ = false;
                     break;
                  }
                  _loc4_++;
               }
               if(_loc2_)
               {
                  _loc4_ = 0;
                  while(_loc4_ < _restroomList.length)
                  {
                     if(Boolean(_loc3_.buildBody1.hitTestObject(_restroomList[_loc4_])) || Boolean(_loc3_.buildBody2.hitTestObject(_restroomList[_loc4_])))
                     {
                        _loc2_ = false;
                        break;
                     }
                     _loc4_++;
                  }
                  if(_loc2_)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < _atmList.length)
                     {
                        if(Boolean(_loc3_.buildBody1.hitTestObject(_atmList[_loc4_].colArea)) || Boolean(_loc3_.buildBody2.hitTestObject(_atmList[_loc4_].colArea)))
                        {
                           _loc2_ = false;
                           break;
                        }
                        _loc4_++;
                     }
                     if(_loc2_)
                     {
                        _loc4_ = 0;
                        while(_loc4_ < _terraceList.length)
                        {
                           if(Boolean(_loc3_.buildBody1.hitTestObject(_terraceList[_loc4_].colArea)) || Boolean(_loc3_.buildBody2.hitTestObject(_terraceList[_loc4_].colArea)))
                           {
                              _loc2_ = false;
                              break;
                           }
                           _loc4_++;
                        }
                        if(_loc2_)
                        {
                           _loc4_ = 0;
                           while(_loc4_ < _escalatorList.length)
                           {
                              if(Boolean(_loc3_.buildBody1.hitTestObject(_escalatorList[_loc4_].colElevator)) || Boolean(_loc3_.buildBody2.hitTestObject(_escalatorList[_loc4_].colElevator)))
                              {
                                 _loc2_ = false;
                                 break;
                              }
                              _loc4_++;
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function set gameHour(param1:int) : void
      {
         _gameHour = param1;
      }
      
      public function set gameMinute(param1:int) : void
      {
         _gameMinute = param1;
      }
      
      public function get gameHour() : int
      {
         return _gameHour;
      }
      
      public function get gameMinute() : int
      {
         return _gameMinute;
      }
      
      public function set gameSpeed(param1:int) : void
      {
         _gameSpeed = param1;
      }
      
      public function get gameSpeed() : int
      {
         return _gameSpeed;
      }
      
      public function get mostLeft() : Number
      {
         return _mostLeft;
      }
      
      public function get mostRight() : Number
      {
         return _mostRight;
      }
      
      public function get mostBottom() : Number
      {
         return _mostBottom;
      }
      
      public function get bottomPosition() : Number
      {
         return _bottomPosition;
      }
      
      public function get gameHeight() : Number
      {
         return _gameHeight;
      }
      
      public function set crime(param1:Number) : void
      {
         _crime = Math.min(param1,100);
      }
      
      public function get crime() : Number
      {
         return _crime;
      }
      
      public function set yourMallIsSafe(param1:Boolean) : void
      {
         _yourMallIsSafe = param1;
      }
      
      public function get yourMallIsSafe() : Boolean
      {
         return _yourMallIsSafe;
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
         dispatchEvent(new ShopGameEvent(ShopGameEvent.POSITION_CHANGE));
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = param1;
         dispatchEvent(new ShopGameEvent(ShopGameEvent.POSITION_CHANGE));
      }
      
      public function createBuildSymbol(param1:Class) : void
      {
         _buildSymbol = new param1();
         _buildSymbol.gridX = 12;
         _buildSymbol.gridY = 12;
         _buildSymbol.world = this;
         _buildSymbol.addEventListener(Event.ENTER_FRAME,checkCollitionBuilding);
      }
      
      public function destroyBuildSymbol(param1:Class) : void
      {
         if(_buildSymbol is param1)
         {
            _buildSymbol.parent.removeChild(_buildSymbol);
            _buildSymbol = null;
            dispatchEvent(new ShopGameEvent(ShopGameEvent.CANCEL_BUILD));
         }
      }
      
      public function createHireSymbol(param1:Class) : void
      {
         _hireSymbol = new param1();
         _hireSymbol.grid = 12;
         _hireSymbol.world = this;
         checkEntertainerFrame();
      }
      
      internal function checkEntertainerFrame() : void
      {
         if(_hireSymbol is HireEntertainer)
         {
            if(currentEntertainerFrame == 0)
            {
               currentEntertainerFrame = Math.ceil(Math.random() * _hireSymbol.totalFrames);
            }
            else
            {
               var _loc2_:int = int(currentEntertainerFrame + 1);
               currentEntertainerFrame = _loc2_;
               if(currentEntertainerFrame > _hireSymbol.totalFrames)
               {
                  currentEntertainerFrame = 1;
               }
            }
            _hireSymbol.gotoAndStop(currentEntertainerFrame);
         }
      }
      
      public function destroyHireSymbol(param1:Class) : void
      {
         if(_hireSymbol is param1)
         {
            _hireSymbol.parent.removeChild(_hireSymbol);
            _hireSymbol = null;
            dispatchEvent(new ShopGameEvent(ShopGameEvent.CANCEL_BUILD));
         }
      }
      
      public function showNotification(param1:String) : void
      {
         if(param1 != lastNotification)
         {
            main.addNotification(param1);
            lastNotification = param1;
            TweenLite.to(this,1,{"onComplete":resetNotification});
         }
      }
      
      internal function resetNotification() : void
      {
         lastNotification = "";
      }
      
      public function buildProgress() : Boolean
      {
         var _loc1_:* = false;
         var _loc2_:* = BoothList.comparePriceByType(_buildSymbol.buildRelation);
         var _loc3_:* = _main;
         if(_buildSymbol is BuildElevator)
         {
            if(_buildSymbol != null && _buildSymbol.parent != null)
            {
               _buildSymbol.canBuild = collitionCheck(_buildSymbol);
               if(_buildSymbol.canBuild)
               {
                  if(_cash >= _loc2_)
                  {
                     _loc1_ = true;
                     addElevator(_buildSymbol);
                     addCash(-_loc2_);
                     _buildFacilityReport += _loc2_;
                     if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_EXPAND_ELEVATOR) < 0)
                     {
                        _loc3_.setNewTutor(Tutorial.TUTOR_EXPAND_ELEVATOR);
                     }
                  }
                  else
                  {
                     showNotification(Notice.NOT_ENOUGH_CASH);
                  }
               }
               else
               {
                  _loc1_ = false;
                  showNotification(Notice.CANT_BUILD);
               }
            }
         }
         else if(_buildSymbol is BuildRestroom)
         {
            if(_buildSymbol != null && _buildSymbol.parent != null)
            {
               _buildSymbol.canBuild = collitionCheck(_buildSymbol);
               if(_buildSymbol.canBuild)
               {
                  if(_cash >= _loc2_)
                  {
                     _loc1_ = true;
                     addRestroom(_buildSymbol);
                     addCash(-_loc2_);
                     _buildFacilityReport += _loc2_;
                  }
                  else
                  {
                     showNotification(Notice.NOT_ENOUGH_CASH);
                  }
               }
               else
               {
                  _loc1_ = false;
                  showNotification(Notice.CANT_BUILD);
               }
            }
         }
         else if(_buildSymbol is BuildEscalator)
         {
            if(_buildSymbol != null && _buildSymbol.parent != null)
            {
               _buildSymbol.canBuild = escalatorCollitionCheck(_buildSymbol);
               if(_buildSymbol.canBuild)
               {
                  if(_cash >= _loc2_)
                  {
                     _loc1_ = true;
                     addEscalator(_buildSymbol);
                     addCash(-_loc2_);
                     _buildFacilityReport += _loc2_;
                  }
                  else
                  {
                     showNotification(Notice.NOT_ENOUGH_CASH);
                  }
               }
               else
               {
                  _loc1_ = false;
                  showNotification(Notice.CANT_BUILD);
               }
            }
         }
         else if(_buildSymbol is BuildHall)
         {
            if(_buildSymbol != null && _buildSymbol.parent != null)
            {
               _buildSymbol.canBuild = collitionCheck(_buildSymbol);
               if(_buildSymbol.canBuild)
               {
                  if(_cash >= _loc2_)
                  {
                     _loc1_ = true;
                     addHall(_buildSymbol);
                     addCash(-_loc2_);
                     _buildBoothReport += _loc2_;
                  }
                  else
                  {
                     showNotification(Notice.NOT_ENOUGH_CASH);
                  }
               }
               else
               {
                  _loc1_ = false;
                  showNotification(Notice.CANT_BUILD);
               }
            }
         }
         else if(_buildSymbol is BuildParkingLot)
         {
            if(_buildSymbol != null && _buildSymbol.parent != null)
            {
               _buildSymbol.canBuild = parkingLotCollitionCheck(_buildSymbol);
               if(_buildSymbol.canBuild)
               {
                  if(_loc3_.getRunningMission() != null && _loc3_.getRunningMission().note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase() && parkingList.length <= 0)
                  {
                     _loc2_ = 0;
                  }
                  if(_cash >= _loc2_)
                  {
                     _loc1_ = true;
                     addParkingLot(_buildSymbol);
                     addCash(-_loc2_);
                     _buildFacilityReport += _loc2_;
                  }
                  else
                  {
                     showNotification(Notice.NOT_ENOUGH_CASH);
                  }
                  if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_PARKING_LOT) < 0)
                  {
                     _loc3_.setNewTutor(Tutorial.TUTOR_PARKING_LOT);
                  }
               }
               else
               {
                  _loc1_ = false;
                  showNotification(Notice.CANT_BUILD);
               }
            }
         }
         else if(_buildSymbol is BuildSubway)
         {
            if(_buildSymbol != null && _buildSymbol.parent != null)
            {
               _buildSymbol.canBuild = parkingLotCollitionCheck(_buildSymbol);
               if(_buildSymbol.canBuild)
               {
                  if(_cash >= _loc2_)
                  {
                     if(_subwayList.length < 2)
                     {
                        _loc1_ = true;
                        addSubway(_buildSymbol);
                        addCash(-_loc2_);
                        _buildFacilityReport += _loc2_;
                     }
                     else
                     {
                        showNotification(Notice.REACH_LIMIT);
                     }
                  }
                  else
                  {
                     showNotification(Notice.NOT_ENOUGH_CASH);
                  }
               }
               else
               {
                  _loc1_ = false;
                  showNotification(Notice.CANT_BUILD);
               }
            }
         }
         else if(_buildSymbol != null && _buildSymbol.parent != null)
         {
            _buildSymbol.canBuild = collitionCheck(_buildSymbol);
            if(_buildSymbol.canBuild)
            {
               if(_cash >= _loc2_)
               {
                  _loc1_ = true;
                  addBooth(_buildSymbol);
                  addCash(-_loc2_);
                  if([BuildATM,BuildTerrace].indexOf(Utility.getClass(_buildSymbol)) >= 0)
                  {
                     _buildFacilityReport += _loc2_;
                  }
                  else
                  {
                     _buildBoothReport += _loc2_;
                  }
                  if(_buildSymbol is BuildATM)
                  {
                     if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_ATM) < 0)
                     {
                        _loc3_.setNewTutor(Tutorial.TUTOR_ATM);
                     }
                  }
               }
               else
               {
                  showNotification(Notice.NOT_ENOUGH_CASH);
               }
            }
            else
            {
               _loc1_ = false;
               showNotification(Notice.CANT_BUILD);
            }
         }
         return _loc1_;
      }
      
      internal function hireProgress() : Boolean
      {
         var _loc1_:* = false;
         var _loc2_:* = VisitorList.comparePriceByType(_hireSymbol.buildRelation);
         if(_cash >= _loc2_)
         {
            addStaff(_hireSymbol);
            addCash(-_loc2_);
            checkEntertainerFrame();
            _hireReport += _loc2_;
            _loc1_ = true;
         }
         else
         {
            showNotification(Notice.NOT_ENOUGH_CASH);
         }
         return _loc1_;
      }
      
      internal function addElevator(param1:MovieClip) : void
      {
         var _loc2_:* = new FacilityElevator();
         _loc2_.world = this;
         var _loc3_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         _containerBooth.addChild(_loc2_);
         _elevatorList.push(_loc2_);
         _facilityList.push(_loc2_);
         removeEmptyAndPillar(_loc2_);
         createPillar(_loc2_);
         createFloor(_loc2_);
         _loc2_.addBody();
         _loc2_.addEventListener(BoothEvent.DESTROYED,elevatorOnDestroyed);
         _loc2_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
      }
      
      internal function addRestroom(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = new FacilityRestroom();
         var _loc3_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         _loc2_.world = this;
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         if(_loc2_.y == 0)
         {
            _loc2_.onFloor = null;
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < _floorList.length)
            {
               if(_loc2_.y == floorList[_loc4_].y)
               {
                  _loc2_.onFloor = floorList[_loc4_];
                  break;
               }
               _loc4_++;
            }
         }
         _containerBooth.addChild(_loc2_);
         _restroomList.push(_loc2_);
         _facilityList.push(_loc2_);
         removeEmptyAndPillar(_loc2_);
         _loc2_.addEventListener(BoothEvent.DESTROYED,restroomOnDestroyed);
         createPillar(_loc2_);
         createFloor(_loc2_);
         _loc2_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
      }
      
      internal function addEscalator(param1:MovieClip) : void
      {
         var _loc2_:* = new FacilityEscalator();
         var _loc3_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         _loc2_.world = this;
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         _loc2_.scaleX = param1.scaleX;
         sortAddEscalator(_loc2_);
         _escalatorList.push(_loc2_);
         _facilityList.push(_loc2_);
         _loc2_.addEventListener(BoothEvent.DESTROYED,escalatorOnDestroyed);
         _loc2_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
      }
      
      public function sortAddEscalator(param1:MovieClip) : void
      {
         var _loc5_:* = undefined;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         while(_loc3_ < _floorList.length)
         {
            _loc5_ = _floorList[_loc3_];
            if(param1.y == _loc5_.y)
            {
               _loc2_ = _loc3_ + 1;
               break;
            }
            _loc3_++;
         }
         var _loc4_:* = false;
         if(_loc2_ == 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _basementList.length)
            {
               _loc5_ = _basementList[_loc3_];
               if(param1.y == _loc5_.y)
               {
                  _loc2_ = _loc3_;
                  _loc4_ = true;
                  break;
               }
               _loc3_++;
            }
         }
         if(!_loc4_)
         {
            _containerEscalator[_loc2_].addChild(param1);
         }
         else
         {
            _containerBEscalator[_loc2_].addChild(param1);
         }
      }
      
      internal function addBooth(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = new param1.buildRelation();
         var _loc3_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         _loc2_.world = this;
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         if(_loc2_.y == 0)
         {
            _loc2_.onFloor = null;
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < _floorList.length)
            {
               if(_loc2_.y == floorList[_loc4_].y)
               {
                  _loc2_.onFloor = floorList[_loc4_];
                  break;
               }
               _loc4_++;
            }
         }
         _containerBooth.addChild(_loc2_);
         _loc2_.boothOpen = gameHour >= DefaultSetting.HOUR_OPEN && gameHour < DefaultSetting.HOUR_CLOSE;
         if(_loc2_ is FacilityATM)
         {
            _atmList.push(_loc2_);
            _facilityList.push(_loc2_);
         }
         else if(_loc2_ is FacilityTerrace)
         {
            _terraceList.push(_loc2_);
            _facilityList.push(_loc2_);
         }
         else
         {
            _loc2_.name = compareName(_loc2_);
            _loc2_.boothName = _loc2_.name;
            _boothList.push(_loc2_);
         }
         _loc2_.addEventListener(BoothEvent.DESTROYED,boothOnDestroyed);
         removeEmptyAndPillar(_loc2_);
         createPillar(_loc2_);
         createFloor(_loc2_);
         _loc2_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
      }
      
      internal function addHall(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = new Hall();
         var _loc3_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         _loc2_.world = this;
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         if(_loc2_.y == 0)
         {
            _loc2_.onFloor = null;
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < _floorList.length)
            {
               if(_loc2_.y == floorList[_loc4_].y)
               {
                  _loc2_.onFloor = floorList[_loc4_];
                  break;
               }
               _loc4_++;
            }
         }
         _containerBooth.addChild(_loc2_);
         removeEmptyAndPillar(_loc2_);
         hall = _loc2_;
         _loc2_.addEventListener(BoothEvent.DESTROYED,hallOnDestroyed);
         createPillar(_loc2_);
         createFloor(_loc2_);
         _loc2_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
      }
      
      internal function addParkingLot(param1:MovieClip) : void
      {
         var _loc2_:* = new FacilityParkingLot();
         var _loc3_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         _loc2_.world = this;
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         var _loc4_:* = 0;
         while(_loc4_ < _basementList.length)
         {
            if(_loc2_.y == basementList[_loc4_].y)
            {
               _loc2_.onFloor = basementList[_loc4_];
               break;
            }
            _loc4_++;
         }
         _containerBooth.addChild(_loc2_);
         _parkingList.push(_loc2_);
         _facilityList.push(_loc2_);
         _loc2_.addEventListener(BoothEvent.DESTROYED,parkingLotOnDestroyed);
         _loc2_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
      }
      
      internal function addSubway(param1:MovieClip) : void
      {
         var _loc2_:* = new FacilitySubway();
         var _loc3_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         _loc2_.world = this;
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         var _loc4_:* = 0;
         while(_loc4_ < _basementList.length)
         {
            if(_loc2_.y == basementList[_loc4_].y)
            {
               _loc2_.onFloor = basementList[_loc4_];
               break;
            }
            _loc4_++;
         }
         _containerBooth.addChild(_loc2_);
         _subwayList.push(_loc2_);
         _facilityList.push(_loc2_);
         _loc2_.addEventListener(BoothEvent.DESTROYED,subwayOnDestroyed);
         _loc2_.dispatchEvent(new BoothEvent(BoothEvent.CREATED));
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_CREATED));
      }
      
      internal function compareName(param1:MovieClip) : String
      {
         var _loc5_:* = undefined;
         var _loc2_:* = BoothList.compareNameByType(Utility.getClass(param1));
         var _loc3_:* = 1;
         var _loc4_:* = 0;
         while(_loc4_ < _boothList.length)
         {
            _loc5_ = _boothList[_loc4_];
            if(_loc5_.name == _loc2_ + "" + _loc3_)
            {
               _loc3_++;
            }
            _loc4_++;
         }
         return _loc2_ + "" + _loc3_;
      }
      
      internal function boothOnDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = _boothList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _boothList.splice(_loc3_,1);
         }
         var _loc4_:* = _atmList.indexOf(_loc2_);
         if(_loc4_ >= 0)
         {
            _atmList.splice(_loc4_,1);
         }
         var _loc5_:* = _terraceList.indexOf(_loc2_);
         if(_loc5_ >= 0)
         {
            _terraceList.splice(_loc5_,1);
         }
         var _loc6_:* = _facilityList.indexOf(_loc2_);
         if(_loc6_ >= 0)
         {
            _facilityList.splice(_loc6_,1);
         }
         var _loc7_:* = _loc2_.x - _loc2_.colArea.width / 2;
         var _loc8_:* = _loc2_.x + _loc2_.colArea.width / 2;
         createEmptySpace(_loc7_,_loc8_,_loc2_.y);
         _loc2_.removeEventListener(BoothEvent.DESTROYED,boothOnDestroyed);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_DESTROYED));
      }
      
      internal function restroomOnDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = _restroomList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _restroomList.splice(_loc3_,1);
         }
         var _loc4_:* = _facilityList.indexOf(_loc2_);
         if(_loc4_ >= 0)
         {
            _facilityList.splice(_loc4_,1);
         }
         var _loc5_:* = _loc2_.x - _loc2_.restroomBody.width / 2;
         var _loc6_:* = _loc2_.x + _loc2_.restroomBody.width / 2;
         createEmptySpace(_loc5_,_loc6_,_loc2_.y);
         _loc2_.removeEventListener(BoothEvent.DESTROYED,restroomOnDestroyed);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_DESTROYED));
      }
      
      internal function hallOnDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.target;
         hall = null;
         var _loc3_:* = _loc2_.x - _loc2_.hallColArea.width / 2;
         var _loc4_:* = _loc2_.x + _loc2_.hallColArea.width / 2;
         createEmptySpace(_loc3_,_loc4_,_loc2_.y);
         _loc2_.removeEventListener(BoothEvent.DESTROYED,hallOnDestroyed);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_DESTROYED));
      }
      
      internal function escalatorOnDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = _escalatorList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _escalatorList.splice(_loc3_,1);
         }
         var _loc4_:* = _facilityList.indexOf(_loc2_);
         if(_loc4_ >= 0)
         {
            _facilityList.splice(_loc4_,1);
         }
         _loc2_.removeEventListener(BoothEvent.DESTROYED,escalatorOnDestroyed);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_DESTROYED));
      }
      
      internal function elevatorOnDestroyed(param1:BoothEvent) : void
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc2_:* = param1.target;
         var _loc3_:* = _elevatorList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _elevatorList.splice(_loc3_,1);
         }
         var _loc4_:* = _facilityList.indexOf(_loc2_);
         if(_loc4_ >= 0)
         {
            _facilityList.splice(_loc4_,1);
         }
         var _loc5_:* = 0;
         while(_loc5_ < _loc2_.roomList.length)
         {
            _loc6_ = _loc2_.roomList[_loc5_];
            _loc7_ = globalToLocal(_loc6_.parent.localToGlobal(new Point(_loc6_.x,_loc6_.y)));
            _loc8_ = _loc7_.x - _loc2_.width / 2;
            _loc9_ = _loc7_.x + _loc2_.width / 2;
            createEmptySpace(_loc8_,_loc9_,_loc7_.y);
            _loc5_++;
         }
         _loc2_.removeEventListener(BoothEvent.DESTROYED,elevatorOnDestroyed);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_DESTROYED));
      }
      
      internal function parkingLotOnDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = _parkingList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _parkingList.splice(_loc3_,1);
         }
         var _loc4_:* = _parkingList.indexOf(_loc2_);
         if(_loc4_ >= 0)
         {
            _facilityList.splice(_loc4_,1);
         }
         _loc2_.removeEventListener(BoothEvent.DESTROYED,parkingLotOnDestroyed);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_DESTROYED));
      }
      
      internal function subwayOnDestroyed(param1:Event) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = _subwayList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            _subwayList.splice(_loc3_,1);
         }
         var _loc4_:* = _facilityList.indexOf(_loc2_);
         if(_loc4_ >= 0)
         {
            _facilityList.splice(_loc4_,1);
         }
         _loc2_.removeEventListener(BoothEvent.DESTROYED,subwayOnDestroyed);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BOOTH_DESTROYED));
      }
      
      internal function addStaff(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = new param1.buildRelation();
         var _loc3_:* = globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
         _loc2_.world = this;
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         _loc2_.dirrection = param1.scaleX == 1 ? HumanObject.RIGHT : HumanObject.LEFT;
         if(_loc2_.y == 0)
         {
            _loc2_.onFloor = null;
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < _floorList.length)
            {
               if(_loc2_.y == floorList[_loc4_].y)
               {
                  _loc2_.onFloor = floorList[_loc4_];
                  break;
               }
               _loc4_++;
            }
         }
         if(_loc2_ is CrewJanitor)
         {
            _janitorList.push(_loc2_);
         }
         else if(_loc2_ is CrewElectrician)
         {
            _electricianList.push(_loc2_);
         }
         else if(_loc2_ is CrewSecurity)
         {
            _securityList.push(_loc2_);
         }
         else if(_loc2_ is CrewEntertainer)
         {
            _entertainerList.push(_loc2_);
            _loc2_.model = param1.currentFrame;
         }
         _containerVisitor[_floorList.indexOf(_loc2_.onFloor) + 1].addChild(_loc2_);
         _loc2_.dispatchEvent(new ShopGameEvent(ShopGameEvent.HIRE_STAFF));
      }
      
      public function removeEmptyAndPillar(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = new Array();
         var _loc3_:* = 0;
         while(_loc3_ < _emptyList.length)
         {
            if(_emptyList[_loc3_].y == param1.y)
            {
               if(_emptyList[_loc3_].x >= param1.x - param1.width / 2 && _emptyList[_loc3_].x <= param1.x + param1.width / 2)
               {
                  _loc2_.push(_emptyList[_loc3_]);
               }
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _pillarList.length)
         {
            if(_pillarList[_loc3_].y == param1.y)
            {
               if(_pillarList[_loc3_].x >= param1.x - param1.width / 2 && _pillarList[_loc3_].x <= param1.x + param1.width / 2)
               {
                  _loc2_.push(_pillarList[_loc3_]);
               }
            }
            _loc3_++;
         }
         while(_loc2_.length > 0)
         {
            _loc4_ = _loc2_.pop();
            _loc5_ = _emptyList.indexOf(_loc4_);
            if(_loc5_ >= 0)
            {
               _emptyList.splice(_loc5_,1);
            }
            _loc5_ = _pillarList.indexOf(_loc4_);
            if(_loc5_ >= 0)
            {
               _pillarList.splice(_loc5_,1);
            }
            if(_loc4_.parent != null)
            {
               _loc4_.parent.removeChild(_loc4_);
            }
         }
      }
      
      public function createPillar(param1:MovieClip) : void
      {
         addPillar(param1.x - param1.width / 2 - 6,param1.y);
         addPillar(param1.x + param1.width / 2 + 6,param1.y);
      }
      
      public function addPillar(param1:Number, param2:Number) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc3_:* = false;
         var _loc4_:* = 0;
         while(_loc4_ < _pillarList.length)
         {
            if(param1 == _pillarList[_loc4_].x && param2 == _pillarList[_loc4_].y)
            {
               _loc3_ = true;
               break;
            }
            _loc4_++;
         }
         if(!_loc3_)
         {
            _loc5_ = new Pillar();
            _loc5_.x = param1;
            _loc5_.y = param2;
            _loc6_ = [];
            _loc4_ = 0;
            while(_loc4_ < _emptyList.length)
            {
               if(_loc5_.x == _emptyList.x && _loc5_.y == _emptyList.y)
               {
                  _loc6_.push(_emptyList[_loc4_]);
               }
               _loc4_++;
            }
            while(_loc6_.length > 0)
            {
               _loc7_ = _loc6_.shift();
               _loc8_ = _emptyList.indexOf(_loc7_);
               if(_loc8_ in _emptyList)
               {
                  _emptyList.splice(_loc8_,1);
                  _loc7_.parent.removeChild(_loc7_);
               }
            }
            _containerPillar.addChild(_loc5_);
            _pillarList.push(_loc5_);
         }
      }
      
      public function createFloor(param1:MovieClip) : void
      {
         addFloor(param1.x,param1.y - Math.round(param1.height / 12) * 12 - 12,Math.round((param1.width + 24) / 12) * 12);
      }
      
      public function addFloor(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc4_:* = false;
         var _loc5_:* = null;
         var _loc6_:* = 0;
         while(_loc6_ < _floorList.length)
         {
            if(param2 == _floorList[_loc6_].y)
            {
               _loc5_ = _floorList[_loc6_];
               _loc4_ = true;
               break;
            }
            _loc6_++;
         }
         if(!_loc4_)
         {
            _loc7_ = new Floor();
            _loc7_.x = param1;
            _loc7_.y = param2;
            _loc7_.middleFloor.width = param3 - 16 * 2;
            _loc7_.leftFloor.x = -_loc7_.middleFloor.width / 2 - 16;
            _loc7_.rightFloor.x = _loc7_.middleFloor.width / 2 + 16;
            _containerFloor.addChild(_loc7_);
            _floorList.push(_loc7_);
            sortFloor(_floorList);
            _loc8_ = getChildIndex(_containerEscalator[_containerEscalator.length - 1]);
            _containerVisitor.push(new MovieClip());
            addChildAt(_containerVisitor[_containerVisitor.length - 1],_loc8_);
            _containerTrash.push(new MovieClip());
            addChildAt(_containerTrash[_containerTrash.length - 1],_loc8_);
            _containerEscalator.push(new MovieClip());
            addChildAt(_containerEscalator[_containerEscalator.length - 1],_loc8_);
         }
         else
         {
            _loc9_ = Math.min(_loc5_.x - _loc5_.width / 2,param1 - param3 / 2);
            _loc10_ = Math.max(_loc5_.x + _loc5_.width / 2,param1 + param3 / 2);
            _loc5_.middleFloor.width = Math.abs(_loc10_ - _loc9_) - 16 * 2;
            _loc5_.leftFloor.x = -_loc5_.middleFloor.width / 2 - 16;
            _loc5_.rightFloor.x = _loc5_.middleFloor.width / 2 + 16;
            _loc5_.x = _loc9_ + _loc5_.width / 2;
            createEmptySpace(_loc9_,_loc10_,param2 + 84);
         }
      }
      
      public function countFloor() : void
      {
         var _loc3_:* = undefined;
         while(_containerVisitor.length > 0)
         {
            _loc3_ = _containerVisitor.pop();
            _loc3_.parent.removeChild(_loc3_);
         }
         while(_containerTrash.length > 0)
         {
            _loc3_ = _containerTrash.pop();
            _loc3_.parent.removeChild(_loc3_);
         }
         while(_containerEscalator.length > 0)
         {
            _loc3_ = _containerEscalator.pop();
            _loc3_.parent.removeChild(_loc3_);
         }
         var _loc1_:* = getChildIndex(_containerFloor) + 1;
         var _loc2_:* = 0;
         while(_loc2_ < _floorList.length)
         {
            _containerVisitor.push(new MovieClip());
            addChildAt(_containerVisitor[_loc2_],_loc1_);
            _containerTrash.push(new MovieClip());
            addChildAt(_containerTrash[_loc2_],_loc1_);
            _containerEscalator.push(new MovieClip());
            addChildAt(_containerEscalator[_loc2_],_loc1_);
            _loc2_++;
         }
      }
      
      public function createEmptySpace(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc4_:* = param1 + 6;
         while(_loc4_ < param2)
         {
            addEmptySpace(_loc4_,param3);
            _loc4_ += 12;
         }
      }
      
      internal function sortFloor(param1:Array) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = 0;
         while(_loc2_ < param1.length - 1)
         {
            _loc3_ = _loc2_ + 1;
            while(_loc3_ < param1.length)
            {
               if(param1[_loc2_].y < param1[_loc3_].y)
               {
                  _loc4_ = param1[_loc2_];
                  param1[_loc2_] = param1[_loc3_];
                  param1[_loc3_] = _loc4_;
               }
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      internal function addEmptySpace(param1:Number, param2:Number) : void
      {
         var _loc7_:* = undefined;
         var _loc3_:* = false;
         var _loc4_:* = localToGlobal(new Point(param1,param2 - 1));
         var _loc5_:Array = new Array();
         _loc5_ = _boothList.concat(_atmList);
         _loc5_ = _loc5_.concat(_restroomList);
         _loc5_ = _loc5_.concat(_terraceList);
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_.length)
         {
            if(_loc5_[_loc6_].hitTestPoint(_loc4_.x,_loc4_.y,true))
            {
               _loc3_ = true;
               break;
            }
            _loc6_++;
         }
         if(!_loc3_)
         {
            _loc6_ = 0;
            while(_loc6_ < _elevatorList.length)
            {
               if(_elevatorList[_loc6_].hitTestPoint(_loc4_.x,_loc4_.y,true))
               {
                  _loc3_ = true;
                  break;
               }
               _loc6_++;
            }
         }
         if(!_loc3_)
         {
            _loc6_ = 0;
            while(_loc6_ < _pillarList.length)
            {
               if(_pillarList[_loc6_].hitTestPoint(_loc4_.x,_loc4_.y,true))
               {
                  _loc3_ = true;
                  break;
               }
               _loc6_++;
            }
            if(!_loc3_)
            {
               _loc6_ = 0;
               while(_loc6_ < _emptyList.length)
               {
                  if(_emptyList[_loc6_].hitTestPoint(_loc4_.x,_loc4_.y,true))
                  {
                     _loc3_ = true;
                     break;
                  }
                  _loc6_++;
               }
            }
         }
         if(!_loc3_)
         {
            _loc7_ = new EmptySpace();
            _loc7_.x = param1;
            _loc7_.y = param2;
            _containerEmpty.addChild(_loc7_);
            _emptyList.push(_loc7_);
         }
      }
      
      internal function checkTransformVillain(param1:VisitorEvent) : void
      {
         this.humanFocus = param1.related;
      }
      
      public function addConversation(param1:*, param2:*, param3:String = "Greet", param4:* = null) : void
      {
         var _loc5_:* = new Conversation(param1,param2);
         _loc5_.world = this;
         if(param4 != null)
         {
            _loc5_.inTerrace = param4;
         }
         var _loc6_:* = param1;
         var _loc7_:* = ConversationList.getConversationType(param3);
         var _loc8_:* = _loc7_[Math.floor(Math.random() * _loc7_.length)];
         _loc5_.addText(_loc8_.comment,_loc6_,_loc8_.tipsCode);
         while(_loc8_.nextComment != null)
         {
            if(!_loc8_.sameSpeaker)
            {
               _loc6_ = _loc6_ == param1 ? param2 : param1;
            }
            _loc8_ = ConversationList.getRandomConversation(_loc6_,_loc8_.nextComment);
            _loc5_.addText(_loc8_.comment,_loc6_,_loc8_.tipsCode);
         }
         _loc5_.run();
      }
      
      public function set buildSymbol(param1:MovieClip) : void
      {
         _buildSymbol = param1;
      }
      
      public function get buildSymbol() : MovieClip
      {
         return _buildSymbol;
      }
      
      public function set hireSymbol(param1:MovieClip) : void
      {
         _hireSymbol = param1;
      }
      
      public function get hireSymbol() : MovieClip
      {
         return _hireSymbol;
      }
      
      public function get boothList() : Array
      {
         return _boothList;
      }
      
      public function get elevatorList() : Array
      {
         return _elevatorList;
      }
      
      public function get restroomList() : Array
      {
         return _restroomList;
      }
      
      public function get atmList() : Array
      {
         return _atmList;
      }
      
      public function get parkingList() : Array
      {
         return _parkingList;
      }
      
      public function get subwayList() : Array
      {
         return _subwayList;
      }
      
      public function get terraceList() : Array
      {
         return _terraceList;
      }
      
      public function get visitorList() : Array
      {
         return _visitorList;
      }
      
      public function get visitorSpecialList() : Array
      {
         return _visitorSpecialList;
      }
      
      public function set specialVisitorAlreadyVisit(param1:Array) : void
      {
         _specialVisitorAlreadyVisit = param1;
      }
      
      public function get specialVisitorAlreadyVisit() : Array
      {
         return _specialVisitorAlreadyVisit;
      }
      
      public function get visitorVillainList() : Array
      {
         return _visitorVillainList;
      }
      
      public function get banditList() : Array
      {
         return _banditList;
      }
      
      public function get pillarList() : Array
      {
         return _pillarList;
      }
      
      public function get floorList() : Array
      {
         return _floorList;
      }
      
      public function get basementList() : Array
      {
         return _basementList;
      }
      
      public function get emptyList() : Array
      {
         return _emptyList;
      }
      
      public function get escalatorList() : Array
      {
         return _escalatorList;
      }
      
      public function set main(param1:MovieClip) : void
      {
         _main = param1;
      }
      
      public function get main() : MovieClip
      {
         return _main;
      }
      
      public function get containerCar() : MovieClip
      {
         return _containerCar;
      }
      
      public function get containerSlope() : MovieClip
      {
         return _containerSlope;
      }
      
      public function get containerCarSlope() : MovieClip
      {
         return _containerCarSlope;
      }
      
      public function get containerVisitor() : Array
      {
         return _containerVisitor;
      }
      
      public function get containerBVisitor() : Array
      {
         return _containerBVisitor;
      }
      
      public function get containerEscalator() : Array
      {
         return _containerEscalator;
      }
      
      public function get containerBEscalator() : Array
      {
         return _containerBEscalator;
      }
      
      public function get containerTrash() : Array
      {
         return _containerTrash;
      }
      
      public function get containerBooth() : MovieClip
      {
         return _containerBooth;
      }
      
      public function get containerEmpty() : MovieClip
      {
         return _containerEmpty;
      }
      
      public function get containerPillar() : MovieClip
      {
         return _containerPillar;
      }
      
      public function get containerFloor() : MovieClip
      {
         return _containerFloor;
      }
      
      public function get containerBasement() : MovieClip
      {
         return _containerBasement;
      }
      
      public function get containerLegend() : MovieClip
      {
         return _containerLegend;
      }
      
      public function get containerConversation() : MovieClip
      {
         return _containerConversation;
      }
      
      public function get containerBonus() : MovieClip
      {
         return _containerBonus;
      }
      
      public function set alarmTrigger(param1:Boolean) : void
      {
         _alarmTrigger = param1;
      }
      
      public function get alarmTrigger() : Boolean
      {
         return _alarmTrigger;
      }
      
      public function get janitorList() : Array
      {
         return _janitorList;
      }
      
      public function get electricianList() : Array
      {
         return _electricianList;
      }
      
      public function get securityList() : Array
      {
         return _securityList;
      }
      
      public function get entertainerList() : Array
      {
         return _entertainerList;
      }
      
      public function get facilityList() : Array
      {
         return _facilityList;
      }
      
      public function set trashList(param1:Array) : void
      {
         _trashList = param1;
      }
      
      public function get trashList() : Array
      {
         return _trashList;
      }
      
      public function set carList(param1:Array) : void
      {
         _carList = param1;
      }
      
      public function get carList() : Array
      {
         return _carList;
      }
      
      public function set humanFocus(param1:MovieClip) : void
      {
         if(_humanFocus != null)
         {
            _humanFocus.removeEventListener(VisitorEvent.TRANSFORM_TO_NORMAL,checkTransformVillain);
         }
         _humanFocus = param1;
         if(_humanFocus != null)
         {
            _humanFocus.addEventListener(VisitorEvent.TRANSFORM_TO_NORMAL,checkTransformVillain);
         }
      }
      
      public function get humanFocus() : MovieClip
      {
         return _humanFocus;
      }
      
      public function set canScroll(param1:Boolean) : void
      {
         _canScroll = param1;
      }
      
      public function get canScroll() : Boolean
      {
         return _canScroll;
      }
      
      public function addDialogBox(param1:MovieClip) : void
      {
         if(param1 is LegendDialogTextBox)
         {
            _containerConversation.addChild(param1);
         }
         else
         {
            _containerLegend.addChild(param1);
         }
      }
      
      public function set cash(param1:Number) : void
      {
         _cash = param1;
         dispatchEvent(new ShopGameEvent(ShopGameEvent.CASH_UPDATE));
      }
      
      public function get cash() : Number
      {
         return _cash;
      }
      
      public function set cashSpent(param1:Number) : void
      {
         _cashSpent = param1;
      }
      
      public function get cashSpent() : Number
      {
         return _cashSpent;
      }
      
      public function addCash(param1:Number, param2:Point = null, param3:* = true) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         if(param1 != 0)
         {
            if(param2 != null)
            {
               _loc4_ = new CashSymbol();
               if(param1 > 0)
               {
                  _loc4_.cashText.textColor = 65074;
               }
               else
               {
                  _loc4_.cashText.textColor = 16711680;
               }
               _loc4_.cashText.autoSize = TextFieldAutoSize.CENTER;
               _loc4_.cashText.text = "$" + Utility.numberToMoney(param1);
               _loc4_.x = param2.x;
               _loc4_.y = param2.y;
               _containerLegend.addChild(_loc4_);
               TweenLite.to(_loc4_,1,{
                  "y":param2.y - 50,
                  "onComplete":fadeClip,
                  "onCompleteParams":[_loc4_,0.5,0.5],
                  "ease":Strong.easeOut
               });
               this.cash += param1;
               if(param1 < 0 && Boolean(param3))
               {
                  this.cashSpent += Math.abs(param1);
               }
               if(theRoot != null)
               {
                  _loc5_ = localToGlobal(param2);
                  _loc6_ = _loc5_.x - theRoot.centerPoint.x;
                  _loc7_ = _loc5_.y - theRoot.centerPoint.y;
                  _loc8_ = Math.sqrt(_loc6_ * _loc6_ + _loc7_ * _loc7_);
                  _loc9_ = 1;
                  if(_loc8_ > 300)
                  {
                     _loc9_ = 100 / (_loc8_ - 200);
                     if(_loc9_ < 0.2)
                     {
                        _loc9_ = 0;
                     }
                  }
                  theRoot.playSound(SFXCashUpdate,_loc9_);
               }
            }
            else
            {
               _main.addCash(param1);
            }
         }
      }
      
      public function addBonus(param1:Number, param2:Point) : void
      {
         var _loc7_:* = undefined;
         var _loc3_:* = Math.floor(param1 / 100) * 100;
         var _loc4_:* = param1 % 100;
         var _loc5_:* = Math.round(_loc4_ / 10);
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = new BanditDropCoin();
            _loc7_.world = this;
            _loc7_.x = param2.x;
            _loc7_.y = param2.y;
            _loc7_.bonusValue = 10;
            _containerBonus.addChild(_loc7_);
            _loc6_++;
         }
         if(_loc3_ > 0)
         {
            _loc7_ = new BanditDropBundle();
            _loc7_.world = this;
            _loc7_.x = param2.x;
            _loc7_.y = param2.y;
            _loc7_.bonusValue = _loc3_;
            _containerBonus.addChild(_loc7_);
         }
      }
      
      internal function fadeClip(param1:MovieClip, param2:Number = 1, param3:Number = 0.5) : *
      {
         TweenLite.to(param1,param3,{
            "alpha":0,
            "delay":param2,
            "onComplete":param1.parent.removeChild,
            "onCompleteParams":[param1]
         });
      }
      
      public function set hall(param1:MovieClip) : void
      {
         _hall = param1;
         dispatchEvent(new ShopGameEvent(ShopGameEvent.HALL_ON_UPDATE));
      }
      
      public function get hall() : MovieClip
      {
         return _hall;
      }
      
      public function set popularity(param1:Number) : void
      {
         var _loc2_:* = _popularity;
         _popularity = Math.min(Math.max(param1,0),100);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.POPULARITY_UPDATE));
      }
      
      public function get popularity() : Number
      {
         return _popularity;
      }
      
      public function set nextDayPopularity(param1:Number) : void
      {
         _nextDayPopularity = param1;
      }
      
      public function get nextDayPopularity() : Number
      {
         return _nextDayPopularity;
      }
      
      public function get maxVisitor() : int
      {
         return _maxVisitor;
      }
      
      public function countAverageMood() : Number
      {
         var _loc1_:* = _visitorList.concat(_visitorVillainList);
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ += _loc1_[_loc3_].mood;
            _loc3_++;
         }
         if(_loc1_.length > 0)
         {
            return _loc2_ / _loc1_.length;
         }
         return 100;
      }
      
      public function countSecurityEffectivity() : Number
      {
         var _loc3_:* = undefined;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc2_ < _securityList.length)
         {
            _loc3_ = _securityList[_loc2_];
            _loc1_ += _loc3_.employeeLevel;
            _loc2_++;
         }
         return Math.min(_loc1_ / _maxVisitor,1);
      }
      
      public function countJanitorEffectivity() : Number
      {
         var _loc3_:* = undefined;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc2_ < _janitorList.length)
         {
            _loc3_ = _janitorList[_loc2_];
            _loc1_ += _loc3_.employeeLevel;
            _loc2_++;
         }
         return Math.min(_loc1_ / _maxVisitor,1);
      }
      
      public function countElectricianEffectivity() : Number
      {
         var _loc3_:* = undefined;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc2_ < _electricianList.length)
         {
            _loc3_ = _electricianList[_loc2_];
            _loc1_ += _loc3_.employeeLevel;
            _loc2_++;
         }
         return Math.min(_loc1_ / _maxVisitor,1);
      }
      
      public function countEntertainerEffectivity() : Number
      {
         var _loc3_:* = undefined;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc2_ < _entertainerList.length)
         {
            _loc3_ = _entertainerList[_loc2_];
            _loc1_ += _loc3_.employeeLevel;
            _loc2_++;
         }
         return Math.min(_loc1_ / _maxVisitor,1);
      }
      
      public function set extraUpgradeList(param1:Array) : void
      {
         _extraUpgradeList = param1;
      }
      
      public function get extraUpgradeList() : Array
      {
         return _extraUpgradeList;
      }
      
      public function set upgradePurchaseList(param1:Array) : void
      {
         _upgradePurchaseList = param1;
      }
      
      public function get upgradePurchaseList() : Array
      {
         return _upgradePurchaseList;
      }
      
      public function setMovingMode(param1:MovieClip) : void
      {
         createHireSymbol(UI_MoveStaff);
         _hireSymbol.alpha = 1;
         main.addBuildSymbol(_hireSymbol);
         _hireSymbol.addEventListener(Event.REMOVED_FROM_STAGE,canceledMoving);
         movingStaff = param1;
         justSelect = true;
         stage.addEventListener(MouseEvent.CLICK,moveStaff);
         stage.addEventListener(KeyboardEvent.KEY_UP,cancelMoveStaff);
      }
      
      internal function moveStaff(param1:MouseEvent) : void
      {
         if(!justSelect)
         {
            if(movingStaff != null)
            {
               if(!main.mouseHitInterface())
               {
                  movingStaff.targetPoint = globalToLocal(new Point(_hireSymbol.x,_hireSymbol.y));
               }
               _hireSymbol.parent.removeChild(_hireSymbol);
               _hireSymbol = null;
               stage.removeEventListener(MouseEvent.CLICK,moveStaff);
               stage.removeEventListener(KeyboardEvent.KEY_UP,cancelMoveStaff);
            }
         }
         else
         {
            justSelect = false;
         }
      }
      
      internal function cancelMoveStaff(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.ESCAPE)
         {
            _hireSymbol.parent.removeChild(_hireSymbol);
            _hireSymbol = null;
            stage.removeEventListener(MouseEvent.CLICK,moveStaff);
            stage.removeEventListener(KeyboardEvent.KEY_UP,cancelMoveStaff);
         }
      }
      
      internal function canceledMoving(param1:Event) : void
      {
         movingStaff = null;
      }
      
      public function checkUpgradeIndex(param1:int) : Boolean
      {
         return _upgradePurchaseList.indexOf(UpgradeList.UPGRADE_AVAILABLE[param1]) >= 0;
      }
      
      public function checkUpgradeByName(param1:String) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:* = 0;
         while(_loc3_ < _upgradePurchaseList.length)
         {
            if(_upgradePurchaseList[_loc3_].header == param1)
            {
               _loc2_ = true;
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getUpgradeByName(param1:String) : Object
      {
         var _loc2_:* = null;
         var _loc3_:* = 0;
         while(_loc3_ < _extraUpgradeList.length)
         {
            if(_extraUpgradeList[_loc3_].header == param1)
            {
               _loc2_ = _extraUpgradeList[_loc3_];
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function resetDay() : void
      {
         var _loc3_:* = undefined;
         _profit = 0;
         _lastBoothReport = [];
         var _loc1_:* = 0;
         while(_loc1_ < _boothList.length)
         {
            _loc3_ = _boothList[_loc1_];
            _lastBoothReport.push({
               "boothName":_loc3_.boothName,
               "visit":_loc3_.visitorVisit,
               "revenue":_loc3_.revenue
            });
            _profit += _loc3_.revenue;
            _loc3_.visitorVisit = 0;
            _loc3_.revenue = 0;
            _loc1_++;
         }
         _lastStaffReport = [];
         var _loc2_:* = 0;
         _loc1_ = 0;
         while(_loc1_ < _janitorList.length)
         {
            _loc2_ += _janitorList[_loc1_].paid;
            _janitorList[_loc1_].paid = 0;
            _loc1_++;
         }
         _lastStaffReport.push({
            "staffType":"Janitor",
            "single":"",
            "multi":"s",
            "staffNumber":_janitorList.length,
            "staffPaid":_loc2_
         });
         _profit -= _loc2_;
         _loc2_ = 0;
         _loc1_ = 0;
         while(_loc1_ < _electricianList.length)
         {
            _loc2_ += _electricianList[_loc1_].paid;
            _electricianList[_loc1_].paid = 0;
            _loc1_++;
         }
         _lastStaffReport.push({
            "staffType":"Electrician",
            "single":"",
            "multi":"s",
            "staffNumber":_electricianList.length,
            "staffPaid":_loc2_
         });
         _profit -= _loc2_;
         _loc2_ = 0;
         _loc1_ = 0;
         while(_loc1_ < _securityList.length)
         {
            _loc2_ += _securityList[_loc1_].paid;
            _securityList[_loc1_].paid = 0;
            _loc1_++;
         }
         _lastStaffReport.push({
            "staffType":"Securit",
            "single":"y",
            "multi":"ies",
            "staffNumber":_securityList.length,
            "staffPaid":_loc2_
         });
         _profit -= _loc2_;
         _loc2_ = 0;
         _loc1_ = 0;
         while(_loc1_ < _entertainerList.length)
         {
            _loc2_ += _entertainerList[_loc1_].paid;
            _entertainerList[_loc1_].paid = 0;
            _loc1_++;
         }
         _lastStaffReport.push({
            "staffType":"Entertainer",
            "single":"",
            "multi":"s",
            "staffNumber":_electricianList.length,
            "staffPaid":_loc2_
         });
         _profit -= _loc2_;
         _lastBuildBoothReport = _buildBoothReport;
         _profit -= _lastBuildBoothReport;
         _lastBuildFacilityReport = _buildFacilityReport;
         _profit -= _lastBuildFacilityReport;
         _lastUpgradeReport = _upgradeReport;
         _profit -= _lastUpgradeReport;
         _lastHireReport = _hireReport;
         _profit -= _lastHireReport;
         _lastExtraReport = _extraReport;
         _profit -= _lastExtraReport;
         _lastTransferInReport = _transferInReport;
         _profit += _lastTransferInReport;
         _lastTransferOutReport = _transferOutReport;
         _profit -= _lastTransferOutReport;
         _lastMiscInReport = _miscInReport;
         _profit += _lastMiscInReport;
         _lastMiscOutReport = _miscOutReport;
         _profit -= _lastMiscOutReport;
         _buildBoothReport = 0;
         _buildFacilityReport = 0;
         _upgradeReport = 0;
         _hireReport = 0;
         _extraReport = 0;
         _transferInReport = 0;
         _transferOutReport = 0;
         _miscInReport = 0;
         _miscOutReport = 0;
         if(hall != null)
         {
            _lastHallVisitorVisit = hall.visitorVisit;
            _lastHallRevenue = hall.revenue;
            _profit += _lastHallRevenue;
            _lastHallEventCost = hall.addEventCost;
            _profit -= _lastHallEventCost;
            hall.visitorVisit = 0;
            hall.revenue = 0;
            hall.addEventCost = 0;
            _lastHallIsExist = true;
         }
         else
         {
            _lastHallIsExist = false;
         }
         var _loc4_:Number = getDailyRent();
         var _loc5_:Number = getDailyElectricity();
         var _loc6_:Number = getDailyWater();
         var _loc7_:Number = getDailyMaintenance();
         _lastRentExpense = _loc4_;
         _lastElectricityExpense = _loc5_;
         _lastWaterExpense = _loc6_;
         _lastMaintenanceExpense = _loc7_;
         var _loc8_:Number = _loc4_ + _loc5_ + _loc6_ + _loc7_;
         if(_loc8_ > 0)
         {
            _profit = _profit - _loc8_;
            addCash(-_loc8_);
         }
         specialVisitorVisitToday = [];
         if(theRoot != null)
         {
            ++theRoot.dayPass;
            if(theRoot.transferCountdown > 0)
            {
               --theRoot.transferCountdown;
            }
         }
         _lostVisitor = 0;
         dispatchEvent(new ShopGameEvent(ShopGameEvent.CHANGE_DAY));
      }
      
      public function set lastBoothReport(param1:Array) : void
      {
         _lastBoothReport = param1;
      }
      
      public function get lastBoothReport() : Array
      {
         return _lastBoothReport;
      }
      
      public function set lastStaffReport(param1:Array) : void
      {
         _lastStaffReport = param1;
      }
      
      public function get lastStaffReport() : Array
      {
         return _lastStaffReport;
      }
      
      public function set buildBoothReport(param1:Number) : void
      {
         _buildBoothReport = param1;
      }
      
      public function get buildBoothReport() : Number
      {
         return _buildBoothReport;
      }
      
      public function set lastBuildBoothReport(param1:Number) : void
      {
         _lastBuildBoothReport = param1;
      }
      
      public function get lastBuildBoothReport() : Number
      {
         return _lastBuildBoothReport;
      }
      
      public function set buildFacilityReport(param1:Number) : void
      {
         _buildFacilityReport = param1;
      }
      
      public function get buildFacilityReport() : Number
      {
         return _buildFacilityReport;
      }
      
      public function set lastBuildFacilityReport(param1:Number) : void
      {
         _lastBuildFacilityReport = param1;
      }
      
      public function get lastBuildFacilityReport() : Number
      {
         return _lastBuildFacilityReport;
      }
      
      public function set upgradeReport(param1:Number) : void
      {
         _upgradeReport = param1;
      }
      
      public function get upgradeReport() : Number
      {
         return _upgradeReport;
      }
      
      public function set lastUpgradeReport(param1:Number) : void
      {
         _lastUpgradeReport = param1;
      }
      
      public function get lastUpgradeReport() : Number
      {
         return _lastUpgradeReport;
      }
      
      public function set hireReport(param1:Number) : void
      {
         _hireReport = param1;
      }
      
      public function get hireReport() : Number
      {
         return _hireReport;
      }
      
      public function set lastHireReport(param1:Number) : void
      {
         _lastHireReport = param1;
      }
      
      public function get lastHireReport() : Number
      {
         return _lastHireReport;
      }
      
      public function set miscInReport(param1:Number) : void
      {
         _miscInReport = param1;
      }
      
      public function get miscInReport() : Number
      {
         return _miscInReport;
      }
      
      public function set lastMiscInReport(param1:Number) : void
      {
         _lastMiscInReport = param1;
      }
      
      public function get lastMiscInReport() : Number
      {
         return _lastMiscInReport;
      }
      
      public function set miscOutReport(param1:Number) : void
      {
         _miscOutReport = param1;
      }
      
      public function get miscOutReport() : Number
      {
         return _miscOutReport;
      }
      
      public function set lastMiscOutReport(param1:Number) : void
      {
         _lastMiscOutReport = param1;
      }
      
      public function get lastMiscOutReport() : Number
      {
         return _lastMiscOutReport;
      }
      
      public function set transferInReport(param1:Number) : void
      {
         _transferInReport = param1;
      }
      
      public function get transferInReport() : Number
      {
         return _transferInReport;
      }
      
      public function set lastTransferInReport(param1:Number) : void
      {
         _lastTransferInReport = param1;
      }
      
      public function get lastTransferInReport() : Number
      {
         return _lastTransferInReport;
      }
      
      public function set transferOutReport(param1:Number) : void
      {
         _transferOutReport = param1;
      }
      
      public function get transferOutReport() : Number
      {
         return _transferOutReport;
      }
      
      public function set lastTransferOutReport(param1:Number) : void
      {
         _lastTransferOutReport = param1;
      }
      
      public function get lastTransferOutReport() : Number
      {
         return _lastTransferOutReport;
      }
      
      public function set extraReport(param1:Number) : void
      {
         _extraReport = param1;
      }
      
      public function get extraReport() : Number
      {
         return _extraReport;
      }
      
      public function set lastExtraReport(param1:Number) : void
      {
         _lastExtraReport = param1;
      }
      
      public function get lastExtraReport() : Number
      {
         return _lastExtraReport;
      }
      
      public function set lastHallIsExist(param1:Boolean) : void
      {
         _lastHallIsExist = param1;
      }
      
      public function get lastHallIsExist() : Boolean
      {
         return _lastHallIsExist;
      }
      
      public function set lastHallVisitorVisit(param1:Number) : void
      {
         _lastHallVisitorVisit = param1;
      }
      
      public function get lastHallVisitorVisit() : Number
      {
         return _lastHallVisitorVisit;
      }
      
      public function set lastHallRevenue(param1:Number) : void
      {
         _lastHallRevenue = param1;
      }
      
      public function get lastHallRevenue() : Number
      {
         return _lastHallRevenue;
      }
      
      public function set lastHallEventCost(param1:Number) : void
      {
         _lastHallEventCost = param1;
      }
      
      public function get lastHallEventCost() : Number
      {
         return _lastHallEventCost;
      }
      
      public function set boothPopularity(param1:Number) : void
      {
         _boothPopularity = param1;
         correctPopularity();
      }
      
      public function get boothPopularity() : Number
      {
         return _boothPopularity;
      }
      
      public function set visitorPopularity(param1:Number) : void
      {
         _visitorPopularity = Math.max(-250,Math.min(100,param1));
         correctPopularity();
      }
      
      public function get visitorPopularity() : Number
      {
         return _visitorPopularity;
      }
      
      public function set boothCompletionPopularity(param1:Number) : void
      {
         _boothCompletionPopularity = param1;
         correctPopularity();
      }
      
      public function get boothCompletionPopularity() : Number
      {
         return _boothCompletionPopularity;
      }
      
      public function get basementBG() : Array
      {
         return _basementBG;
      }
      
      public function getConversationNumberOnScreen() : uint
      {
         var _loc5_:* = undefined;
         var _loc1_:* = 0;
         var _loc2_:* = _main;
         var _loc3_:* = _loc2_.screenArea;
         var _loc4_:* = 0;
         while(_loc4_ < _containerConversation.numChildren)
         {
            _loc5_ = _containerConversation.getChildAt(_loc4_);
            if(_loc5_.hitTestObject(_loc3_))
            {
               _loc1_++;
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      internal function correctPopularity() : void
      {
         popularity = Math.min(_boothPopularity,100) * 0.3 + _boothCompletionPopularity * 0.4 + _visitorPopularity * 0.3;
      }
      
      public function set firstVisit(param1:Boolean) : void
      {
         _firstVisit = param1;
      }
      
      public function get firstVisit() : Boolean
      {
         return _firstVisit;
      }
      
      public function setBanditCapturedMission(param1:Boolean = false) : void
      {
         var _loc2_:* = _main;
         _loc2_.setCountMission(_banditCaptured);
         if(param1)
         {
            addEventListener(ShopGameEvent.UPDATE,checkArrestedOneNight);
         }
         addEventListener(VisitorEvent.BEGIN_ARRESTED,checkArrestedMission);
      }
      
      public function setVillainCapturedMission() : void
      {
         var _loc1_:* = _main;
         _loc1_.setCountMission(_villainCaptured);
         addEventListener(VisitorEvent.BEGIN_TRANSFORM_TO_NORMAL,checkArrestedMission);
      }
      
      public function setComboMission() : void
      {
         var _loc1_:* = _main;
         _loc1_.setCountMission(_missionVar);
         _loc1_.addEventListener(ShopGameEvent.COMBO_FOUND,checkComboMission);
      }
      
      internal function checkArrestedMission(param1:VisitorEvent) : void
      {
         var _loc2_:* = _main;
         if(param1.type == VisitorEvent.BEGIN_ARRESTED)
         {
            var _loc4_:int = int(_banditCaptured + 1);
            _banditCaptured = _loc4_;
            _loc2_.setCountMission(_banditCaptured);
         }
         else if(param1.type == VisitorEvent.BEGIN_TRANSFORM_TO_NORMAL)
         {
            _loc4_ = int(_villainCaptured + 1);
            _villainCaptured = _loc4_;
            _loc2_.setCountMission(_villainCaptured);
         }
      }
      
      internal function checkComboMission(param1:ShopGameEvent) : void
      {
         var _loc2_:* = _main;
         var _loc4_:Number = _missionVar + 1;
         _missionVar = _loc4_;
         _loc2_.setCountMission(_missionVar);
      }
      
      public function setStatificationMission() : void
      {
         var _loc1_:* = _main;
         _loc1_.setCountMission(MissionList.getStatisfiedVisitor(this).length);
         addEventListener(ShopGameEvent.UPDATE,checkStatificationMission);
      }
      
      public function setRunningEventMission() : void
      {
         var _loc1_:* = _main;
         _loc1_.setCountMission(getRunEvent());
         addEventListener(ShopGameEvent.UPDATE,checkRunningEventMission);
      }
      
      public function setSafeMallMission() : void
      {
         var _loc1_:* = _main;
         _loc1_.setExtraTextMission(" (" + (_yourMallIsSafe ? "Safe" : "Unsafe") + ")");
         addEventListener(ShopGameEvent.UPDATE,checkSafeMallMission);
      }
      
      internal function checkStatificationMission(param1:ShopGameEvent) : void
      {
         var _loc2_:* = _main;
         _loc2_.setCountMission(MissionList.getStatisfiedVisitor(this).length);
      }
      
      internal function checkRunningEventMission(param1:ShopGameEvent) : void
      {
         var _loc2_:* = _main;
         _loc2_.setCountMission(getRunEvent());
      }
      
      internal function checkSafeMallMission(param1:ShopGameEvent) : void
      {
         var _loc2_:* = _main;
         _loc2_.setExtraTextMission(" (" + (_yourMallIsSafe ? "Safe" : "Unsafe") + ")");
      }
      
      internal function checkArrestedOneNight(param1:ShopGameEvent) : void
      {
         var _loc2_:* = undefined;
         if(gameHour == DefaultSetting.HOUR_OPEN && gameMinute == 0)
         {
            _banditCaptured = 0;
            _loc2_ = _main;
            _loc2_.setCountMission(_banditCaptured);
         }
      }
      
      public function disableMissionListener() : void
      {
         removeEventListener(VisitorEvent.BEGIN_ARRESTED,checkArrestedMission);
         removeEventListener(VisitorEvent.BEGIN_TRANSFORM_TO_NORMAL,checkArrestedMission);
         removeEventListener(ShopGameEvent.UPDATE,checkRunningEventMission);
         removeEventListener(ShopGameEvent.UPDATE,checkStatificationMission);
         removeEventListener(ShopGameEvent.UPDATE,checkArrestedOneNight);
         removeEventListener(ShopGameEvent.UPDATE,checkSafeMallMission);
         removeEventListener(ShopGameEvent.COMBO_FOUND,checkComboMission);
      }
      
      public function set banditCaptured(param1:int) : void
      {
         _banditCaptured = param1;
      }
      
      public function get banditCaptured() : int
      {
         return _banditCaptured;
      }
      
      public function set villainCaptured(param1:int) : void
      {
         _villainCaptured = param1;
      }
      
      public function get villainCaptured() : int
      {
         return _villainCaptured;
      }
      
      public function set missionActive(param1:uint) : void
      {
         _missionActive = param1;
      }
      
      public function get missionActive() : uint
      {
         return _missionActive;
      }
      
      public function set totalBanditCaptured(param1:int) : void
      {
         _totalBanditCaptured = Math.min(param1,999);
      }
      
      public function get totalBanditCaptured() : int
      {
         return _totalBanditCaptured;
      }
      
      public function set totalVillainCaptured(param1:int) : void
      {
         _totalVillainCaptured = Math.min(param1,999);
      }
      
      public function get totalVillainCaptured() : int
      {
         return _totalVillainCaptured;
      }
      
      public function set profit(param1:Number) : void
      {
         _profit = param1;
      }
      
      public function get profit() : Number
      {
         return _profit;
      }
      
      public function countBoothOf(param1:Class) : Number
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _loc2_ = 0;
         _loc3_ = _boothList.concat(_facilityList);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] is param1)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function countStaffOf(param1:Class) : Number
      {
         var _loc2_:* = undefined;
         _loc2_ = 0;
         if(param1 == CrewJanitor)
         {
            _loc2_ = _janitorList.length;
         }
         else if(param1 == CrewElectrician)
         {
            _loc2_ = _electricianList.length;
         }
         else if(param1 == CrewSecurity)
         {
            _loc2_ = _securityList.length;
         }
         else if(param1 == CrewEntertainer)
         {
            _loc2_ = _entertainerList.length;
         }
         return _loc2_;
      }
      
      public function getBoothOf(param1:Class) : Array
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _loc2_ = new Array();
         if(param1 != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _boothList.length)
            {
               if(_boothList[_loc3_] is param1)
               {
                  _loc2_.push(_boothList[_loc3_]);
               }
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function getRandomBoothOf(param1:Class) : Object
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _loc2_ = null;
         _loc3_ = getBoothOf(param1);
         if(_loc3_.length > 0)
         {
            _loc2_ = _loc3_[Math.floor(Math.random() * _loc3_.length)];
         }
         else
         {
            _loc2_ = _boothList[Math.floor(Math.random() * _boothList.length)];
         }
         return _loc2_;
      }
      
      public function countFloorNumber() : Number
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _loc1_ = 0;
         _loc2_ = false;
         _loc3_ = _floorList.length - 1;
         while(_loc3_ > 0)
         {
            _loc4_ = _floorList[_loc3_];
            if(haveBoothOn(_loc4_))
            {
               _loc2_ = true;
               _loc1_ = _loc3_ + 2;
               break;
            }
            _loc3_--;
         }
         if(!_loc2_)
         {
            if(haveBoothOn(null))
            {
               _loc1_ = 1;
            }
         }
         return _loc1_;
      }
      
      internal function haveBoothOn(param1:Object) : Boolean
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _loc2_ = false;
         if(_hall != null)
         {
            if(_hall.onFloor == param1)
            {
               _loc2_ = true;
            }
         }
         if(!_loc2_)
         {
            _loc3_ = _boothList.concat(_restroomList.concat(_atmList.concat(_terraceList)));
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               if(_loc3_[_loc4_].onFloor == param1)
               {
                  _loc2_ = true;
                  break;
               }
               _loc4_++;
            }
         }
         return _loc2_;
      }
      
      public function haveSpecialVisitorByName(param1:String) : Boolean
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _loc2_ = false;
         _loc3_ = 0;
         while(_loc3_ < _visitorSpecialList.length)
         {
            _loc4_ = _visitorSpecialList[_loc3_];
            if(_loc4_.visitorName == param1)
            {
               _loc2_ = true;
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getBoothTypeByLevel(param1:Class, param2:int) : Array
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         _loc3_ = new Array();
         _loc4_ = getBoothOf(param1);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc4_[_loc5_].boothLevel >= param2)
            {
               _loc3_.push(_loc4_[_loc5_]);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function haveCurrentEvent(param1:String) : Boolean
      {
         var _loc2_:* = undefined;
         _loc2_ = false;
         if(_hall != null)
         {
            _loc2_ = _hall.boothOpen && _hall.currentEvent == param1;
         }
         return _loc2_;
      }
      
      public function numberSpecialVisitorVisitToday() : Number
      {
         return specialVisitorVisitToday.length;
      }
      
      public function getCurrentTransferAmount() : Number
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 0;
         if(theRoot.transferData != null)
         {
            _loc2_ = _main;
            if(theRoot.transferData.fromCountry == _loc2_.country)
            {
               _loc1_ = theRoot.transferData.amount;
            }
         }
         return _loc1_;
      }
      
      public function getCurrentHallLevel() : int
      {
         var _loc1_:* = undefined;
         _loc1_ = 0;
         if(_hall != null)
         {
            _loc1_ = _hall.boothLevel;
         }
         return _loc1_;
      }
      
      public function getRunEvent(param1:String = "") : int
      {
         var _loc2_:* = undefined;
         _loc2_ = 0;
         if(_hall != null)
         {
            if(param1 == "" || param1 == _hall.currentEvent)
            {
               _loc2_ = _hall.dayPassEvent;
            }
         }
         return _loc2_;
      }
      
      public function haveAllBooth(param1:uint = 1) : Boolean
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         _loc2_ = false;
         _loc3_ = BoothList.BOOTH_AVAILABLE.concat();
         _loc4_ = 0;
         while(_loc4_ < _boothList.length)
         {
            _loc5_ = _boothList[_loc4_];
            if(_loc5_.boothLevel >= param1)
            {
               _loc6_ = _loc3_.indexOf(Utility.getClass(_loc5_));
               if(_loc6_ >= 0)
               {
                  _loc3_.splice(_loc6_,1);
               }
               if(_loc3_.length <= 0)
               {
                  _loc2_ = true;
                  break;
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function haveAllExtraUpgrade() : Boolean
      {
         var _loc1_:* = undefined;
         return _upgradePurchaseList.length >= UpgradeList.UPGRADE_AVAILABLE.length;
      }
      
      public function haveAllSpecialVisitor() : Boolean
      {
         var _loc1_:* = undefined;
         return _specialVisitorAlreadyVisit.length >= VisitorList.SPECIAL_VISITOR_LIST.length;
      }
      
      public function yourMallIsSafeToday() : Boolean
      {
         var _loc1_:* = undefined;
         return _gameHour == DefaultSetting.HOUR_OPEN && _gameMinute == 0 && _yourMallIsSafe;
      }
      
      public function set missionVar(param1:Number) : void
      {
         _missionVar = param1;
      }
      
      public function get missionVar() : Number
      {
         return _missionVar;
      }
      
      public function getEmployeeTypeByLevel(param1:String = "all", param2:uint = 1) : Array
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         _loc3_ = new Array();
         _loc4_ = new Array();
         if(param1 == "janitor")
         {
            _loc4_ = _janitorList.concat();
         }
         else if(param1 == "electrician")
         {
            _loc4_ = _electricianList.concat();
         }
         else if(param1 == "security")
         {
            _loc4_ = _securityList.concat();
         }
         else if(param1 == "entertainer")
         {
            _loc4_ = _entertainerList.concat();
         }
         else if(param1 == "all")
         {
            _loc4_ = _janitorList.concat(_electricianList.concat(_securityList.concat(_entertainerList)));
         }
         _loc5_ = 0;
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
      
      public function getBrokenBooth() : Array
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _loc1_ = new Array();
         _loc2_ = _boothList.concat(_atmList);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].boothIsBroken)
            {
               _loc1_.push(_loc2_[_loc3_]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get lostVisitor() : Number
      {
         return _lostVisitor;
      }
      
      public function loadMaxVisitor() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _loc1_ = 0;
         _loc2_ = 60;
         if(checkUpgradeByName("Basement Lv 1"))
         {
            _loc2_ -= 6;
         }
         if(checkUpgradeByName("Basement Lv 2"))
         {
            _loc2_ -= 18;
         }
         _loc3_ = 0;
         while(_loc3_ < _floorList.length)
         {
            _loc1_ += Math.round(_floorList[_loc3_].width / _loc2_);
            _loc3_++;
         }
         _maxVisitor = Math.min(_loc1_,MAX_VISITOR);
         if(_hall != null && Boolean(_hall.boothOpen))
         {
            if(checkUpgradeByName("Glamorous Speaker"))
            {
               _maxVisitor = Math.round(_maxVisitor * 1.4);
            }
            else
            {
               _maxVisitor = Math.round(_maxVisitor * 1.2);
            }
         }
      }

      
      // 9.10: despesas fixas diarias estimadas com o shopping atual
      public function getDailyRent():Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc1_ < _boothList.length)
         {
            _loc2_ = _loc2_ + DefaultSetting.ECONOMY_RENT_PER_LEVEL * _boothList[_loc1_].boothLevel;
            _loc1_++;
         }
         return Math.round(_loc2_);
      }
      
      public function getDailyElectricity():Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc1_ < _boothList.length)
         {
            _loc2_ = _loc2_ + DefaultSetting.ECONOMY_ELECTRICITY_PER_BOOTH;
            _loc1_++;
         }
         return Math.round(_loc2_);
      }
      
      public function getDailyWater():Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc1_ < _boothList.length)
         {
            _loc2_ = _loc2_ + DefaultSetting.ECONOMY_WATER_PER_BOOTH;
            _loc1_++;
         }
         return Math.round(_loc2_);
      }
      
      public function getDailyMaintenance():Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc1_ < _boothList.length)
         {
            _loc2_ = _loc2_ + DefaultSetting.ECONOMY_MAINTENANCE_PER_LEVEL * _boothList[_loc1_].boothLevel;
            _loc1_++;
         }
         return Math.round(_loc2_);
      }
      
      public function getDailyFixedExpenses():Number
      {
         return getDailyRent() + getDailyElectricity() + getDailyWater() + getDailyMaintenance();
      }
      // 9.2 Demanda: peso de atratividade da loja para o visitante (moderado).
      public static function calculateDemand(booth:Booth, visitor:Visitor):Number
      {
         var score:Number = DefaultSetting.DEMAND_BASE;
         var _loc1_:* = 0;
         var _loc2_:* = visitor.favoriteList;
         var _loc3_:Class = null;
         while(_loc1_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc1_] as Class;
            if(_loc3_ != null && booth is _loc3_)
            {
               score = score + DefaultSetting.DEMAND_PROFILE_MATCH_BOOST;
               break;
            }
            _loc1_++;
         }
         if(visitor.currentCash < visitor.getPriceOf(booth))
         {
            score = score * DefaultSetting.DEMAND_AFFORD_PENALTY;
         }
         if(booth.visitorVisit > 0)
         {
            score = score * (1 + DefaultSetting.DEMAND_HISTORY_WEIGHT);
         }
         score = Math.max(DefaultSetting.DEMAND_MIN_WEIGHT,Math.min(DefaultSetting.DEMAND_MAX_WEIGHT,score));
         return score;
      }

   }
}