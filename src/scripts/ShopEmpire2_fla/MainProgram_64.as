package ShopEmpire2_fla
{
   import Instance.*;
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import greensock.TweenLite;
   import greensock.easing.*;
   import greensock.plugins.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3910")]
   public dynamic class MainProgram_64 extends MovieClip
   {
      
      public var MainGameplay:UI_MainGameplay;
      
      public var MainMenuPage:UI_MainMenu;
      
      public var achievementAnouncement:MovieClip;
      
      public var globalMask:MovieClip;
      
      public var WorldMapPage:UI_WorldMap;
      
      public var playerName:String;
      
      public var bgmTransform:SoundTransform;
      
      public var bgmChannel:SoundChannel;
      
      public var bgm:Sound;
      
      public var bgmEnvirontment:Number;
      
      public var _bgmVolume:Number;
      
      public var sfxTransform:SoundTransform;
      
      public var sfxChannel:SoundChannel;
      
      public var sfx:Sound;
      
      public var _sfxVolume:Number;
      
      public var lastCountryName:String;
      
      public var lastGameplay:MovieClip;
      
      public var currentGameplay:MovieClip;
      
      public var countryData:Array;
      
      public var cityUnlocked:Array;
      
      public var tutorialShown:Boolean;
      
      public var tutorialPass:Array;
      
      public var tutorialActive:String;
      
      public var tutorialTime:int;
      
      public var cameraShown:Boolean;
      
      public var autoSaveData:SharedObject;
      
      public var saveData:Array;
      
      public var achievementData:SharedObject;
      
      public var achievementGain:Array;
      
      public var achievementNotice:Object;
      
      public var dayPass:uint;
      
      public var country:String;
      
      public var transferCountdown:int;
      
      public var transferData:Object;
      
      public var theRoot:*;
      
      public var centerPoint:*;
      
      public var upgradeTime:*;
      
      public var tipsGain:Array;
      
      public var newTips:Array;
      
      public var tGameHour:*;
      
      public var tGameMinute:*;
      
      public var i:*;
      
      public function MainProgram_64()
      {
         super();
         addFrameScript(0,frame1,1,frame2,2,frame3,3,frame4);
      }
      
      public function checkFrame(param1:ShopFrameEvent) : void
      {
         if(param1.frameLabel == "Main Menu")
         {
            resetData();
            MainMenuPage.addEventListener(ShopGameEvent.BEGIN_GAME,beginGame);
         }
         if(param1.frameLabel == "World Map")
         {
            WorldMapPage.addEventListener(ShopGameEvent.BACK_TO_MENU,backToMenu);
            WorldMapPage.addEventListener(ShopGameEvent.START_GAME,startGame);
         }
         if(param1.frameLabel == "The Game")
         {
            MainGameplay.country = country;
            MainGameplay.addEventListener(ShopCommandEvent.CALL_COMMAND,ReadCommand);
         }
      }
      
      public function beginGame(param1:ShopGameEvent) : void
      {
         lastCountryName = "";
         if(param1.gameMode == ShopGameEvent.NEW_GAME)
         {
            cityUnlocked = [ShopText.MAP_INDIA];
            tutorialPass = [];
            tipsGain = ["scrollScreen"];
            newTips = [];
            transferData = null;
            transferCountdown = 0;
         }
         gotoAndStop("World Map");
      }
      
      public function backToMenu(param1:ShopGameEvent) : void
      {
         gotoAndStop("Main Menu");
      }
      
      public function addVisitorOn(param1:MovieClip, param2:String = "") : void
      {
         var _loc3_:* = VisitorList.getRandomVisitorList(param2);
         var _loc4_:* = new _loc3_();
         var _loc5_:* = Math.floor(Math.random() * 2);
         _loc4_.world = param1;
         if(_loc5_ == 0)
         {
            _loc4_.dirrection = HumanObject.RIGHT;
         }
         else
         {
            _loc4_.dirrection = HumanObject.LEFT;
         }
         _loc4_.walk = true;
         _loc4_.x = Math.round(Math.random() * Math.abs(param1.mostRight - param1.mostLeft)) + param1.mostLeft;
         _loc4_.y = 0;
         _loc4_.onFloor = null;
         param1.containerVisitor[0].addChild(_loc4_);
         _loc4_.addEventListener(VisitorEvent.ON_OUT_WORLD,param1.visitorOutWorld);
         param1.visitorList.push(_loc4_);
      }
      
      public function addBanditOn(param1:MovieClip) : *
      {
         var _loc2_:* = BanditNormal;
         var _loc3_:* = new _loc2_();
         var _loc4_:* = Math.floor(Math.random() * 2);
         _loc3_.world = param1;
         if(_loc4_ == 0)
         {
            _loc3_.dirrection = HumanObject.RIGHT;
         }
         else
         {
            _loc3_.dirrection = HumanObject.LEFT;
         }
         _loc3_.walk = true;
         _loc3_.x = Math.round(Math.random() * Math.abs(param1.mostRight - param1.mostLeft)) + param1.mostLeft;
         _loc3_.y = 0;
         _loc3_.onFloor = null;
         param1.containerVisitor[0].addChild(_loc3_);
         _loc3_.addEventListener(VisitorEvent.ON_OUT_WORLD,param1.visitorOutWorld);
         param1.banditList.push(_loc3_);
      }
      
      public function correctStaffPlaceOn(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = param1.janitorList.concat(param1.electricianList.concat(param1.securityList.concat(param1.entertainerList)));
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_];
            _loc4_.visible = true;
            _loc4_.clearAllDestination();
            if(_loc4_.startWorkTime < _loc4_.finishWorkTime)
            {
               if(param1.gameHour >= _loc4_.startWorkTime && param1.gameHour < _loc4_.finishWorkTime)
               {
                  _loc4_.goHome = false;
               }
               else
               {
                  _loc4_.goHome = true;
               }
            }
            else if(param1.gameHour >= _loc4_.startWorkTime || param1.gameHour < _loc4_.finishWorkTime)
            {
               _loc4_.goHome = false;
            }
            else
            {
               _loc4_.goHome = true;
            }
            if(_loc4_.goHome)
            {
               if(Calculate.chance(50))
               {
                  _loc4_.x = param1.mostLeft + 10;
                  _loc4_.dirrection = HumanObject.LEFT;
               }
               else
               {
                  _loc4_.x = param1.mostRight - 10;
                  _loc4_.dirrection = HumanObject.RIGHT;
               }
               _loc4_.y = 0;
               _loc4_.onFloor = null;
               _loc4_.walk = true;
            }
            else
            {
               if(_loc4_.workArea > 0)
               {
                  _loc4_.onFloor = param1.floorList[_loc4_.workArea - 1];
               }
               else
               {
                  _loc4_.onFloor = null;
               }
               if(_loc4_.onFloor != null)
               {
                  _loc4_.y = _loc4_.onFloor.y;
               }
               else
               {
                  _loc4_.y = 0;
               }
               _loc4_.walk = true;
            }
            if(!_loc4_.goHome)
            {
               if(param1.floorList.length > 0)
               {
                  _loc6_ = param1.floorList[param1.floorList.indexOf(_loc4_.onFloor) + 1];
                  _loc4_.x = _loc6_.x + (Math.random() * _loc6_.width - _loc6_.width / 2);
               }
               else
               {
                  _loc4_.x = Math.random() * (param1.mostRight - 108 - (param1.mostLeft + 108)) + (param1.mostLeft + 108);
               }
            }
            _loc5_ = param1.floorList.indexOf(_loc4_.onFloor) + 1;
            param1.containerVisitor[_loc5_].addChild(_loc4_);
            _loc3_++;
         }
      }
      
      public function updateCountry(param1:Number, param2:Number, param3:Object = null) : void
      {
         var _loc4_:String = null;
         var _loc5_:* = undefined;
         for(_loc4_ in countryData)
         {
            if(countryData[_loc4_].gameplay != param3)
            {
               _loc5_ = countryData[_loc4_];
               if(!_loc5_.updated)
               {
                  _loc5_.updated = true;
                  clearVisitorOn(_loc5_);
                  clearBanditOn(_loc5_);
                  clearTrashOn(_loc5_);
               }
               if(param1 >= DefaultSetting.HOUR_CLOSE || param1 < DefaultSetting.HOUR_OPEN)
               {
                  _loc5_.numberVisitor = 0;
                  _loc5_.numberVillain = 0;
               }
               else
               {
                  countVisitorUpdate(param1,param2,_loc5_);
               }
               if(param1 >= DefaultSetting.HOUR_CLOSE || param1 < 5)
               {
                  countBanditUpdate(param1,param2,_loc5_);
               }
               else
               {
                  _loc5_.numberBandit = 0;
               }
               staffUpdate(param1,param2,_loc5_);
               boothUpdate(param1,param2,_loc5_);
               hallUpdate(param1,param2,_loc5_);
               repairUpdate(_loc5_);
               countCashUpdate(_loc5_);
               if(param1 == 0 && param2 == 0)
               {
                  _loc5_.gameplay.resetDay();
               }
            }
         }
      }
      
      public function repairUpdate(param1:Object) : void
      {
         var _loc2_:* = param1.gameplay;
         var _loc3_:* = _loc2_.boothList.concat(_loc2_.atmList);
         var _loc4_:* = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].needToRepair)
            {
               if(Calculate.chance(25 * _loc2_.countElectricianEffectivity()))
               {
                  _loc3_[_loc4_].boothBroken = 0;
               }
            }
            _loc4_++;
         }
      }
      
      public function hallUpdate(param1:Number, param2:Number, param3:Object) : void
      {
         var gh:Number = param1;
         var gm:Number = param2;
         var gp:Object = param3;
         var temp:* = gp.gameplay;
         if(temp.hall != null)
         {
            if(temp.hall.currentEvent != BoothHall.NONE)
            {
               if(gh == 0 && gm == 0)
               {
                  with(temp.hall)
                  {
                     
                     if(stillBooking)
                     {
                        stillBooking = false;
                     }
                     else if(dayEventLeft > 0)
                     {
                        var _loc7_:Number = dayEventLeft - 1;
                        dayEventLeft = _loc7_;
                        if(dayEventLeft <= 0)
                        {
                           currentEvent = BoothHall.NONE;
                        }
                     }
                  }
               }
               temp.hall.boothOpen = gh >= 12 && gh < 19;
            }
         }
      }
      
      public function staffUpdate(param1:Number, param2:Number, param3:Object) : void
      {
         var _loc7_:* = undefined;
         var _loc4_:* = param3.gameplay;
         var _loc5_:* = _loc4_.janitorList.concat(_loc4_.electricianList.concat(_loc4_.securityList.concat(_loc4_.entertainerList)));
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_.length)
         {
            if(param2 == 0)
            {
               if(param1 == _loc5_[_loc6_].finishWorkTime)
               {
                  _loc7_ = _loc5_[_loc6_].getWage();
                  _loc5_[_loc6_].paid += _loc7_;
                  _loc4_.cash -= _loc7_;
               }
            }
            _loc6_++;
         }
      }
      
      public function boothUpdate(param1:Number, param2:Number, param3:Object) : void
      {
         var _loc4_:* = param3.gameplay;
         var _loc5_:* = _loc4_.boothList.concat(_loc4_.atmList);
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc5_[_loc6_].boothOpen = param3.gameHour >= DefaultSetting.HOUR_OPEN && param3.gameHour < DefaultSetting.HOUR_CLOSE;
            _loc6_++;
         }
      }
      
      public function countCashUpdate(param1:Object) : void
      {
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc13_:* = undefined;
         var _loc14_:* = undefined;
         var _loc15_:* = undefined;
         var _loc16_:* = undefined;
         var _loc17_:* = undefined;
         var _loc18_:* = undefined;
         var _loc19_:* = undefined;
         var _loc20_:* = undefined;
         var _loc2_:* = param1.gameplay;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:* = 1 + _loc2_.popularity / 150;
         var _loc7_:* = Utility.getIndexOf(countryData,param1);
         var _loc8_:* = 0;
         while(_loc8_ < _loc2_.boothList.length)
         {
            _loc11_ = _loc2_.boothList[_loc8_];
            _loc12_ = BoothList.getAverageItemPriceByType(Utility.getClass(_loc11_),_loc11_.boothLevel - 1) * _loc6_;
            _loc4_ += _loc12_;
            _loc13_ = BoothList.getBoughtChance(Utility.getClass(_loc11_));
            _loc5_ += _loc13_;
            _loc8_++;
         }
         if(_loc2_.boothList.length > 0)
         {
            _loc5_ /= _loc2_.boothList.length;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc2_.atmList.length)
         {
            _loc4_ += 50;
            _loc8_++;
         }
         if(_loc2_.boothList.length + _loc2_.atmList.length > 0)
         {
            _loc4_ /= _loc2_.boothList.length + _loc2_.atmList.length;
         }
         var _loc9_:* = 0;
         _loc8_ = 0;
         while(_loc8_ < param1.numberVisitor)
         {
            _loc14_ = 0;
            if(Boolean(_loc2_.hall != null) && Boolean(_loc2_.hall.boothOpen) && _loc2_.hall.currentEvent != BoothHall.NONE)
            {
               _loc14_ = 50 * param1.averageMood;
            }
            if(Calculate.chance(_loc14_))
            {
               if(Calculate.chance(20))
               {
                  _loc2_.hall.revenue += Math.round(_loc2_.hall.getTicketPrice());
                  _loc9_ += Math.round(_loc2_.hall.getTicketPrice());
               }
            }
            else if(Calculate.chance(param1.averageMood / 100 * 80))
            {
               _loc15_ = FavoriteList.COUNTRY_LIST.indexOf(_loc7_);
               _loc16_ = null;
               if(_loc15_ in FavoriteList.COUNTRY_FAVORITE_LIST)
               {
                  _loc18_ = Math.floor(Math.random() * FavoriteList.COUNTRY_FAVORITE_LIST[_loc15_].length);
                  _loc16_ = FavoriteList.COUNTRY_FAVORITE_LIST[_loc15_][_loc18_];
               }
               _loc17_ = _loc2_.getRandomBoothOf(_loc16_);
               if(_loc17_ != null)
               {
                  _loc19_ = Math.round(BoothList.getAverageItemPriceByType(Utility.getClass(_loc17_),_loc17_.boothLevel - 1) * _loc6_);
                  if(!(_loc17_ is BoothCinema))
                  {
                     _loc20_ = 0;
                     while(_loc20_ < 5)
                     {
                        if(Calculate.chance(_loc5_))
                        {
                           _loc17_.revenue += _loc19_;
                           _loc9_ += _loc19_;
                        }
                        _loc20_++;
                     }
                     if(_loc17_.visitorVisit == 0 || Calculate.chance(30))
                     {
                        ++_loc17_.visitorVisit;
                     }
                  }
                  else
                  {
                     if(Calculate.chance(15))
                     {
                        _loc17_.revenue += _loc19_;
                        _loc9_ += _loc19_;
                        ++_loc17_.visitorVisit;
                     }
                     if(Calculate.chance(10))
                     {
                        _loc17_.boothBroken += (Math.random() * 5 + 5) / (75 * _loc17_.boothLevel);
                     }
                  }
               }
            }
            _loc8_++;
         }
         var _loc10_:* = 0;
         _loc8_ = 0;
         while(_loc8_ < param1.numberBandit)
         {
            if(Calculate.chance(30))
            {
               _loc10_ += Math.round(_loc4_);
            }
            _loc8_++;
         }
         _loc2_.miscOutReport += _loc10_;
         _loc2_.cash += _loc9_;
         _loc2_.cash -= _loc10_;
      }
      
      public function clearTrashOn(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.gameplay;
         while(_loc2_.trashList.length > 0)
         {
            _loc3_ = _loc2_.trashList.pop();
            _loc3_.parent.removeChild(_loc3_);
         }
      }
      
      public function clearVisitorOn(param1:Object) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc2_:* = param1.gameplay;
         while(_loc2_.visitorList.length > 0)
         {
            _loc4_ = _loc2_.visitorList.pop();
            if(_loc4_.transportTarget != null)
            {
               if(_loc4_.transportTarget is FacilityEscalator)
               {
                  _loc4_.transportTarget.removeVisitorFromList(_loc4_);
               }
               else if(_loc4_.transportTarget is FacilityElevator)
               {
                  _loc5_ = _loc4_.transportTarget.visitorList.indexOf(_loc4_);
                  if(_loc5_ >= 0)
                  {
                     _loc4_.transportTarget.visitorList.splice(_loc5_,1);
                  }
               }
            }
            if(_loc4_.currentDestination != null)
            {
               _loc5_ = _loc4_.currentDestination.visitorList.indexOf(_loc4_);
               if(_loc5_ >= 0)
               {
                  _loc4_.currentDestination.visitorList.splice(_loc5_,1);
               }
            }
            _loc4_.removeFromRestRoom();
            _loc4_.parent.removeChild(_loc4_);
         }
         while(_loc2_.visitorVillainList.length > 0)
         {
            _loc4_ = _loc2_.visitorVillainList.pop();
            if(_loc4_.transportTarget != null)
            {
               if(_loc4_.transportTarget is FacilityEscalator)
               {
                  _loc4_.transportTarget.removeVisitorFromList(_loc4_);
               }
               else if(_loc4_.transportTarget is FacilityElevator)
               {
                  _loc5_ = _loc4_.transportTarget.visitorList.indexOf(_loc4_);
                  if(_loc5_ >= 0)
                  {
                     _loc4_.transportTarget.visitorList.splice(_loc5_,1);
                  }
               }
            }
            if(_loc4_.currentDestination != null)
            {
               _loc5_ = _loc4_.currentDestination.visitorList.indexOf(_loc4_);
               if(_loc5_ >= 0)
               {
                  _loc4_.currentDestination.visitorList.splice(_loc5_,1);
               }
            }
            _loc4_.removeFromRestRoom();
            _loc4_.parent.removeChild(_loc4_);
         }
         while(_loc2_.visitorSpecialList.length > 0)
         {
            _loc4_ = _loc2_.visitorSpecialList.pop();
            if(_loc4_.transportTarget != null)
            {
               if(_loc4_.transportTarget is FacilityEscalator)
               {
                  _loc4_.transportTarget.removeVisitorFromList(_loc4_);
               }
               else if(_loc4_.transportTarget is FacilityElevator)
               {
                  _loc5_ = _loc4_.transportTarget.visitorList.indexOf(_loc4_);
                  if(_loc5_ >= 0)
                  {
                     _loc4_.transportTarget.visitorList.splice(_loc5_,1);
                  }
               }
            }
            if(_loc4_.currentDestination != null)
            {
               _loc5_ = _loc4_.currentDestination.visitorList.indexOf(_loc4_);
               if(_loc5_ >= 0)
               {
                  _loc4_.currentDestination.visitorList.splice(_loc5_,1);
               }
            }
            _loc4_.removeFromRestRoom();
            _loc4_.parent.removeChild(_loc4_);
         }
         while(_loc2_.carList.length > 0)
         {
            _loc6_ = _loc2_.carList.pop();
            _loc6_.parent.removeChild(_loc6_);
         }
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.parkingList)
         {
            _loc7_ = _loc2_.parkingList[_loc3_];
            while(_loc7_.carList.length > 0)
            {
               _loc7_.carList.pop();
            }
            _loc8_ = 0;
            while(_loc8_ < _loc7_.carQueue.length)
            {
               _loc7_.carQueue[_loc8_] = null;
               _loc8_++;
            }
            _loc3_++;
         }
      }
      
      public function clearBanditOn(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = param1.gameplay;
         while(_loc2_.banditList.length > 0)
         {
            _loc3_ = _loc2_.banditList.pop();
            if(_loc3_.transportTarget != null)
            {
               if(_loc3_.transportTarget is FacilityEscalator)
               {
                  _loc3_.transportTarget.removeVisitorFromList(_loc3_);
               }
               else if(_loc3_.transportTarget is FacilityElevator)
               {
                  _loc4_ = _loc3_.transportTarget.visitorList.indexOf(_loc3_);
                  if(_loc4_ >= 0)
                  {
                     _loc3_.transportTarget.visitorList.splice(_loc4_,1);
                  }
               }
            }
            if(_loc3_.currentDestination != null)
            {
               _loc4_ = _loc3_.currentDestination.banditList.indexOf(_loc3_);
               if(_loc4_ >= 0)
               {
                  _loc3_.currentDestination.banditList.splice(_loc4_,1);
               }
               _loc4_ = _loc3_.currentDestination.banditInside.indexOf(_loc3_);
               if(_loc4_ >= 0)
               {
                  _loc3_.currentDestination.banditInside.splice(_loc4_,1);
               }
            }
            _loc3_.parent.removeChild(_loc3_);
         }
      }
      
      public function countBanditUpdate(param1:Number, param2:Number, param3:Object) : void
      {
         var _loc4_:* = param3.gameplay;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         while(_loc6_ < 2)
         {
            if(Calculate.chance(30 + Math.floor(_loc4_.crime / 2)))
            {
               _loc5_++;
            }
            _loc6_++;
         }
         var _loc7_:* = 0;
         if(param2 == 30)
         {
            _loc7_ = Math.round(param3.numberBandit * _loc4_.countSecurityEffectivity());
         }
         var _loc8_:* = 0;
         if(param2 == 0)
         {
            if(param1 < 5 && param1 >= 2)
            {
               _loc8_ = Math.round(param3.numberBandit * ((param1 - 2) / 9));
            }
         }
         param3.numberBandit += Math.max(_loc5_ - _loc7_ - _loc8_,0);
      }
      
      public function countVisitorUpdate(param1:Number, param2:Number, param3:Object) : void
      {
         var _loc18_:* = undefined;
         var _loc19_:* = undefined;
         var _loc20_:* = undefined;
         var _loc21_:* = undefined;
         var _loc4_:* = param3.gameplay;
         var _loc5_:* = param3.gameplay.popularity;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         param3.gameplay.loadMaxVisitor();
         if(param1 >= 10 && param1 < 12)
         {
            _loc6_ = 1;
            _loc7_ = 1;
         }
         else if(param1 >= 12 && param1 < 15)
         {
            _loc6_ = 3;
            _loc7_ = 2;
         }
         else if(param1 >= 15 && param1 < 18)
         {
            _loc6_ = 2;
            _loc7_ = 3;
         }
         else if(param1 >= 18 && param1 < 21)
         {
            _loc6_ = 4;
            _loc7_ = 2;
         }
         var _loc8_:* = Math.max(_loc5_ * (_loc6_ + (Math.random() * (_loc7_ * 2) - _loc7_)) * 0.75,3);
         _loc8_ = _loc8_ * (param3.gameplay.maxVisitor / (param3.gameplay.maxVisitor + param3.numberVillain + param3.numberVisitor));
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         if(param3.numberVillain + param3.numberVisitor > 0)
         {
            if(param2 == 0)
            {
               _loc18_ = (100 - param3.averageMood + (Math.random() * param3.averageMood / 5 - param3.averageMood / 10)) / 100;
               _loc9_ = Math.round((param3.numberVisitor + param3.numberVillain) * (_loc18_ * ((param1 - 10) / 12)));
               _loc19_ = param3.numberVillain / (param3.numberVisitor + param3.numberVillain);
               _loc10_ = Math.round(_loc9_ * (_loc19_ + (Math.random() * (_loc19_ / 2) - _loc19_ / 4)));
               _loc9_ -= _loc10_;
            }
         }
         var _loc11_:* = 0;
         var _loc12_:* = 0;
         var _loc13_:* = 0;
         var _loc14_:* = 0;
         while(_loc14_ < 30)
         {
            if(param3.numberVisitor + param3.numberVillain + _loc12_ + _loc11_ - (_loc9_ + _loc10_) < param3.gameplay.maxVisitor)
            {
               _loc20_ = 0;
               while(_loc20_ < 3)
               {
                  if(Calculate.chance(_loc8_ - _loc20_ * 20))
                  {
                     _loc21_ = Math.min(param3.gameplay.cashSpent / 5000,30);
                     if(Calculate.chance(_loc21_))
                     {
                        _loc12_++;
                     }
                     else
                     {
                        _loc11_++;
                     }
                     _loc13_ += 50;
                  }
                  _loc20_++;
               }
            }
            _loc14_++;
         }
         var _loc15_:* = param3.averageMood * (param3.numberVillain + param3.numberVisitor);
         param3.numberVillain += _loc12_ - _loc10_;
         param3.numberVisitor += _loc11_ - _loc9_;
         var _loc16_:* = Math.round(param3.numberVillain * (_loc4_.countSecurityEffectivity() / 2));
         param3.numberVillain -= _loc16_;
         param3.numberVisitor += _loc16_;
         if(param3.numberVillain < 0)
         {
            param3.numberVillain = 0;
         }
         if(param3.numberVisitor < 0)
         {
            param3.numberVisitor = 0;
         }
         param3.averageMood = param3.numberVillain + param3.numberVisitor > 0 ? (_loc15_ + _loc13_) / (param3.numberVillain + param3.numberVisitor) : 100;
         var _loc17_:* = 0;
         _loc14_ = 0;
         while(_loc14_ < param3.numberVisitor)
         {
            _loc17_ += Math.random() * 1.5;
            _loc14_++;
         }
         _loc14_ = 0;
         while(_loc14_ < param3.numberVillain)
         {
            _loc17_ += Math.random() * 2 + 3;
            _loc14_++;
         }
         if(param3.numberVisitor > 0)
         {
            _loc17_ = Math.min(100,_loc17_ * (1 - _loc4_.countJanitorEffectivity()));
            if(Calculate.chance(_loc17_))
            {
               param3.averageMood -= Math.min(1,param3.averageMood * 0.1);
            }
            if(Calculate.chance(20 * _loc4_.countEntertainerEffectivity()))
            {
               param3.averageMood += Math.random() * 2 + 1;
            }
            param3.averageMood = Math.max(Math.min(100,param3.averageMood),0);
         }
         _loc4_.visitorPopularity += (param3.averageMood - 50) / 30;
      }
      
      public function startGame(param1:ShopGameEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         country = param1.country;
         if(country != lastCountryName)
         {
            _loc2_ = false;
            if(lastGameplay != null)
            {
               _loc3_ = lastGameplay.gameHour;
               _loc4_ = lastGameplay.gameMinute;
               _loc2_ = true;
            }
            if(country in countryData)
            {
               _loc5_ = countryData[country];
               lastGameplay = _loc5_.gameplay;
               if(_loc5_.updated)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.numberVisitor)
                  {
                     addVisitorOn(_loc5_.gameplay,country);
                     _loc6_++;
                  }
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.numberBandit)
                  {
                     addBanditOn(_loc5_.gameplay);
                     _loc6_++;
                  }
                  correctStaffPlaceOn(_loc5_.gameplay);
               }
            }
            else
            {
               if(tGameHour != null && tGameMinute != null)
               {
                  _loc3_ = tGameHour;
                  _loc4_ = tGameMinute;
                  _loc2_ = true;
               }
               lastGameplay = new Gameplay();
               if(cityUnlocked.length <= 1)
               {
                  lastGameplay.cash = 55000;
               }
            }
            if(_loc2_)
            {
               lastGameplay.gameHour = _loc3_;
               lastGameplay.gameMinute = _loc4_;
            }
            tGameHour = null;
            tGameMinute = null;
         }
         gotoAndStop("The Game");
      }
      
      public function ReadCommand(param1:ShopCommandEvent) : void
      {
         if(param1.command == ShopCommandEvent.RETURN_TO_WORLD_MAP)
         {
            gotoAndStop("World Map");
         }
         else if(param1.command == ShopCommandEvent.RETURN_TO_MAIN_MENU)
         {
            gotoAndStop("Main Menu");
         }
      }
      
      public function tutorialEnd() : void
      {
         tutorialTime = 0;
         dispatchEvent(new TutorialEvent(TutorialEvent.TUTORIAL_END));
      }
      
      public function createNewGameplay() : MovieClip
      {
         return new Gameplay();
      }
      
      public function saveGame(param1:int) : void
      {
         var _loc2_:* = undefined;
         var _loc4_:String = null;
         if(param1 in saveData)
         {
            _loc2_ = saveData[param1];
         }
         else
         {
            _loc2_ = autoSaveData;
         }
         _loc2_.data.playerName = playerName;
         _loc2_.data.saveTime = new Date();
         _loc2_.data.dayPass = dayPass;
         _loc2_.data.gameHour = currentGameplay.gameHour;
         _loc2_.data.gameMinute = currentGameplay.gameMinute;
         _loc2_.data.cityUnlocked = cityUnlocked.concat();
         _loc2_.data.transferCountdown = transferCountdown;
         _loc2_.data.tipsGain = tipsGain.concat();
         _loc2_.data.newTips = newTips.concat();
         _loc2_.data.tutorialShown = tutorialShown;
         _loc2_.data.cameraShown = cameraShown;
         if(transferData != null)
         {
            _loc2_.data.transferData = {
               "fromCountry":transferData.fromCountry,
               "targetCountry":transferData.targetCountry,
               "amount":transferData.amount,
               "transDelay":transferData.transDelay
            };
         }
         else
         {
            _loc2_.data.transferData = null;
         }
         saveTutorialData(_loc2_);
         _loc2_.data.gameplayData = new Array();
         var _loc3_:* = currentGameplay.main;
         _loc3_.addSaveNote(param1);
         _loc2_.data.gameplayData[_loc3_.country] = {
            "upgradeData":[],
            "floorData":[],
            "basementData":[],
            "boothData":[],
            "facilityData":[],
            "pillarData":[],
            "staffData":[]
         };
         _loc2_.data.gameplayData[_loc3_.country].totalBanditCaptured = currentGameplay.totalBanditCaptured;
         _loc2_.data.gameplayData[_loc3_.country].totalVillainCaptured = currentGameplay.totalVillainCaptured;
         _loc2_.data.gameplayData[_loc3_.country].banditCaptured = currentGameplay.banditCaptured;
         _loc2_.data.gameplayData[_loc3_.country].villainCaptured = currentGameplay.villainCaptured;
         _loc2_.data.gameplayData[_loc3_.country].mission = _loc3_.getCurrentMission();
         _loc2_.data.gameplayData[_loc3_.country].crime = currentGameplay.crime;
         _loc2_.data.gameplayData[_loc3_.country].yourMallIsSafe = currentGameplay.yourMallIsSafe;
         _loc2_.data.gameplayData[_loc3_.country].missionVar = currentGameplay.missionVar;
         savePopularity(_loc3_.country,currentGameplay,_loc2_);
         saveExtraUpgradeData(_loc3_.country,currentGameplay,_loc2_);
         saveFloorData(_loc3_.country,currentGameplay,_loc2_);
         savePillarData(_loc3_.country,currentGameplay,_loc2_);
         saveBoothData(_loc3_.country,currentGameplay,_loc2_);
         saveFacilityData(_loc3_.country,currentGameplay,_loc2_);
         saveHallData(_loc3_.country,currentGameplay,_loc2_);
         saveStaffData(_loc3_.country,currentGameplay,_loc2_);
         saveVisitorData(_loc3_.country,currentGameplay.visitorList.length,_loc2_);
         saveSpecialVisitorData(_loc3_.country,currentGameplay,_loc2_);
         saveCashData(_loc3_.country,currentGameplay,_loc2_);
         for(_loc4_ in countryData)
         {
            if(_loc4_ != _loc3_.country)
            {
               _loc2_.data.gameplayData[_loc4_] = {
                  "upgradeData":[],
                  "floorData":[],
                  "basementData":[],
                  "boothData":[],
                  "facilityData":[],
                  "pillarData":[],
                  "staffData":[]
               };
               _loc2_.data.gameplayData[_loc4_].totalBanditCaptured = countryData[_loc4_].gameplay.totalBanditCaptured;
               _loc2_.data.gameplayData[_loc4_].totalVillainCaptured = countryData[_loc4_].gameplay.totalVillainCaptured;
               _loc2_.data.gameplayData[_loc4_].banditCaptured = countryData[_loc4_].gameplay.banditCaptured;
               _loc2_.data.gameplayData[_loc4_].villainCaptured = countryData[_loc4_].gameplay.villainCaptured;
               _loc2_.data.gameplayData[_loc4_].mission = countryData[_loc4_].gameplay.missionActive;
               _loc2_.data.gameplayData[_loc4_].crime = countryData[_loc4_].gameplay.crime;
               _loc2_.data.gameplayData[_loc4_].yourMallIsSafe = countryData[_loc4_].gameplay.yourMallIsSafe;
               _loc2_.data.gameplayData[_loc4_].missionVar = countryData[_loc4_].gameplay.missionVar;
               savePopularity(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               saveExtraUpgradeData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               saveFloorData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               savePillarData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               saveBoothData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               saveFacilityData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               saveHallData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               saveStaffData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               saveVisitorData(_loc4_,countryData[_loc4_].numberVisitor,_loc2_);
               saveSpecialVisitorData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
               saveCashData(_loc4_,countryData[_loc4_].gameplay,_loc2_);
            }
         }
      }
      
      public function saveTutorialData(param1:*) : void
      {
         param1.data.tutorialData = new Array();
         var _loc2_:* = 0;
         while(_loc2_ < tutorialPass.length)
         {
            param1.data.tutorialData.push(tutorialPass[_loc2_]);
            _loc2_++;
         }
      }
      
      public function savePopularity(param1:String, param2:MovieClip, param3:*) : void
      {
         param3.data.gameplayData[param1].popularityData = {
            "booth":param2.boothPopularity,
            "boothCompletion":param2.boothCompletionPopularity,
            "visitor":param2.visitorPopularity
         };
      }
      
      public function saveExtraUpgradeData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc4_:* = 0;
         while(_loc4_ < param2.upgradePurchaseList.length)
         {
            param3.data.gameplayData[param1].upgradeData.push(param2.upgradePurchaseList[_loc4_].header);
            _loc4_++;
         }
      }
      
      public function saveFloorData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc4_:* = 0;
         while(_loc4_ < param2.floorList.length)
         {
            _loc5_ = param2.floorList[_loc4_];
            _loc6_ = new Point(_loc5_.x,_loc5_.y);
            _loc7_ = _loc5_.width;
            param3.data.gameplayData[param1].floorData.push({
               "pos":_loc6_,
               "floorWidth":_loc7_
            });
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < param2.basementList.length)
         {
            _loc5_ = param2.basementList[_loc4_];
            _loc6_ = new Point(_loc5_.x,_loc5_.y);
            _loc7_ = _loc5_.width;
            param3.data.gameplayData[param1].basementData.push({
               "pos":_loc6_,
               "floorWidth":_loc7_
            });
            _loc4_++;
         }
      }
      
      public function saveBoothData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc4_:* = 0;
         while(_loc4_ < param2.boothList.length)
         {
            _loc5_ = param2.boothList[_loc4_];
            _loc6_ = BoothList.compareNameByType(Utility.getClass(_loc5_));
            _loc7_ = param2.floorList.indexOf(_loc5_.onFloor);
            param3.data.gameplayData[param1].boothData.push({
               "boothType":_loc6_,
               "idName":_loc5_.name,
               "boothName":_loc5_.boothName,
               "boothLevel":_loc5_.boothLevel,
               "pos":new Point(_loc5_.x,_loc5_.y),
               "floorPos":_loc7_,
               "broken":_loc5_.boothBroken,
               "revenue":_loc5_.revenue,
               "visitorVisit":_loc5_.visitorVisit,
                "priceModifier":_loc5_.priceModifier
            });
            _loc4_++;
         }
      }
      
      public function saveFacilityData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc4_:* = 0;
         while(_loc4_ < param2.facilityList.length)
         {
            _loc5_ = param2.facilityList[_loc4_];
            _loc6_ = BoothList.compareNameByType(Utility.getClass(_loc5_));
            if(_loc5_ is FacilityElevator)
            {
               saveElevator(param1,_loc5_,param3);
            }
            else if(_loc5_ is FacilityEscalator)
            {
               saveEscalator(param1,_loc5_,param3);
            }
            else if(_loc5_ is FacilityParkingLot)
            {
               saveParkingLot(param1,_loc5_,param3);
            }
            else if(_loc5_ is FacilitySubway)
            {
               saveSubway(param1,_loc5_,param3);
            }
            else
            {
               _loc7_ = param2.floorList.indexOf(_loc5_.onFloor);
               param3.data.gameplayData[param1].facilityData.push({
                  "boothType":_loc6_,
                  "boothLevel":_loc5_.boothLevel,
                  "broken":_loc5_.boothBroken,
                  "pos":new Point(_loc5_.x,_loc5_.y),
                  "floorPos":_loc7_
               });
            }
            _loc4_++;
         }
      }
      
      public function saveHallData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         if(param2.hall != null)
         {
            _loc4_ = param2.hall;
            _loc5_ = param2.floorList.indexOf(_loc4_.onFloor);
            param3.data.gameplayData[param1].hallData = {
               "boothLevel":_loc4_.boothLevel,
               "pos":new Point(_loc4_.x,_loc4_.y),
               "floorPos":_loc5_,
               "revenue":_loc4_.revenue,
               "addEventCost":_loc4_.addEventCost,
               "currentEvent":_loc4_.currentEvent,
               "dayEventLeft":_loc4_.dayEventLeft,
               "dayPassEvent":_loc4_.dayPassEvent,
               "stillBooking":_loc4_.stillBooking,
               "visitorVisit":_loc4_.visitorVisit
            };
         }
      }
      
      public function saveElevator(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc4_:* = new Array();
         var _loc5_:* = param2;
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_.roomList.length)
         {
            _loc4_.push(new Point(_loc5_.roomList[_loc6_].x,_loc5_.roomList[_loc6_].y));
            _loc6_++;
         }
         param3.data.gameplayData[param1].facilityData.push({
            "boothType":BoothList.compareNameByType(FacilityElevator),
            "boothLevel":_loc5_.boothLevel,
            "pos":new Point(_loc5_.x,_loc5_.y),
            "room":_loc4_
         });
      }
      
      public function saveEscalator(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc4_:* = param2;
         var _loc5_:* = _loc4_.parent;
         var _loc6_:* = _loc4_.world;
         var _loc7_:* = _loc6_.containerEscalator.indexOf(_loc5_);
         if(!(_loc7_ in _loc6_.containerEscalator))
         {
            _loc7_ = -(_loc6_.containerBEscalator.indexOf(_loc5_) + 1);
         }
         param3.data.gameplayData[param1].facilityData.push({
            "boothType":BoothList.compareNameByType(FacilityEscalator),
            "boothLevel":_loc4_.boothLevel,
            "pos":new Point(_loc4_.x,_loc4_.y),
            "dirrection":_loc4_.scaleX,
            "parentContainer":_loc7_
         });
      }
      
      public function saveParkingLot(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc4_:* = BoothList.compareNameByType(Utility.getClass(param2));
         var _loc5_:* = param2.world;
         var _loc6_:* = _loc5_.basementList.indexOf(param2.onFloor);
         var _loc7_:* = param2;
         param3.data.gameplayData[param1].facilityData.push({
            "boothType":_loc4_,
            "boothLevel":param2.boothLevel,
            "pos":new Point(_loc7_.x,_loc7_.y),
            "floorPos":_loc6_
         });
      }
      
      public function saveSubway(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc4_:* = BoothList.compareNameByType(Utility.getClass(param2));
         var _loc5_:* = param2.world;
         var _loc6_:* = _loc5_.basementList.indexOf(param2.onFloor);
         var _loc7_:* = param2;
         param3.data.gameplayData[param1].facilityData.push({
            "boothType":_loc4_,
            "pos":new Point(_loc7_.x,_loc7_.y),
            "floorPos":_loc6_
         });
      }
      
      public function savePillarData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc5_:* = undefined;
         var _loc4_:* = 0;
         while(_loc4_ < param2.pillarList.length)
         {
            _loc5_ = param2.pillarList[_loc4_];
            param3.data.gameplayData[param1].pillarData.push({"pos":new Point(_loc5_.x,_loc5_.y)});
            _loc4_++;
         }
      }
      
      public function saveStaffData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc4_:* = param2.janitorList.concat(param2.electricianList.concat(param2.securityList.concat(param2.entertainerList)));
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            _loc7_ = VisitorList.compareNameByType(Utility.getClass(_loc6_));
            _loc8_ = _loc6_ is CrewEntertainer ? _loc6_.model : -1;
            param3.data.gameplayData[param1].staffData.push({
               "staffType":_loc7_,
               "employeeLevel":_loc6_.employeeLevel,
               "workArea":_loc6_.workArea,
               "startWorkTime":_loc6_.startWorkTime,
               "finishWorkTime":_loc6_.finishWorkTime,
               "exp":_loc6_.experience,
               "recoverySta":_loc6_.recoveryStamina,
               "stamina":_loc6_.stamina,
               "paid":_loc6_.paid,
               "model":_loc8_
            });
            _loc5_++;
         }
      }
      
      public function saveVisitorData(param1:String, param2:Number, param3:*) : void
      {
         param3.data.gameplayData[param1].numberVisitor = param2;
      }
      
      public function saveSpecialVisitorData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc5_:* = undefined;
         param3.data.gameplayData[param1].specialVisitorAlreadyVisit = new Array();
         var _loc4_:* = 0;
         while(_loc4_ < param2.specialVisitorAlreadyVisit.length)
         {
            _loc5_ = param2.specialVisitorAlreadyVisit[_loc4_];
            param3.data.gameplayData[param1].specialVisitorAlreadyVisit.push(VisitorList.getSpecialVisitorName(_loc5_));
            _loc4_++;
         }
      }
      
      public function saveCashData(param1:String, param2:MovieClip, param3:*) : void
      {
         var _loc4_:* = param2.cash;
         var _loc5_:* = param2.cashSpent;
         var _loc6_:* = param2.buildBoothReport;
         var _loc7_:* = param2.buildFacilityReport;
         var _loc8_:* = param2.upgradeReport;
         var _loc9_:* = param2.hireReport;
         var _loc10_:* = param2.extraReport;
         var _loc11_:* = param2.transferInReport;
         var _loc12_:* = param2.transferOutReport;
         var _loc13_:* = param2.miscInReport;
         var _loc14_:* = param2.miscOutReport;
         var _loc15_:* = new Array();
         var _loc16_:* = 0;
         while(_loc16_ < param2.lastBoothReport.length)
         {
            _loc15_.push({
               "boothName":param2.lastBoothReport[_loc16_].boothName,
               "visit":param2.lastBoothReport[_loc16_].visit,
               "revenue":param2.lastBoothReport[_loc16_].revenue
            });
            _loc16_++;
         }
         var _loc17_:* = param2.lastBuildBoothReport;
         var _loc18_:* = param2.lastBuildFacilityReport;
         var _loc19_:* = param2.lastUpgradeReport;
         var _loc20_:* = param2.lastHireReport;
         var _loc21_:* = new Array();
         _loc16_ = 0;
         while(_loc16_ < param2.lastStaffReport.length)
         {
            _loc21_.push({
               "staffType":param2.lastStaffReport[_loc16_].staffType,
               "single":param2.lastStaffReport[_loc16_].single,
               "multi":param2.lastStaffReport[_loc16_].multi,
               "staffNumber":param2.lastStaffReport[_loc16_].staffNumber,
               "staffPaid":param2.lastStaffReport[_loc16_].staffPaid
            });
            _loc16_++;
         }
         var _loc22_:* = param2.lastExtraReport;
         var _loc23_:* = param2.lastTransferInReport;
         var _loc24_:* = param2.lastTransferOutReport;
         var _loc25_:* = param2.lastMiscInReport;
         var _loc26_:* = param2.lastMiscOutReport;
         var _loc27_:* = param2.lastHallIsExist;
         var _loc28_:* = param2.lastHallVisitorVisit;
         var _loc29_:* = param2.lastHallRevenue;
         var _loc30_:* = param2.lastHallEventCost;
         param3.data.gameplayData[param1].cashData = {
            "cash":_loc4_,
            "cashSpent":_loc5_,
            "report":{
               "buildBooth":_loc6_,
               "buildFacility":_loc7_,
               "upgrade":_loc8_,
               "hire":_loc9_,
               "extra":_loc10_,
               "transferIn":_loc11_,
               "transferOut":_loc12_,
               "miscIn":_loc13_,
               "miscOut":_loc14_
            },
            "lastReport":{
               "booth":_loc15_,
               "buildBooth":_loc17_,
               "buildFacility":_loc18_,
               "upgrade":_loc19_,
               "hire":_loc20_,
               "staff":_loc21_,
               "extra":_loc22_,
               "transferIn":_loc23_,
               "transferOut":_loc24_,
               "miscIn":_loc25_,
               "miscOut":_loc26_,
               "hallIsExist":_loc27_,
               "hallVisitorVisit":_loc28_,
               "hallRevenue":_loc29_,
               "hallEventCost":_loc30_
            }
         };
      }
      
      public function loadGame(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(param1.data.playerName)
         {
            playerName = param1.data.playerName;
            dayPass = param1.data.dayPass;
            cityUnlocked = param1.data.cityUnlocked.concat();
            tutorialPass = new Array();
            tipsGain = new Array();
            newTips = new Array();
            tutorialShown = param1.data.tutorialShown;
            cameraShown = param1.data.cameraShown;
            transferCountdown = param1.data.transferCountdown ? int(param1.data.transferCountdown) : 0;
            if(param1.data.transferData != null)
            {
               _loc2_ = param1.data.transferData;
               transferData = {
                  "fromCountry":_loc2_.fromCountry,
                  "targetCountry":_loc2_.targetCountry,
                  "amount":_loc2_.amount,
                  "transDelay":_loc2_.transDelay
               };
            }
            if(param1.data.tutorialData)
            {
               _loc3_ = 0;
               while(_loc3_ < param1.data.tutorialData.length)
               {
                  tutorialPass.push(param1.data.tutorialData[_loc3_]);
                  _loc3_++;
               }
            }
            if(param1.data.tipsGain)
            {
               tipsGain = param1.data.tipsGain.concat();
            }
            if(param1.data.newTips)
            {
               newTips = param1.data.newTips.concat();
            }
            loadGameplay(param1);
            loadSpecialVisitorData(param1);
            loadExtraUpgrade(param1);
            loadFloorData(param1);
            loadEmptySpace();
            loadPillarData(param1);
            loadBoothData(param1);
            loadFacilityData(param1);
            loadHallData(param1);
            loadStaffData(param1);
            loadCashData(param1);
         }
      }
      
      public function countDownTutorial(param1:Event) : void
      {
         if(tutorialTime > 0)
         {
            var _loc3_:int = int(tutorialTime - 1);
            tutorialTime = _loc3_;
            if(tutorialTime <= 0)
            {
               tutorialTime = 0;
               tutorialEnd();
            }
         }
      }
      
      public function loadGameplay(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         countryData = new Array();
         for(_loc2_ in param1.data.gameplayData)
         {
            _loc3_ = new Gameplay();
            _loc3_.firstVisit = false;
            countryData[_loc2_] = {
               "gameplay":_loc3_,
               "updated":true,
               "numberVisitor":param1.data.gameplayData[_loc2_].numberVisitor,
               "numberVillain":0,
               "numberBandit":0,
               "averageMood":50
            };
            countryData[_loc2_].gameplay.gameHour = param1.data.gameHour;
            countryData[_loc2_].gameplay.gameMinute = param1.data.gameMinute;
            countryData[_loc2_].gameplay.boothPopularity = param1.data.gameplayData[_loc2_].popularityData.booth;
            countryData[_loc2_].gameplay.boothCompletionPopularity = param1.data.gameplayData[_loc2_].popularityData.boothCompletion;
            countryData[_loc2_].gameplay.visitorPopularity = param1.data.gameplayData[_loc2_].popularityData.visitor;
            countryData[_loc2_].gameplay.totalBanditCaptured = param1.data.gameplayData[_loc2_].totalBanditCaptured ? param1.data.gameplayData[_loc2_].totalBanditCaptured : 0;
            countryData[_loc2_].gameplay.totalVillainCaptured = param1.data.gameplayData[_loc2_].totalVillainCaptured ? param1.data.gameplayData[_loc2_].totalVillainCaptured : 0;
            countryData[_loc2_].gameplay.banditCaptured = param1.data.gameplayData[_loc2_].banditCaptured ? param1.data.gameplayData[_loc2_].banditCaptured : 0;
            countryData[_loc2_].gameplay.villainCaptured = param1.data.gameplayData[_loc2_].villainCaptured ? param1.data.gameplayData[_loc2_].villainCaptured : 0;
            countryData[_loc2_].gameplay.missionActive = param1.data.gameplayData[_loc2_].mission;
            countryData[_loc2_].gameplay.specialVisitorAlreadyVisit = new Array();
            countryData[_loc2_].gameplay.crime = param1.data.gameplayData[_loc2_].crime ? param1.data.gameplayData[_loc2_].crime : 0;
            countryData[_loc2_].gameplay.missionVar = param1.data.gameplayData[_loc2_].missionVar ? param1.data.gameplayData[_loc2_].missionVar : 0;
            countryData[_loc2_].gameplay.loadMaxVisitor();
         }
         tGameHour = param1.data.gameHour;
         tGameMinute = param1.data.gameMinute;
      }
      
      public function loadSpecialVisitorData(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         for(_loc2_ in param1.data.gameplayData)
         {
            if(param1.data.gameplayData[_loc2_].specialVisitorAlreadyVisit != null)
            {
               for(_loc3_ in param1.data.gameplayData[_loc2_].specialVisitorAlreadyVisit)
               {
                  _loc4_ = param1.data.gameplayData[_loc2_].specialVisitorAlreadyVisit[_loc3_];
                  countryData[_loc2_].gameplay.specialVisitorAlreadyVisit.push(VisitorList.getSpecialVisitorType(_loc4_));
               }
            }
         }
      }
      
      public function loadExtraUpgrade(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         for(_loc2_ in param1.data.gameplayData)
         {
            for(_loc3_ in param1.data.gameplayData[_loc2_].upgradeData)
            {
               _loc4_ = param1.data.gameplayData[_loc2_].upgradeData[_loc3_];
               countryData[_loc2_].gameplay.upgradePurchaseList.push(UpgradeList.getUpgradeByName(_loc4_));
            }
         }
      }
      
      public function loadFloorData(param1:*) : void
      {
         var i:* = undefined;
         var j:* = undefined;
         var temp:* = undefined;
         var newClip:* = undefined;
         var conIndex:* = undefined;
         var so:* = param1;
         for(i in so.data.gameplayData)
         {
            for(j in so.data.gameplayData[i].floorData)
            {
               temp = so.data.gameplayData[i].floorData[j];
               countryData[i].gameplay.addFloor(temp.pos.x,temp.pos.y,temp.floorWidth);
            }
            for(j in so.data.gameplayData[i].basementData)
            {
               temp = so.data.gameplayData[i].basementData[j];
               newClip = new Floor();
               newClip.x = temp.pos.x;
               newClip.y = temp.pos.y;
               newClip.setWidth(temp.floorWidth);
               with(countryData[i].gameplay)
               {
                  
                  containerBasement.addChild(newClip);
                  basementList.push(newClip);
                  if(j == 0)
                  {
                     conIndex = getChildIndex(containerVisitor[0]);
                  }
                  else
                  {
                     conIndex = getChildIndex(containerBVisitor[j - 1]);
                  }
                  containerBVisitor.push(new MovieClip());
                  addChildAt(containerBVisitor[containerBVisitor.length - 1],conIndex + 1);
                  containerBEscalator.push(new MovieClip());
                  addChildAt(containerBEscalator[containerBEscalator.length - 1],conIndex + 1);
               }
            }
         }
      }
      
      public function loadBoothData(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         for(_loc2_ in param1.data.gameplayData)
         {
            for(_loc3_ in param1.data.gameplayData[_loc2_].boothData)
            {
               _loc4_ = param1.data.gameplayData[_loc2_].boothData[_loc3_];
               _loc5_ = BoothList.compareTypeByName(_loc4_.boothType);
               _loc6_ = new _loc5_();
               _loc6_.x = _loc4_.pos.x;
               _loc6_.y = _loc4_.pos.y;
               _loc6_.boothName = _loc4_.boothName;
               _loc6_.boothLevel = _loc4_.boothLevel;
               _loc6_.boothBroken = _loc4_.broken;
               _loc6_.boothOpen = countryData[_loc2_].gameplay.gameHour >= DefaultSetting.HOUR_OPEN && countryData[_loc2_].gameplay.gameHour < DefaultSetting.HOUR_CLOSE;
               _loc6_.name = _loc4_.idName;
               _loc6_.revenue = _loc4_.revenue;
               _loc6_.visitorVisit = _loc4_.visitorVisit;
                if(_loc4_.priceModifier != undefined && _loc4_.priceModifier != null)
                {
                   _loc6_.priceModifier = _loc4_.priceModifier;
                }
               if(_loc4_.floorPos in countryData[_loc2_].gameplay.floorList)
               {
                  _loc6_.onFloor = countryData[_loc2_].gameplay.floorList[_loc4_.floorPos];
               }
               else
               {
                  _loc6_.onFloor = null;
               }
               _loc6_.world = countryData[_loc2_].gameplay;
               _loc7_ = [];
               _loc8_ = 0;
               while(_loc8_ < countryData[_loc2_].gameplay.emptyList.length)
               {
                  _loc9_ = countryData[_loc2_].gameplay.emptyList[_loc8_];
                  if(_loc9_.y == _loc6_.y)
                  {
                     if(_loc9_.x >= _loc6_.x - _loc6_.colArea.width / 2 && _loc9_.x <= _loc6_.x + _loc6_.colArea.width / 2)
                     {
                        _loc7_.push(_loc9_);
                     }
                  }
                  _loc8_++;
               }
               removeEmptyList(_loc7_,countryData[_loc2_].gameplay.emptyList);
               countryData[_loc2_].gameplay.containerBooth.addChild(_loc6_);
               countryData[_loc2_].gameplay.boothList.push(_loc6_);
            }
         }
      }
      
      public function removeEmptyList(param1:Array, param2:Array) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         while(param1.length > 0)
         {
            _loc3_ = param1.shift();
            _loc4_ = param2.indexOf(_loc3_);
            if(_loc4_ >= 0)
            {
               param2.splice(_loc4_,1);
            }
            if(_loc3_.parent != null)
            {
               _loc3_.parent.removeChild(_loc3_);
            }
         }
      }
      
      public function loadFacilityData(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         for(_loc2_ in param1.data.gameplayData)
         {
            for(_loc3_ in param1.data.gameplayData[_loc2_].facilityData)
            {
               _loc4_ = param1.data.gameplayData[_loc2_].facilityData[_loc3_];
               _loc5_ = BoothList.compareTypeByName(_loc4_.boothType);
               if(_loc5_ == FacilityElevator)
               {
                  _loc6_ = loadElevator(param1.data.gameplayData[_loc2_].facilityData[_loc3_],_loc2_);
               }
               else if(_loc5_ == FacilityEscalator)
               {
                  _loc6_ = loadEscalator(param1.data.gameplayData[_loc2_].facilityData[_loc3_],_loc2_);
               }
               else if(_loc5_ == FacilityParkingLot)
               {
                  _loc6_ = loadParkingLot(param1.data.gameplayData[_loc2_].facilityData[_loc3_],_loc2_);
               }
               else if(_loc5_ == FacilitySubway)
               {
                  _loc6_ = loadSubway(param1.data.gameplayData[_loc2_].facilityData[_loc3_],_loc2_);
               }
               else
               {
                  _loc6_ = new _loc5_();
                  _loc6_.x = _loc4_.pos.x;
                  _loc6_.y = _loc4_.pos.y;
                  _loc6_.boothLevel = _loc4_.boothLevel;
                  _loc6_.boothBroken = _loc4_.broken;
                  if(_loc4_.floorPos in countryData[_loc2_].gameplay.floorList)
                  {
                     _loc6_.onFloor = countryData[_loc2_].gameplay.floorList[_loc4_.floorPos];
                  }
                  else
                  {
                     _loc6_.onFloor = null;
                  }
                  _loc7_ = [];
                  _loc8_ = 0;
                  while(_loc8_ < countryData[_loc2_].gameplay.emptyList.length)
                  {
                     _loc9_ = countryData[_loc2_].gameplay.emptyList[_loc8_];
                     if(_loc9_.y == _loc6_.y)
                     {
                        if(_loc6_.colArea)
                        {
                           if(_loc9_.x >= _loc6_.x - _loc6_.colArea.width / 2 && _loc9_.x <= _loc6_.x + _loc6_.colArea.width / 2)
                           {
                              _loc7_.push(_loc9_);
                           }
                        }
                        else if(_loc9_.x >= _loc6_.x - _loc6_.width / 2 && _loc9_.x <= _loc6_.x + _loc6_.width / 2)
                        {
                           _loc7_.push(_loc9_);
                        }
                     }
                     _loc8_++;
                  }
                  removeEmptyList(_loc7_,countryData[_loc2_].gameplay.emptyList);
                  if(_loc5_ == FacilityRestroom)
                  {
                     countryData[_loc2_].gameplay.restroomList.push(_loc6_);
                  }
                  else if(_loc5_ == FacilityATM)
                  {
                     countryData[_loc2_].gameplay.atmList.push(_loc6_);
                  }
                  else if(_loc5_ == FacilityTerrace)
                  {
                     countryData[_loc2_].gameplay.terraceList.push(_loc6_);
                  }
               }
               if(_loc6_ != null)
               {
                  _loc6_.world = countryData[_loc2_].gameplay;
                  if(!(_loc6_ is FacilityEscalator))
                  {
                     countryData[_loc2_].gameplay.containerBooth.addChild(_loc6_);
                  }
                  countryData[_loc2_].gameplay.facilityList.push(_loc6_);
               }
            }
         }
      }
      
      public function loadHallData(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         for(_loc2_ in param1.data.gameplayData)
         {
            if(param1.data.gameplayData[_loc2_].hallData != null)
            {
               _loc3_ = param1.data.gameplayData[_loc2_].hallData;
               _loc4_ = new Hall();
               _loc4_.x = _loc3_.pos.x;
               _loc4_.y = _loc3_.pos.y;
               _loc4_.boothLevel = _loc3_.boothLevel;
               _loc4_.currentEvent = _loc3_.currentEvent;
               _loc4_.dayEventLeft = _loc3_.dayEventLeft;
               _loc4_.dayPassEvent = _loc3_.dayPassEvent ? _loc3_.dayPassEvent : 0;
               _loc4_.stillBooking = _loc3_.stillBooking;
               _loc4_.boothOpen = _loc4_.currentEvent != "none" && !_loc4_.stillBooking && (countryData[_loc2_].gameplay.gameHour >= 12 && countryData[_loc2_].gameplay.gameHour < 19);
               _loc4_.revenue = _loc3_.revenue;
               _loc4_.visitorVisit = _loc3_.visitorVisit;
               _loc4_.addEventCost = _loc3_.addEventCost;
               if(_loc3_.floorPos in countryData[_loc2_].gameplay.floorList)
               {
                  _loc4_.onFloor = countryData[_loc2_].gameplay.floorList[_loc3_.floorPos];
               }
               else
               {
                  _loc4_.onFloor = null;
               }
               _loc4_.world = countryData[_loc2_].gameplay;
               _loc5_ = [];
               _loc6_ = 0;
               while(_loc6_ < countryData[_loc2_].gameplay.emptyList.length)
               {
                  _loc7_ = countryData[_loc2_].gameplay.emptyList[_loc6_];
                  if(_loc7_.y == _loc4_.y)
                  {
                     if(_loc7_.x >= _loc4_.x - _loc4_.hallColArea.width / 2 && _loc7_.x <= _loc4_.x + _loc4_.hallColArea.width / 2)
                     {
                        _loc5_.push(_loc7_);
                     }
                  }
                  _loc6_++;
               }
               removeEmptyList(_loc5_,countryData[_loc2_].gameplay.emptyList);
               countryData[_loc2_].gameplay.containerBooth.addChild(_loc4_);
               countryData[_loc2_].gameplay.hall = _loc4_;
            }
         }
      }
      
      public function loadElevator(param1:Object, param2:String) : MovieClip
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc3_:* = new FacilityElevator();
         _loc3_.InitFromLoad();
         _loc3_.elevatorBody.parent.removeChild(_loc3_.elevatorBody);
         _loc3_.x = param1.pos.x;
         _loc3_.y = param1.pos.y;
         _loc3_.boothLevel = param1.boothLevel;
         var _loc4_:* = 0;
         while(_loc4_ < param1.room.length)
         {
            _loc5_ = new ElevatorBody();
            _loc5_.gotoAndStop(_loc3_.boothLevel);
            _loc5_.x = param1.room[_loc4_].x;
            _loc5_.y = param1.room[_loc4_].y;
            _loc3_.roomList.push(_loc5_);
            _loc3_.waitingList.push(new Array());
            _loc3_.addChild(_loc5_);
            _loc6_ = [];
            _loc7_ = 0;
            while(_loc7_ < countryData[param2].gameplay.emptyList.length)
            {
               _loc8_ = countryData[param2].gameplay.emptyList[_loc7_];
               if(_loc8_.y == _loc3_.y + _loc5_.y)
               {
                  if(_loc8_.x >= _loc3_.x + (_loc5_.x - _loc5_.width / 2) && _loc8_.x <= _loc3_.x + (_loc5_.x + _loc5_.width / 2))
                  {
                     _loc6_.push(_loc8_);
                  }
               }
               _loc7_++;
            }
            removeEmptyList(_loc6_,countryData[param2].gameplay.emptyList);
            _loc4_++;
         }
         _loc3_.elevatorWire.y = _loc3_.roomList[0].y;
         _loc3_.elevatorWire.height = _loc3_.height;
         countryData[param2].gameplay.elevatorList.push(_loc3_);
         return _loc3_;
      }
      
      public function loadParkingLot(param1:Object, param2:String) : MovieClip
      {
         var _loc3_:* = BoothList.compareTypeByName(param1.boothType);
         var _loc4_:* = new _loc3_();
         _loc4_.x = param1.pos.x;
         _loc4_.y = param1.pos.y;
         _loc4_.boothLevel = param1.boothLevel ? param1.boothLevel : 1;
         if(param1.floorPos in countryData[param2].gameplay.basementList)
         {
            _loc4_.onFloor = countryData[param2].gameplay.basementList[param1.floorPos];
         }
         else
         {
            _loc4_.onFloor = null;
         }
         countryData[param2].gameplay.parkingList.push(_loc4_);
         return _loc4_;
      }
      
      public function loadSubway(param1:Object, param2:String) : MovieClip
      {
         var _loc3_:* = BoothList.compareTypeByName(param1.boothType);
         var _loc4_:* = new _loc3_();
         _loc4_.x = param1.pos.x;
         _loc4_.y = param1.pos.y;
         if(param1.floorPos in countryData[param2].gameplay.basementList)
         {
            _loc4_.onFloor = countryData[param2].gameplay.basementList[param1.floorPos];
         }
         else
         {
            _loc4_.onFloor = null;
         }
         countryData[param2].gameplay.subwayList.push(_loc4_);
         return _loc4_;
      }
      
      public function loadEscalator(param1:Object, param2:String) : MovieClip
      {
         var _loc3_:* = new FacilityEscalator();
         _loc3_.x = param1.pos.x;
         _loc3_.y = param1.pos.y;
         _loc3_.scaleX = param1.dirrection;
         _loc3_.boothLevel = param1.boothLevel;
         countryData[param2].gameplay.escalatorList.push(_loc3_);
         var _loc4_:* = param1.parentContainer;
         if(_loc4_ >= 0)
         {
            if(_loc4_ in countryData[param2].gameplay.containerEscalator)
            {
               countryData[param2].gameplay.containerEscalator[_loc4_].addChild(_loc3_);
            }
         }
         else
         {
            _loc4_ = Math.abs(_loc4_) - 1;
            if(_loc4_ in countryData[param2].gameplay.containerBEscalator)
            {
               countryData[param2].gameplay.containerBEscalator[_loc4_].addChild(_loc3_);
            }
         }
         return _loc3_;
      }
      
      public function loadPillarData(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         for(_loc2_ in param1.data.gameplayData)
         {
            Utility.clearArray(countryData[_loc2_].gameplay.pillarList);
            while(countryData[_loc2_].gameplay.containerPillar.numChildren > 0)
            {
               countryData[_loc2_].gameplay.containerPillar.removeChildAt(0);
            }
            for(_loc3_ in param1.data.gameplayData[_loc2_].pillarData)
            {
               _loc4_ = param1.data.gameplayData[_loc2_].pillarData[_loc3_];
               countryData[_loc2_].gameplay.addPillar(_loc4_.pos.x,_loc4_.pos.y);
            }
         }
      }
      
      public function loadStaffData(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         for(_loc2_ in param1.data.gameplayData)
         {
            for(_loc3_ in param1.data.gameplayData[_loc2_].staffData)
            {
               _loc4_ = param1.data.gameplayData[_loc2_].staffData[_loc3_];
               _loc5_ = VisitorList.compareTypeByName(_loc4_.staffType);
               _loc6_ = new _loc5_();
               _loc6_.world = countryData[_loc2_].gameplay;
               _loc6_.employeeLevel = _loc4_.employeeLevel;
               _loc6_.workArea = _loc4_.workArea;
               _loc6_.startWorkTime = _loc4_.startWorkTime;
               _loc6_.finishWorkTime = _loc4_.finishWorkTime;
               _loc6_.experience = _loc4_.exp;
               _loc6_.recoveryStamina = _loc4_.recoverySta;
               _loc6_.stamina = _loc4_.stamina;
               _loc6_.paid = _loc4_.paid;
               if(_loc6_ is CrewJanitor)
               {
                  countryData[_loc2_].gameplay.janitorList.push(_loc6_);
               }
               else if(_loc6_ is CrewElectrician)
               {
                  countryData[_loc2_].gameplay.electricianList.push(_loc6_);
               }
               else if(_loc6_ is CrewSecurity)
               {
                  countryData[_loc2_].gameplay.securityList.push(_loc6_);
               }
               else if(_loc6_ is CrewEntertainer)
               {
                  _loc6_.model = _loc4_.model;
                  countryData[_loc2_].gameplay.entertainerList.push(_loc6_);
               }
            }
         }
      }
      
      public function loadEmptySpace() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         for(_loc1_ in countryData)
         {
            _loc2_ = countryData[_loc1_].gameplay;
            Utility.clearArray(_loc2_.emptyList);
            while(_loc2_.containerEmpty.numChildren > 0)
            {
               _loc2_.containerEmpty.removeChildAt(0);
            }
            for(_loc3_ in _loc2_.floorList)
            {
               _loc4_ = _loc2_.floorList[_loc3_];
               _loc2_.createEmptySpace(_loc4_.x - _loc4_.width / 2,_loc4_.x + _loc4_.width / 2,_loc4_.y + _loc4_.height + 72);
            }
         }
      }
      
      public function loadCashData(param1:*) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         for(_loc2_ in countryData)
         {
            _loc3_ = countryData[_loc2_].gameplay;
            _loc4_ = param1.data.gameplayData[_loc2_].cashData;
            _loc3_.profit = 0;
            _loc3_.cash = _loc4_.cash;
            _loc3_.cashSpent = _loc4_.cashSpent;
            _loc3_.buildBoothReport = _loc4_.report.buildBooth;
            _loc3_.buildFacilityReport = _loc4_.report.buildFacility;
            _loc3_.upgradeReport = _loc4_.report.upgrade;
            _loc3_.hireReport = _loc4_.report.hire;
            _loc3_.extraReport = _loc4_.report.extra;
            _loc3_.transferInReport = _loc4_.report.transferIn;
            _loc3_.transferOutReport = _loc4_.report.transferOut;
            _loc3_.miscInReport = _loc4_.report.miscIn;
            _loc3_.miscOutReport = _loc4_.report.miscOut;
            _loc3_.lastBoothReport = new Array();
            _loc5_ = 0;
            while(_loc5_ < _loc4_.lastReport.booth.length)
            {
               _loc6_ = _loc4_.lastReport.booth[_loc5_];
               _loc3_.lastBoothReport.push({
                  "boothName":_loc6_.boothName,
                  "visit":_loc6_.visit,
                  "revenue":_loc6_.revenue
               });
               _loc3_.profit += _loc6_.revenue;
               _loc5_++;
            }
            _loc3_.lastBuildBoothReport = _loc4_.lastReport.buildBooth;
            _loc3_.profit -= _loc4_.lastReport.buildBooth;
            _loc3_.lastBuildFacilityReport = _loc4_.lastReport.buildFacility;
            _loc3_.profit -= _loc4_.lastReport.buildFacility;
            _loc3_.lastUpgradeReport = _loc4_.lastReport.upgrade;
            _loc3_.profit -= _loc4_.lastReport.upgrade;
            _loc3_.lastHireReport = _loc4_.lastReport.hire;
            _loc3_.profit -= _loc4_.lastReport.hire;
            _loc3_.lastStaffReport = new Array();
            _loc5_ = 0;
            while(_loc5_ < _loc4_.lastReport.staff.length)
            {
               _loc6_ = _loc4_.lastReport.staff[_loc5_];
               _loc3_.lastStaffReport.push({
                  "staffType":_loc6_.staffType,
                  "single":_loc6_.single,
                  "multi":_loc6_.multi,
                  "staffNumber":_loc6_.staffNumber,
                  "staffPaid":_loc6_.staffPaid
               });
               _loc3_.profit -= _loc6_.staffPaid;
               _loc5_++;
            }
            _loc3_.lastExtraReport = _loc4_.lastReport.extra;
            _loc3_.profit -= _loc4_.lastReport.extra;
            _loc3_.lastTransferInReport = _loc4_.lastReport.transferIn;
            _loc3_.profit += _loc4_.lastReport.transferIn;
            _loc3_.lastTransferOutReport = _loc4_.lastReport.transferOut;
            _loc3_.profit -= _loc4_.lastReport.transferOut;
            _loc3_.lastMiscInReport = _loc4_.lastReport.miscIn;
            _loc3_.profit += _loc4_.lastReport.miscIn;
            _loc3_.lastMiscOutReport = _loc4_.lastReport.miscOut;
            _loc3_.profit -= _loc4_.lastReport.miscOut;
            _loc3_.lastHallIsExist = _loc4_.lastReport.hallIsExist ? _loc4_.lastReport.hallIsExist : false;
            if(_loc3_.lastHallIsExist)
            {
               _loc3_.lastHallVisitorVisit = _loc4_.lastReport.hallVisitorVisit;
               _loc3_.lastHallRevenue = _loc4_.lastReport.hallRevenue;
               _loc3_.lastHallEventCost = _loc4_.lastReport.hallEventCost;
               _loc3_.profit += _loc4_.lastReport.hallRevenue ? _loc4_.lastReport.hallRevenue : 0;
               _loc3_.profit -= _loc4_.lastReport.hallEventCost ? _loc4_.lastReport.hllEventCost : 0;
            }
         }
      }
      
      public function resetData() : void
      {
         lastGameplay = null;
         countryData = new Array();
         cityUnlocked = new Array();
      }
      
      public function dataIsExist() : Boolean
      {
         var _loc2_:* = undefined;
         var _loc1_:* = false;
         if(autoSaveData.data.playerName)
         {
            _loc1_ = true;
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < saveData.length)
            {
               if(saveData[_loc2_].data.playerName)
               {
                  _loc1_ = true;
                  break;
               }
               _loc2_++;
            }
         }
         return _loc1_;
      }
      
      public function numberCountryData() : Number
      {
         var _loc4_:* = undefined;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc2_ < cityUnlocked.length)
         {
            _loc4_ = cityUnlocked[_loc2_];
            if(_loc4_ in countryData)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         var _loc3_:* = currentGameplay.main;
         if(!(_loc3_.country in countryData))
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function set bgmVolume(param1:Number) : void
      {
         _bgmVolume = param1;
         bgmTransform.volume = _bgmVolume * bgmEnvirontment;
      }
      
      public function get bgmVolume() : Number
      {
         return _bgmVolume;
      }
      
      public function set sfxVolume(param1:Number) : void
      {
         _sfxVolume = param1;
         dispatchEvent(new ShopGameEvent(ShopGameEvent.SFX_VOLUME_CHANGE));
      }
      
      public function get sfxVolume() : Number
      {
         return _sfxVolume;
      }
      
      public function playSound(param1:Class, param2:Number = 1) : void
      {
         sfx = new param1();
         sfxTransform.volume = sfxVolume * param2;
         sfx.play(0,0,sfxTransform);
      }
      
      public function playBGM() : void
      {
         if(bgm != null)
         {
            bgmChannel = bgm.play(0,0,bgmTransform);
         }
      }
      
      public function correctSoundChannel() : void
      {
         bgmTransform.volume = bgmEnvirontment * bgmVolume;
         bgmChannel.soundTransform = bgmTransform;
      }
      
      public function resetBGM() : void
      {
         bgmEnvirontment = 1;
         bgmChannel.stop();
         bgmTransform.volume = bgmEnvirontment * bgmVolume;
         bgm = null;
      }
      
      public function unlockAchievement(param1:String) : void
      {
         var _loc2_:* = AchievementList.getAchievementByName(param1);
         if(_loc2_ != null)
         {
            if(!achievementIsGain(_loc2_))
            {
               achievementGain.push(_loc2_);
            }
         }
         if(achievementNotice == null)
         {
            if(achievementGain.length > 0)
            {
               achievementNotice = achievementGain.shift();
               announceAchievement(achievementNotice.codeName);
            }
         }
      }
      
      public function announceAchievement(param1:String) : void
      {
         playSound(SFXAnounceAchievement);
         achievementData.data.completeAchievement.push(param1);
         achievementAnouncement.gotoAndStop(1);
         achievementAnouncement.pic.gotoAndStop(param1);
         achievementAnouncement.visible = true;
         achievementAnouncement.rotation = 0;
         achievementAnouncement.addEventListener(Event.ENTER_FRAME,checkCloseAchievement);
         TweenLite.from(achievementAnouncement,0.3,{
            "rotation":-90,
            "ease":Linear.easeNone,
            "onComplete":achievementAnouncement.play
         });
         dispatchEvent(new ShopGameEvent(ShopGameEvent.ACHIEVEMENT_UNLOCKED));
      }
      
      public function checkCloseAchievement(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.currentFrame >= _loc2_.totalFrames)
         {
            _loc2_.stop();
            _loc2_.removeEventListener(Event.ENTER_FRAME,checkCloseAchievement);
            TweenLite.to(_loc2_,0.3,{
               "rotation":-90,
               "delay":1.4,
               "ease":Linear.easeNone,
               "onComplete":checkNextAchievement
            });
         }
      }
      
      public function checkNextAchievement() : *
      {
         if(achievementGain.length > 0)
         {
            achievementNotice = achievementGain.shift();
            announceAchievement(achievementNotice.codeName);
         }
         else
         {
            achievementNotice = null;
         }
      }
      
      public function initAchievement() : void
      {
         var _loc2_:* = undefined;
         if(!achievementData.data.completeAchievement)
         {
            achievementData.data.completeAchievement = new Array();
         }
         var _loc1_:* = 0;
         while(_loc1_ < AchievementList.ACHIEVEMENT_DATA.length)
         {
            _loc2_ = AchievementList.ACHIEVEMENT_DATA[_loc1_];
            if(!achievementIsGain(_loc2_))
            {
               if(_loc2_.listenerType != "special")
               {
                  addEventListener(_loc2_.listenerType,getAchievementCondition);
               }
            }
            _loc1_++;
         }
      }
      
      public function getAchievementCondition(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = 0;
         while(_loc3_ < AchievementList.ACHIEVEMENT_DATA.length)
         {
            _loc4_ = AchievementList.ACHIEVEMENT_DATA[_loc3_];
            if(param1.type == _loc4_.listenerType)
            {
               if(!achievementIsGain(_loc4_))
               {
                  if(param1.type == VisitorEvent.BEGIN_TRANSFORM_TO_NORMAL)
                  {
                     trace(_loc4_.codeName);
                  }
                  if(AchievementList.checkAchievementGain(this,_loc4_))
                  {
                     unlockAchievement(_loc4_.codeName);
                  }
               }
            }
            _loc3_++;
         }
         if(!hasSameListenerAs(param1.type))
         {
            _loc2_.removeEventListener(param1.type,getAchievementCondition);
         }
      }
      
      public function hasSameListenerAs(param1:String) : Boolean
      {
         var _loc4_:* = undefined;
         var _loc2_:* = false;
         var _loc3_:* = 0;
         while(_loc3_ < AchievementList.ACHIEVEMENT_DATA.length)
         {
            _loc4_ = AchievementList.ACHIEVEMENT_DATA[_loc3_];
            if(!achievementIsGain(_loc4_))
            {
               if(_loc4_.listenerType == param1)
               {
                  _loc2_ = true;
                  break;
               }
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function achievementIsGain(param1:Object) : Boolean
      {
         return achievementData.data.completeAchievement.indexOf(param1.codeName) >= 0 || achievementGain.indexOf(param1) >= 0 || achievementNotice == param1;
      }
      
      public function getMaxLevelEmployeeNumber(param1:String = "all", param2:Number = 1) : Number
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc3_:* = 0;
         var _loc4_:* = new Array();
         _loc4_.push(currentGameplay.getEmployeeTypeByLevel(param1,3).length);
         var _loc5_:* = currentGameplay.main;
         for(_loc6_ in countryData)
         {
            if(_loc6_ != _loc5_.country)
            {
               if(_loc4_.length < param2)
               {
                  _loc4_.push(countryData[_loc6_].gameplay.getEmployeeTypeByLevel(param1,3).length);
               }
               else
               {
                  _loc7_ = Utility.getMinIndex(_loc4_);
                  if(_loc7_ >= 0)
                  {
                     _loc4_[_loc7_] = Math.max(_loc4_[_loc7_],countryData[_loc6_].gameplay.getEmployeeTypeByLevel(param1,3).length);
                  }
               }
            }
         }
         if(_loc4_.length < param2)
         {
            _loc3_ = 0;
         }
         else
         {
            _loc3_ = _loc4_[0];
            _loc6_ = 1;
            while(_loc6_ < _loc4_.length)
            {
               _loc3_ = Math.min(_loc3_,_loc4_[_loc6_]);
               _loc6_++;
            }
         }
         return _loc3_;
      }
      
      public function getNumberCompleteMission() : Number
      {
         var _loc3_:* = undefined;
         var _loc1_:* = 0;
         var _loc2_:* = currentGameplay.main;
         if(Boolean(MissionList.isAllMissionComplete(_loc2_.country,currentGameplay.missionActive)) || Boolean(MissionList.isLastMission(_loc2_.country,currentGameplay.missionActive)) && Boolean(_loc2_.missionIsSuccess))
         {
            _loc1_++;
         }
         for(_loc3_ in countryData)
         {
            if(_loc3_ != _loc2_.country)
            {
               if(MissionList.isAllMissionComplete(_loc3_,countryData[_loc3_].gameplay.missionActive))
               {
                  _loc1_++;
               }
            }
         }
         return _loc1_;
      }
      
      public function getSpecialVisitorAlreadyVisit() : uint
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = 0;
         var _loc2_:* = currentGameplay.main;
         var _loc3_:* = 0;
         while(_loc3_ < VisitorList.SPECIAL_VISITOR_LIST.length)
         {
            _loc4_ = VisitorList.SPECIAL_VISITOR_LIST[_loc3_];
            _loc5_ = false;
            if(currentGameplay.specialVisitorAlreadyVisit.indexOf(_loc4_) >= 0)
            {
               _loc5_ = true;
            }
            if(!_loc5_)
            {
               for(_loc6_ in countryData)
               {
                  if(_loc6_ != _loc2_.country)
                  {
                     if(countryData[_loc6_].gameplay.specialVisitorAlreadyVisit.indexOf(_loc4_) >= 0)
                     {
                        _loc5_ = true;
                        break;
                     }
                  }
               }
            }
            if(_loc5_)
            {
               _loc1_++;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getLowestVillainCaptured() : Number
      {
         var _loc4_:* = undefined;
         var _loc1_:* = 0;
         _loc1_ = currentGameplay.totalVillainCaptured;
         var _loc2_:* = 1;
         var _loc3_:* = currentGameplay.main;
         for(_loc4_ in countryData)
         {
            if(_loc4_ != _loc3_.country)
            {
               _loc1_ = Math.min(_loc1_,countryData[_loc4_].gameplay.totalVillainCaptured);
               _loc2_++;
            }
         }
         if(_loc2_ < 5)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function getLowestCash() : Number
      {
         var _loc4_:* = undefined;
         var _loc1_:* = 0;
         _loc1_ = currentGameplay.cash;
         var _loc2_:* = 1;
         var _loc3_:* = currentGameplay.main;
         for(_loc4_ in countryData)
         {
            if(_loc4_ != _loc3_.country)
            {
               _loc1_ = Math.min(_loc1_,countryData[_loc4_].gameplay.cash);
               _loc2_++;
            }
         }
         if(_loc2_ < 5)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function getKindOfFoodCenter() : Number
      {
         var _loc3_:* = undefined;
         var _loc1_:* = new Array();
         var _loc2_:* = 0;
         while(_loc2_ < currentGameplay.boothList.length)
         {
            _loc3_ = currentGameplay.boothList[_loc2_];
            if(BoothList.FOOD_CENTER_LIST.indexOf(Utility.getClass(_loc3_)) >= 0)
            {
               if(_loc1_.indexOf(Utility.getClass(_loc3_)) < 0)
               {
                  _loc1_.push(Utility.getClass(_loc3_));
               }
            }
            _loc2_++;
         }
         return _loc1_.length;
      }
      
      public function secretAchievementComplete() : Boolean
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = cityUnlocked.length >= 5;
         if(_loc1_)
         {
            if(currentGameplay.specialVisitorAlreadyVisit.indexOf(VisitorAlnord) < 0)
            {
               _loc1_ = false;
            }
            _loc2_ = currentGameplay.main;
            if(_loc1_)
            {
               for(_loc3_ in countryData)
               {
                  if(_loc3_ != _loc2_.country)
                  {
                     if(countryData[_loc3_].gameplay.specialVisitorAlreadyVisit.indexOf(VisitorAlnord) < 0)
                     {
                        _loc1_ = false;
                        break;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function addNewTips(param1:String) : void
      {
         if(!tipsIsExist(param1))
         {
            newTips.push(param1);
            playSound(SFXNewTips);
         }
      }
      
      public function tipsIsExist(param1:String) : Boolean
      {
         return tipsGain.indexOf(param1) >= 0 || newTips.indexOf(param1) >= 0;
      }
      
      public function linkToLG(param1:Event) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.littlegiantworld.com");
         navigateToURL(_loc2_,"_blank");
      }
      
      public function linkToGamesfree(param1:Event) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.gamesfree.com");
         navigateToURL(_loc2_,"_blank");
      }
      
      internal function frame1() : *
      {
         countryData = new Array();
         cityUnlocked = new Array();
         tutorialPass = new Array();
         saveData = new Array(3);
         achievementGain = new Array();
         transferCountdown = 0;
         centerPoint = new Point(globalMask.x + globalMask.width / 2,globalMask.y + globalMask.height / 2);
         upgradeTime = 0;
         tipsGain = new Array();
         newTips = new Array();
         tGameHour = null;
         tGameMinute = null;
         theRoot = root;
         stop();
         autoSaveData = SharedObject.getLocal("SE2_AutoSave");
         i = 0;
         while(i < saveData.length)
         {
            saveData[i] = SharedObject.getLocal("SE2_Save" + i);
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
         this.tabChildren = false;
         TweenPlugin.activate([TintPlugin]);
         achievementData = SharedObject.getLocal("SE2_Achievement");
         initAchievement();
         achievementAnouncement.visible = false;
         playerName = "PLAYER";
         bgmTransform = new SoundTransform();
         bgmChannel = new SoundChannel();
         bgmEnvirontment = 1;
         sfxTransform = new SoundTransform();
         sfxChannel = new SoundChannel();
         lastGameplay = null;
         tutorialActive = "";
         tutorialTime = 0;
         dayPass = 1;
         stage.quality = DefaultSetting.QUALITY;
         bgmVolume = DefaultSetting.VOLUME;
         sfxVolume = DefaultSetting.VOLUME;
         tutorialShown = DefaultSetting.TUTORIAL_SHOWN;
         cameraShown = DefaultSetting.CAMERA_SHOWN;
         addEventListener(ShopFrameEvent.ENTER_SOME_FRAME,checkFrame);
         addEventListener(Event.ENTER_FRAME,countDownTutorial);
         nextFrame();
      }
      
      internal function frame2() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame3() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame4() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
   }
}