package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import Instance.ui.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   
   public class Visitor extends HumanObject
   {
      
      protected var _visiting:Boolean;
      
      protected var _gender:Boolean;
      
      internal var visitTime:int;
      
      internal var supermarketCashier:Boolean;
      
      internal var takeMoney:Boolean;
      
      internal var takeMoneyProgress:Boolean;
      
      internal var takeMoneyDelay:Number;
      
      internal var changeCommandChance:Number;
      
      internal var searchDestinationCounter:Number;
      
      internal var lastBrokenBoothReport:MovieClip;
      
      internal var lastFullBoothReport:MovieClip;
      
      internal var lastFullRestRoom:MovieClip;
      
      internal var _restRoomPercentage:Number;
      
      internal var restRoomIncrementChance:Number;
      
      internal var _restRoomTarget:MovieClip;
      
      internal var restRoomUsed:Boolean;
      
      internal var dirty:Number;
      
      internal var dirtyLevel:Number;
      
      internal var dance:Boolean;
      
      internal var _statification:int;
      
      internal var itemBoughtPriceList:Array = new Array();
      
      internal var itemBoughtNumberList:Array = new Array();
      
      internal var boughtPriceTotal:Number;
      
      internal var visitedHall:Boolean;
      
      internal var visitTreshold:Number;
      
      internal var justVisit:Boolean;
      
      protected var delayToThrowTrashAgain:int;
      
      protected var _bodyPerimeter:MovieClip;
      
      protected var _friendList:Array = new Array();
      
      protected var _meetFriend:MovieClip;
      
      protected var _currentCash:Number;
      
      protected var _lowerCashTreshold:Number;

       protected var _consumerProfile:int;  // 0=Familia, 1=Trabalhador, 2=Turista, 3=Luxo
      
      protected var _initialCash:Number;
      
      protected var _favoriteList:Array = new Array();
      
      protected var _transportProblem:Number;
      
      protected var _mayHaveCar:Boolean;
      
      protected var _visitorName:String;
      
      protected var _visitorComment:String;
      
      protected var _specialVisitorFans:Array = new Array();
      
      protected var fansDialog:Object;
      
      internal var cashTarget:Number;
      
      internal var supermarketQueue:Array;
      
      internal var searchATMChance:Number;
      
      internal var takeMoneySymbol:MovieClip;
      
      internal var entertainerOnView:MovieClip;
      
      internal var terraceConv:Array = new Array();
      
      internal var lastTerrace:MovieClip;
      
      public function Visitor()
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         super();
         stop();
         _speed = 2;
         _runModifier = 2;
         _destinationTargetList = new Array();
         _mood = 50;
         _visiting = false;
         _gender = VisitorList.compareGenderByType(Utility.getClass(this));
         if(this as VisitorSpecial)
         {
            _visitorName = VisitorList.getSpecialVisitorName(Utility.getClass(this));
         }
         else
         {
            if(gender)
            {
               _visitorName = GenerateName.getNameMale();
            }
            else
            {
               _visitorName = GenerateName.getNameFemale();
            }
            for(_loc2_ in VisitorList.VISITOR_ORIGIN_TYPE)
            {
               if(!(this is VisitorBussinessman))
               {
                  if(VisitorList.VISITOR_ORIGIN_TYPE[_loc2_].indexOf(Utility.getClass(this)) >= 0)
                  {
                     if(gender)
                     {
                        _visitorName = GenerateName.getNameMale(_loc2_);
                     }
                     else
                     {
                        _visitorName = GenerateName.getNameFemale(_loc2_);
                     }
                     break;
                  }
               }
            }
         }
         _meetFriend = null;
         justVisit = true;
         dance = false;
         visitedHall = false;
         dirty = Math.random() * 3 + 1;
         dirtyLevel = 2;
         visitTime = 30;
         supermarketCashier = false;
         takeMoney = false;
         takeMoneyProgress = false;
         takeMoneyDelay = 0;
         changeCommandChance = 30;
         searchDestinationCounter = 100;
         _restRoomPercentage = 0;
         _currentCash = Math.floor(Math.random() * 80 + 20) * 10;
         _lowerCashTreshold = 10;

          _consumerProfile = Math.floor(Math.random() * 4);  // 0=Familia, 1=Trabalhador, 2=Turista, 3=Luxo


          // Apply consumer profile (9.1) - adjust budget, visit time and needs
          // Profile 0 = Familia: budget 30-60, visit time 45 min, needs [0,2]
          // Profile 1 = Trabalhador: budget 10-40, visit time 20 min, needs [1]
          // Profile 2 = Turista: budget 40-100, visit time 60 min, needs [0,1,2]
          // Profile 3 = Luxo: budget 80-200, visit time 35 min, needs [2]
          var _prof:Object = FavoriteList.CONSUMER_PROFILE_LIST[_consumerProfile];
          if (_prof) {
             // Adjust budget within profile range
             _currentCash = Math.floor(Math.random() * (_prof.BUDGET_MAX - _prof.BUDGET_MIN + 1)) + _prof.BUDGET_MIN;
             // Adjust visit time
             visitTime = _prof.VISIT_TIME;
          } else {
             // Fallback to original values
             _currentCash = Math.floor(Math.random() * 80 + 20) * 10;
             visitTime = 30;
          }


         _transportProblem = 0;
         takeMoneySymbol = null;
         searchATMChance = 0;
         supermarketQueue = new Array();
         restRoomIncrementChance = 5;
         _restRoomTarget = null;
         _mayHaveCar = false;
         _visitorComment = "";
         fansDialog = null;
         restRoomUsed = false;
         entertainerOnView = null;
         theBody = getChildByName("hitBody");
         _loc1_ = getChildByName("body");
         if(_loc1_ != null)
         {
            _bodyPerimeter = new MovieClip();
            _bodyPerimeter.graphics.clear();
            _bodyPerimeter.graphics.beginFill(16777215);
            _bodyPerimeter.graphics.drawRect(-(_loc1_.width / 2),-_loc1_.height,_loc1_.width + 20,_loc1_.height);
            _bodyPerimeter.graphics.endFill();
            _bodyPerimeter.visible = false;
            addChildAt(_bodyPerimeter,0);
         }
         addEventListener(Event.ENTER_FRAME,WalkingCheck);
         addEventListener(VisitorEvent.OUT_ELEVATOR,CheckRestroomDestination);
         addEventListener(VisitorEvent.OUT_ESCALATOR,CheckRestroomDestination);
      }
      
      protected function setFavoriteList() : void
      {
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = _loc1_.main;
         var _loc3_:* = new Array();
         var _loc4_:* = 0;
         while(_loc4_ < 10)
         {
            _loc9_ = FavoriteList.getRandomFavorite(this);


             // Apply consumer profile preference (9.1) - bias toward profile-compatible favorites
             if (this._consumerProfile >= 0 && this._consumerProfile < 4) {
                var _prof:Object = FavoriteList.CONSUMER_PROFILE_LIST[this._consumerProfile];
                if (_prof) {
                   var _prefs:Array = _prof.PREFERENCES;
                   // 30% chance to re-roll if favorite not in profile preferences
                   if (_prefs && Calculate.chance(30) && _prefs.indexOf(_loc9_) == -1) {
                      // Will re-roll on next iteration; set to null to skip this favorite
                      _loc9_ = null;
                   }
                }
             }

            if(_loc2_.boothAvailable.indexOf(_loc9_) >= 0)
            {
               _loc3_.push(_loc9_);
            }
            else
            {
               _loc3_.push(null);
            }
            _loc4_++;
         }
         _loc3_.sort();
         var _loc5_:Array = new Array();
         var _loc6_:* = -1;
         while(_loc3_.length > 0)
         {
            _loc10_ = _loc3_.shift();
            if(_loc6_ < 0 || Boolean(_loc5_[_loc6_].indexOf(_loc10_)))
            {
               _loc6_++;
               _loc5_[_loc6_] = new Array();
            }
            _loc5_[_loc6_].push(_loc10_);
         }
         _loc5_.sortOn("length",Array.NUMERIC | Array.DESCENDING);
         var _loc7_:* = new Array();
         var _loc8_:* = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(_loc5_[_loc4_].indexOf(null) < 0)
            {
               if(_loc8_ < 5)
               {
                  _favoriteList = _favoriteList.concat(_loc5_[_loc4_]);
                  _loc8_++;
               }
               else
               {
                  _loc11_ = 0;
                  while(_loc11_ < _loc5_[_loc4_].length)
                  {
                     _loc7_.push(null);
                     _loc11_++;
                  }
               }
            }
            else
            {
               _loc7_ = _loc7_.concat(_loc5_[_loc4_]);
            }
            _loc4_++;
         }
         _favoriteList = _favoriteList.concat(_loc7_);
         setSpecialVisitorFans();
      }
      
      internal function setSpecialVisitorFans() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:* = 40;
         while(Calculate.chance(_loc1_) && _specialVisitorFans.length < 3)
         {
            _loc2_ = VisitorList.getFansOf(this);
            if(_loc2_ != null)
            {
               _specialVisitorFans.push(_loc2_);
            }
            _loc1_ -= 10;
         }
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc3_:* = undefined;
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         var _loc2_:* = _world;
         setFavoriteList();
         initDestinationList();
         searchDestination();
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         addFriend();
         lastMood = _mood;
         _statification = _mood >= 80 ? 3 : (_mood >= 50 ? 2 : (_mood >= 20 ? 1 : 0));
         if(_loc2_.checkUpgradeByName("Special Trolley"))
         {
            _currentCash = Math.round(_currentCash * 1.75);
         }
         if(_mayHaveCar)
         {
            _loc3_ = countParkingLot();
            if(Calculate.chance(_loc3_))
            {
               _loc2_.createCar(this);
            }
            if(_car != null)
            {
               _currentCash = Math.round(_currentCash * 1.5);
               _car.addEventListener(VisitorEvent.CAR_LOST,iLostMyCar);
            }
         }
         _currentCash = Math.round(_currentCash * (1 + _loc2_.popularity / 150));
         _initialCash = _currentCash;
         addEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         addEventListener(VisitorEvent.ON_OUT_WORLD,updateNextDayPopularity);
         addEventListener(VisitorEvent.EXIT_BOOTH,exitBoothCheck);
         addEventListener(VisitorEvent.EXIT_BOOTH,enterBoothCheck);
         addEventListener(VisitorEvent.MOOD_UPDATE,checkMood);
         addEventListener(MouseEvent.CLICK,VisitorOnClick);
         _loc2_.main.addEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
         _visitorComment = ConversationList.getSingleConversation(this,ConversationList.getConversationDestinationArray(this));
      }
      
      internal function gameplayRemoved(param1:Event) : void
      {
         var _loc2_:* = _world;
         removeEventListener(Event.ENTER_FRAME,WalkingCheck);
         removeEventListener(VisitorEvent.OUT_ELEVATOR,CheckRestroomDestination);
         removeEventListener(VisitorEvent.OUT_ESCALATOR,CheckRestroomDestination);
         removeEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         removeEventListener(VisitorEvent.ON_OUT_WORLD,updateNextDayPopularity);
         removeEventListener(VisitorEvent.EXIT_BOOTH,exitBoothCheck);
         removeEventListener(VisitorEvent.EXIT_BOOTH,enterBoothCheck);
         removeEventListener(VisitorEvent.MOOD_UPDATE,checkMood);
         removeEventListener(MouseEvent.CLICK,VisitorOnClick);
         _loc2_.main.removeEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
         addEventListener(Event.ADDED_TO_STAGE,initAgain);
      }
      
      internal function initAgain(param1:Event) : void
      {
         var _loc2_:* = _world;
         addEventListener(Event.ENTER_FRAME,WalkingCheck);
         addEventListener(VisitorEvent.OUT_ELEVATOR,CheckRestroomDestination);
         addEventListener(VisitorEvent.OUT_ESCALATOR,CheckRestroomDestination);
         addEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         addEventListener(VisitorEvent.ON_OUT_WORLD,updateNextDayPopularity);
         addEventListener(VisitorEvent.EXIT_BOOTH,exitBoothCheck);
         addEventListener(VisitorEvent.EXIT_BOOTH,enterBoothCheck);
         addEventListener(VisitorEvent.MOOD_UPDATE,checkMood);
         addEventListener(MouseEvent.CLICK,VisitorOnClick);
         _loc2_.main.addEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
         removeEventListener(Event.ADDED_TO_STAGE,initAgain);
      }
      
      internal function initMain(param1:Event) : void
      {
         setFavoriteList();
         param1.currentTarget.removeEventListener(Event.ADDED_TO_STAGE,initMain);
      }
      
      internal function iLostMyCar(param1:Event) : void
      {
         _car = null;
      }
      
      internal function countParkingLot() : Number
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         while(_loc3_ < _loc1_.parkingList.length)
         {
            _loc4_ = _loc1_.parkingList[_loc3_];
            _loc5_ = 0;
            while(_loc5_ < _loc4_.carQueue.length)
            {
               _loc2_ += _loc4_.carQueue[_loc5_] == null ? 1.5 : 0;
               _loc5_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      protected function VisitorOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = _world;
         if(_loc2_.buildSymbol == null && _loc2_.hireSymbol == null)
         {
            dispatchEvent(new VisitorEvent(VisitorEvent.VISITOR_CLICK));
         }
      }
      
      protected function updateNextDayPopularity(param1:VisitorEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(!justVisit)
         {
            _loc2_ = _world;
            _loc3_ = (this.mood - 50) / 50 * 2.25;
            _loc4_ = _loc3_ * 0.1;
            if(_loc2_.checkUpgradeByName("Boardcast"))
            {
               if(_loc3_ >= 0)
               {
                  _loc3_ *= 1.2;
               }
            }
            if(_loc2_.haveSpecialVisitorOf(VisitorLadyGogo))
            {
               if(_loc3_ >= 0)
               {
                  _loc3_ *= 1.5;
               }
            }
            if(_loc2_.haveSpecialVisitorOf(VisitorKezya))
            {
               if(_loc3_ >= 0)
               {
                  _loc3_ *= 1.3;
               }
            }
            _loc2_.visitorPopularity += _loc3_ + (Math.random() * _loc4_ - 2 * _loc4_);
            removeEventListener(VisitorEvent.ON_OUT_WORLD,updateNextDayPopularity);
         }
      }
      
      internal function InitFromVillain(param1:Event) : void
      {
         var _loc2_:* = _world;
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         addEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         addEventListener(VisitorEvent.EXIT_BOOTH,exitBoothCheck);
         addEventListener(VisitorEvent.EXIT_BOOTH,enterBoothCheck);
         addEventListener(VisitorEvent.MOOD_UPDATE,checkMood);
         addEventListener(MouseEvent.CLICK,VisitorOnClick);
         removeEventListener(Event.ADDED_TO_STAGE,InitFromVillain);
      }
      
      public function setNewInit() : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         addEventListener(Event.ADDED_TO_STAGE,InitFromVillain);
      }
      
      internal function addFriend() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = _world;
         if(this as VisitorNormal)
         {
            _loc2_ = 0;
            _loc3_ = 50;
            while(Calculate.chance(_loc3_))
            {
               _loc2_++;
               _loc3_ -= Math.floor(Math.random() * 8) + 3;
            }
            if(_loc1_.visitorList.length >= _loc2_)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc2_)
               {
                  _loc5_ = Math.floor(Math.random() * _loc1_.visitorList.length);
                  _loc6_ = _loc1_.visitorList[_loc5_];
                  if(_loc6_ as VisitorNormal)
                  {
                     if(_loc6_.insideMall())
                     {
                        if(_friendList.indexOf(_loc6_) < 0)
                        {
                           _friendList.push(_loc6_);
                           _loc6_.addEventListener(VisitorEvent.ON_OUT_WORLD,friendOutWorld);
                           _loc6_.friendList.push(this);
                           addEventListener(VisitorEvent.ON_OUT_WORLD,_loc6_.friendOutWorld);
                        }
                     }
                  }
                  _loc4_++;
               }
            }
         }
      }
      
      public function friendOutWorld(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = _friendList.indexOf(_loc2_);
         if(_loc3_ in _friendList)
         {
            _friendList.splice(_loc3_,1);
         }
         _loc2_.removeEventListener(VisitorEvent.ON_OUT_WORLD,friendOutWorld);
      }
      
      override protected function removeTick(param1:VisitorEvent) : void
      {
         super.removeTick(param1);
         var _loc2_:* = _world;
         removeEventListener(Event.ENTER_FRAME,WalkingCheck);
         removeEventListener(VisitorEvent.OUT_ELEVATOR,CheckRestroomDestination);
         removeEventListener(VisitorEvent.OUT_ESCALATOR,CheckRestroomDestination);
         removeEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         removeEventListener(VisitorEvent.ON_OUT_WORLD,updateNextDayPopularity);
         removeEventListener(VisitorEvent.EXIT_BOOTH,exitBoothCheck);
         removeEventListener(VisitorEvent.EXIT_BOOTH,enterBoothCheck);
         removeEventListener(VisitorEvent.MOOD_UPDATE,checkMood);
         removeEventListener(MouseEvent.CLICK,VisitorOnClick);
         _loc2_.main.removeEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
      }
      
      protected function initDestinationList() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         if(_world != null)
         {
            _loc1_ = _world;
            _loc2_ = 0;
         if(_loc1_.gameHour >= DefaultSetting.HOUR_OPEN && _loc1_.gameHour < DefaultSetting.HOUR_CLOSE)
         {
            _loc2_ = Math.max(Math.ceil((DefaultSetting.HOUR_CLOSE - _loc1_.gameHour) / 2),1);
         }
            _loc3_ = 0;
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               if(!Calculate.chance(80 - 80 / _loc2_ * _loc4_))
               {
                  break;
               }
               _loc3_++;
               _loc4_++;
            }
            _loc5_ = _favoriteList.concat();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               if(_loc5_.length <= 0)
               {
                  break;
               }
               _loc6_ = Math.floor(Math.random() * _loc5_.length);
               _loc7_ = _loc5_[_loc6_];
               if(_loc7_ != null)
               {
                  _destinationTargetList.push(_loc7_);
                  while(_loc5_.indexOf(_loc7_) >= 0)
                  {
                     _loc5_[_loc5_.indexOf(_loc7_)] = null;
                  }
               }
               _loc4_++;
            }
         }
      }
      
      protected function searchDestination() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         if(_world != null)
         {
            _loc1_ = _world;
            searchDestinationCounter = 100;
            reachDestination = false;
            if(_currentDestination != null)
            {
               _currentDestination.removeEventListener(BoothEvent.DESTROYED,destinationIsDestroyed);
            }
            _loc2_ = Math.max(Math.min((DefaultSetting.HOUR_CLOSE - _loc1_.gameHour) / 12,1),0);
            _loc3_ = _currentCash > _lowerCashTreshold ? 100 : _currentCash / _lowerCashTreshold * 100;
            if(Calculate.chance(_loc3_) && !Calculate.chance(searchATMChance))
            {
               _loc4_ = 0;
               if(_loc1_.hall != null && !visitedHall)
               {
                  if(_loc1_.hall.currentEvent != BoothHall.NONE && Boolean(_loc1_.hall.boothOpen))
                  {
                     if(_currentCash >= _loc1_.hall.getTicketPrice())
                     {
                        _loc4_ = 50 + _loc1_.hall.boothLevel * 10;
                        if(_loc1_.checkUpgradeByName("Glamorous Speaker"))
                        {
                           _loc4_ *= 1.2;
                        }
                     }
                  }
               }
               if(Calculate.chance(_loc4_))
               {
                  _currentDestination = _loc1_.hall;
               }
               else if(_destinationTargetList.length > 0)
               {
                  _currentDestination = searchBoothOf(_destinationTargetList[0]);
                  if(_currentDestination == null)
                  {
                     _loc5_ = 0;
                     if(_mood <= 50)
                     {
                        _loc5_ = (50 - _mood) / 50 * 70;
                     }
                     if(Calculate.chance(_loc5_))
                     {
                        _currentDestination = searchTerrace();
                     }
                  }
               }
               else
               {
                  _loc6_ = _mood / 100 * 80 * _loc2_;
                  if(_loc1_.checkUpgradeByName("Cute Shoping Bag"))
                  {
                     _loc6_ *= 1.2;
                  }
                  if(Calculate.chance(_loc6_))
                  {
                     _loc7_ = Math.floor(Math.random() * _loc1_.boothList.length);
                     _loc8_ = _loc1_.boothList[_loc7_];
                     if(_loc8_ != _currentDestination && (!(_loc8_ == lastBrokenBoothReport && lastBrokenBoothReport.boothIsBroken) && !(_loc8_ == lastFullBoothReport && lastFullBoothReport.maxCapacity())))
                     {
                        _currentDestination = _loc8_;
                        lastBrokenBoothReport = null;
                     }
                     else if(Calculate.chance((100 - _mood) / 100 * 20 + 40))
                     {
                        _currentDestination = searchTerrace();
                     }
                     else
                     {
                        _currentDestination = null;
                     }
                  }
                  else
                  {
                     _loc9_ = _loc2_ * 100;
                     _loc10_ = (100 - _mood) / 100 * 80;
                     if(_loc10_ > _loc9_)
                     {
                        if(Calculate.chance(_loc10_ / 100 * 20 + 50))
                        {
                           _currentDestination = searchTerrace();
                        }
                        else
                        {
                           _currentDestination = null;
                        }
                     }
                     else
                     {
                        _currentDestination = null;
                     }
                     if(!justVisit)
                     {
                        if(_currentDestination == null)
                        {
                           if(_loc1_.checkUpgradeByName("Free Wi-Fi"))
                           {
                              _loc10_ *= 0.7;
                           }
                           if(this as VisitorSpecial)
                           {
                              _loc10_ *= 0.5;
                           }
                           _loc11_ = Math.max(_loc9_,_loc10_);
                           if(Calculate.chance(_loc11_))
                           {
                              goHome = true;
                              visitorComment = ConversationList.getSingleConversation(this,ConversationList.getHomeConversationArray(this));
                           }
                        }
                     }
                  }
               }
            }
            else
            {
               _currentDestination = searchATM();
               if(_currentDestination == null)
               {
                  goHome = true;
                  visitorComment = ConversationList.getSingleConversation(this,ConversationList.NO_ATM);
               }
               else
               {
                  visitorComment = ConversationList.getSingleConversation(this,ConversationList.SEARCH_ATM);
               }
            }
            if(_currentDestination != null)
            {
               if(_currentDestination is FacilityTerrace)
               {
                  lastTerrace = _currentDestination;
               }
               else
               {
                  lastTerrace = null;
               }
            }
            if(_currentDestination != null)
            {
               _currentDestination.addEventListener(BoothEvent.DESTROYED,destinationIsDestroyed);
            }
         }
      }
      
      internal function searchTerrace() : MovieClip
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = _world;
         var _loc3_:* = null;
         var _loc4_:* = 0;
         while(_loc4_ < _loc2_.terraceList.length)
         {
            _loc5_ = _loc2_.terraceList[_loc4_];
            if(_loc5_ != lastTerrace && !(_loc5_ == lastFullBoothReport && lastFullBoothReport.maxCapacity()))
            {
               if(!_loc5_.maxCapacity())
               {
                  if(_loc3_ == null)
                  {
                     _loc3_ = _loc5_;
                  }
                  else if(_loc3_.onFloor != _onFloor)
                  {
                     if(_loc5_.onFloor == _onFloor)
                     {
                        _loc3_ = _loc5_;
                     }
                     else
                     {
                        _loc6_ = _loc2_.floorList.indexOf(_loc3_.onFloor);
                        _loc7_ = _loc2_.floorList.indexOf(_loc5_.onFloor);
                        _loc8_ = _loc2_.floorList.indexOf(_onFloor);
                        if(Math.abs(_loc7_ - _loc8_) < Math.abs(_loc6_ - _loc8_))
                        {
                           _loc3_ = _loc5_;
                        }
                        else if(Math.abs(_loc7_ - _loc8_) == Math.abs(_loc6_ - _loc8_))
                        {
                           if(Calculate.chance(50))
                           {
                              _loc3_ = _loc5_;
                           }
                        }
                     }
                  }
                  else if(_loc5_.onFloor == _onFloor)
                  {
                     _loc9_ = _loc3_.body.enterance;
                     _loc10_ = _loc3_.body.enterance;
                     _loc11_ = _loc2_.globalToLocal(_loc9_.parent.localToGlobal(new Point(_loc9_.x,_loc9_.y)));
                     _loc12_ = _loc2_.globalToLocal(_loc10_.parent.localToGlobal(new Point(_loc10_.x,_loc10_.y)));
                     if(Math.abs(_loc12_.x - this.x) < Math.abs(_loc11_.x - this.x))
                     {
                        _loc3_ = _loc5_;
                     }
                     else if(Math.abs(_loc12_.x - this.x) == Math.abs(_loc11_.x - this.x))
                     {
                        if(Calculate.chance(50))
                        {
                           _loc3_ = _loc5_;
                        }
                     }
                  }
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      internal function checkMood(param1:VisitorEvent) : void
      {
         if(_mood >= 80 && lastMood < 80)
         {
            _statification = 3;
            moodDialogAppear();
         }
         else if(_mood >= 50 && lastMood < 50 || _mood <= 78 && lastMood > 78)
         {
            _statification = 2;
            moodDialogAppear();
         }
         else if(_mood >= 20 && lastMood < 20 || _mood <= 48 && lastMood > 48)
         {
            _statification = 1;
            moodDialogAppear();
         }
         else if(_mood <= 18 && lastMood > 18)
         {
            _statification = 0;
            moodDialogAppear();
         }
      }
      
      internal function moodDialogAppear() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(!(_insideBooth || _rideElevator) || _insideBooth && _currentDestination is Hall)
         {
            if(_dialogBox == null)
            {
               _loc1_ = _world;
               _loc2_ = new legenddialoguebox();
               _loc2_.iconClip = _statification == 3 ? new legendmoodhappy() : (_statification == 2 ? new legendmoodnormal() : (_statification == 1 ? new legendmoodupset() : new legendmoodveryupset()));
               _loc2_.relation = this;
               _loc2_.delay = 7;
               _loc1_.addDialogBox(_loc2_);
            }
         }
      }
      
      internal function searchATM() : MovieClip
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:* = _world;
         var _loc4_:* = 0;
         while(_loc4_ < _loc3_.atmList.length)
         {
            _loc5_ = _loc3_.atmList[_loc4_];
            if(!_loc5_.boothIsBroken && Boolean(_loc5_.boothOpen))
            {
               if(_loc2_ == null)
               {
                  _loc2_ = _loc5_;
               }
               else if(_loc2_.visitorList.length > _loc5_.visitorList.length)
               {
                  _loc2_ = _loc5_;
               }
               else if(_loc2_.visitorList.length == _loc5_.visitorList.length)
               {
                  if(_loc2_.onFloor != _onFloor)
                  {
                     if(_loc5_.onFloor == _onFloor)
                     {
                        _loc2_ = _loc5_;
                     }
                     else
                     {
                        _loc6_ = _loc3_.floorList.indexOf(_loc2_.onFloor);
                        _loc7_ = _loc3_.floorList.indexOf(_loc5_.onFloor);
                        _loc8_ = _loc3_.floorList.indexOf(_onFloor);
                        if(Math.abs(_loc7_ - _loc8_) < Math.abs(_loc6_ - _loc8_))
                        {
                           _loc2_ = _loc5_;
                        }
                        else if(Math.abs(_loc7_ - _loc8_) == Math.abs(_loc6_ - _loc8_))
                        {
                           if(Calculate.chance(50))
                           {
                              _loc2_ = _loc5_;
                           }
                        }
                     }
                  }
                  else if(_loc5_.onFloor == _onFloor)
                  {
                     _loc9_ = _loc2_.body.enterance;
                     _loc10_ = _loc2_.body.enterance;
                     _loc11_ = _loc3_.globalToLocal(_loc9_.parent.localToGlobal(new Point(_loc9_.x,_loc9_.y)));
                     _loc12_ = _loc3_.globalToLocal(_loc10_.parent.localToGlobal(new Point(_loc10_.x,_loc10_.y)));
                     if(Math.abs(_loc12_.x - this.x) < Math.abs(_loc11_.x - this.x))
                     {
                        _loc2_ = _loc5_;
                     }
                     else if(Math.abs(_loc12_.x - this.x) == Math.abs(_loc11_.x - this.x))
                     {
                        if(Calculate.chance(50))
                        {
                           _loc2_ = _loc5_;
                        }
                     }
                  }
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      internal function destinationIsDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_insideBooth)
         {
            this.visible = true;
            _visiting = false;
            _insideBooth = false;
         }
         _loc2_.removeEventListener(BoothEvent.DESTROYED,destinationIsDestroyed);
         _currentDestination = null;
      }
      
      internal function restRoomTargetIsDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_insideBooth)
         {
            this.visible = true;
            restRoomUsed = false;
            _insideBooth = false;
         }
         _loc2_.removeEventListener(BoothEvent.DESTROYED,destinationIsDestroyed);
         restRoomTarget = null;
      }
      
      override internal function beginEnterBooth() : void
      {
         if(_currentDestination != null)
         {
            _currentDestination.addEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
            _currentDestination.openTheDoor();
         }
      }
      
      internal function searchBoothOf(param1:Class) : MovieClip
      {
         var _loc6_:* = undefined;
         var _loc2_:* = null;
         var _loc3_:* = _world;
         var _loc4_:* = new Array();
         var _loc5_:* = 0;
         while(_loc5_ < _loc3_.boothList.length)
         {
            if(_loc3_.boothList[_loc5_] is param1)
            {
               if(_loc3_.boothList[_loc5_] != _currentDestination && Boolean(_loc3_.boothList[_loc5_].boothOpen))
               {
                  if(!(_loc3_.boothList[_loc5_] == lastBrokenBoothReport && lastBrokenBoothReport.boothIsBroken) && !(_loc3_.boothList[_loc5_] == lastFullBoothReport && lastFullBoothReport.maxCapacity()))
                  {
                     _loc4_.push(_loc3_.boothList[_loc5_]);
                  }
               }
            }
            _loc5_++;
         }
         if(_loc4_.length > 0)
         {
            // 9.2 etapa 2: sorteio ponderado pela demanda de cada loja (Gameplay.calculateDemand).
            var _loc7_:* = 0;
            var _loc8_:* = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc8_ = _loc8_ + Math.max(Gameplay.calculateDemand(Booth(_loc4_[_loc5_]),this),0.01);
               _loc5_++;
            }
            _loc6_ = Math.random() * _loc8_;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc7_ = _loc7_ + Math.max(Gameplay.calculateDemand(Booth(_loc4_[_loc5_]),this),0.01);
               if(_loc6_ <= _loc7_)
               {
                  _loc2_ = _loc4_[_loc5_];
                  break;
               }
               _loc5_++;
            }
            if(_loc2_ == null)
            {
               _loc2_ = _loc4_[_loc4_.length - 1];
            }
         }
         return _loc2_;
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         if(!_rideCar)
         {
            if(_visiting)
            {
               visitingProgress();
            }
            else
            {
               if(entertainerOnView == null)
               {
                  checkBoothCondition();
                  worldTimeCheck();
                  restRoomCheck();
                  throwTrashProgress();
                  randomActionWhenNoTarget();
               }
               moodManipulation();
            }
            if(justVisit)
            {
               if(this.insideMall())
               {
                  justVisit = false;
               }
            }
         }
      }
      
      internal function checkBoothCondition() : void
      {
         if(_currentDestination != null)
         {
            if(!(_insideBooth || _rideElevator || _rideEscalator) && _meetFriend == null)
            {
               if(!_currentDestination.boothOpen)
               {
                  _currentDestination = null;
                  visitorComment = "";
                  searchDestination();
                  if(visitorComment == "")
                  {
                     visitorComment = ConversationList.getSingleConversation(this,ConversationList.getConversationDestinationArray(this));
                  }
               }
            }
         }
      }
      
      internal function restRoomCheck() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = _world;
         if(!restRoomUsed)
         {
            if(Calculate.chance(restRoomIncrementChance))
            {
               _restRoomPercentage += Math.random() * 7 + 3;
            }
            _restRoomPercentage = Math.min(_restRoomPercentage,100);
            if(_restRoomPercentage > 70 && restRoomTarget == null && !(_goHome || _rideElevator || _rideEscalator || _insideBooth || _visiting || reachDestination) && _meetFriend == null)
            {
               addLegend(legendneedtoilet);
               restRoomTarget = searchRestRoom();
               if(restRoomTarget == null)
               {
                  if(_currentDestination != null)
                  {
                     _currentDestination.removeEventListener(BoothEvent.DESTROYED,destinationIsDestroyed);
                  }
                  _currentDestination = null;
                  goHome = true;
                  visitorComment = ConversationList.getSingleConversation(this,ConversationList.getNotFoundRestroomArray(this));
               }
               else
               {
                  restRoomTarget.addEventListener(BoothEvent.DESTROYED,restRoomTargetIsDestroyed);
                  if(restRoomTarget.onFloor == _onFloor)
                  {
                     floorTarget = restRoomTarget.onFloor;
                  }
                  visitorComment = ConversationList.getSingleConversation(this,ConversationList.SEARCH_TOILET);
               }
            }
            if(_restRoomPercentage > 85 && !_running)
            {
               _running = true;
            }
         }
         else if(_restRoomPercentage > 0)
         {
            _restRoomPercentage -= Math.random() * 7 + 3;
         }
         else
         {
            restRoomUsed = false;
            _restRoomPercentage = 0;
            if(_gender)
            {
               _loc2_ = restRoomTarget.restroomBody.enteranceMenRoom;
               _loc3_ = restRoomTarget.restroomBody.menDoor;
            }
            else
            {
               _loc2_ = restRoomTarget.restroomBody.enteranceWomenRoom;
               _loc3_ = restRoomTarget.restroomBody.womenDoor;
            }
            _loc4_ = _loc1_.globalToLocal(_loc2_.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y)));
            this.x = _loc4_.x;
            this.y = _loc4_.y;
            _loc3_.addEventListener(BoothEvent.DOOR_OPENED,ExitRestRoom);
            _loc3_.openTheDoor();
         }
      }
      
      public function removeFromRestRoom() : void
      {
         if(restRoomTarget != null)
         {
            restRoomTarget.leaved(this);
         }
      }
      
      internal function searchRestRoom() : MovieClip
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:* = _world;
         var _loc4_:* = 0;
         while(_loc4_ < _loc3_.restroomList.length)
         {
            _loc5_ = _loc3_.restroomList[_loc4_];
            if(!_loc5_.roomFull(this.gender) && !(_loc5_ == lastFullRestRoom && lastFullRestRoom.roomFull(this.gender)))
            {
               if(_loc2_ == null)
               {
                  _loc2_ = _loc5_;
               }
               else if(_loc2_.onFloor != _onFloor)
               {
                  if(_loc5_.onFloor == _onFloor)
                  {
                     _loc2_ = _loc5_;
                  }
                  else
                  {
                     _loc6_ = _loc3_.floorList.indexOf(_loc2_.onFloor);
                     _loc7_ = _loc3_.floorList.indexOf(_loc5_.onFloor);
                     _loc8_ = _loc3_.floorList.indexOf(_onFloor);
                     if(Math.abs(_loc7_ - _loc8_) < Math.abs(_loc6_ - _loc8_))
                     {
                        _loc2_ = _loc5_;
                     }
                     else if(Math.abs(_loc7_ - _loc8_) == Math.abs(_loc6_ - _loc8_))
                     {
                        if(Calculate.chance(50))
                        {
                           _loc2_ = _loc5_;
                        }
                     }
                  }
               }
               else if(_loc5_.onFloor == _onFloor)
               {
                  if(gender)
                  {
                     _loc9_ = _loc2_.restroomBody.enteranceMenRoom;
                     _loc10_ = _loc5_.restroomBody.enteranceMenRoom;
                  }
                  else
                  {
                     _loc9_ = _loc2_.restroomBody.enteranceWomenRoom;
                     _loc10_ = _loc5_.restroomBody.enteranceWomenRoom;
                  }
                  _loc11_ = _loc3_.globalToLocal(_loc9_.parent.localToGlobal(new Point(_loc9_.x,_loc9_.y)));
                  _loc12_ = _loc3_.globalToLocal(_loc10_.parent.localToGlobal(new Point(_loc10_.x,_loc10_.y)));
                  if(Math.abs(_loc12_.x - this.x) < Math.abs(_loc11_.x - this.x))
                  {
                     _loc2_ = _loc5_;
                  }
                  else if(Math.abs(_loc12_.x - this.x) == Math.abs(_loc11_.x - this.x))
                  {
                     if(Calculate.chance(50))
                     {
                        _loc2_ = _loc5_;
                     }
                  }
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      internal function throwTrashProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(!(this is VisitorKateCentertown))
         {
            if(this.insideMall())
            {
               if(delayToThrowTrashAgain > 0)
               {
                  var _loc5_:int = int(delayToThrowTrashAgain - 1);
                  delayToThrowTrashAgain = _loc5_;
               }
               else if(!(_rideElevator || _rideEscalator || _insideBooth || needToGo()))
               {
                  _loc2_ = _loc1_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
                  _loc3_ = dirty;
                  if(_loc1_.checkUpgradeByName("Expert Bin"))
                  {
                     _loc3_ *= 0.7;
                  }
                  if(Calculate.chance(_loc3_))
                  {
                     _loc1_.addTrash(_loc2_.x,_loc2_.y,dirtyLevel);
                     if(_goHome)
                     {
                        delayToThrowTrashAgain = 20;
                     }
                     else
                     {
                        delayToThrowTrashAgain = Math.floor(Math.random() * 7) + 8;
                     }
                  }
               }
            }
         }
      }
      
      internal function worldTimeCheck() : void
      {
         var _loc1_:* = undefined;
         if(!_goHome)
         {
            _loc1_ = _world;
            if(!(_insideBooth || _rideElevator || _rideEscalator || restRoomUsed || reachDestination || _visiting))
            {
               if(_loc1_.gameHour >= DefaultSetting.HOUR_CLOSE - 1 || _loc1_.gameHour < DefaultSetting.HOUR_OPEN)
               {
                  if(_loc1_.gameHour >= DefaultSetting.HOUR_CLOSE || _loc1_.gameHour < DefaultSetting.HOUR_OPEN || Calculate.chance(_loc1_.gameMinute / 60 * 100))
                  {
                     goHome = true;
                     visitorComment = ConversationList.getSingleConversation(this,ConversationList.getHomeConversationArray(this));
                     if(_currentDestination != null)
                     {
                        _currentDestination.removeEventListener(BoothEvent.DESTROYED,destinationIsDestroyed);
                     }
                     _currentDestination = null;
                     _destinationTargetList = [];
                     floorTarget = null;
                     if(_onFloor == null)
                     {
                        waitingElevator = false;
                        transportTarget = null;
                        if(!_walk)
                        {
                           this.walk = true;
                        }
                     }
                  }
               }
            }
         }
      }
      
      internal function randomActionWhenNoTarget() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:* = _world;
         if(insideMall() && !this.rideCar)
         {
            if(transportTarget == null && _meetFriend == null && !(_rideElevator || _rideEscalator) && (_currentDestination == null || _currentDestination != null && _currentDestination.onFloor != _onFloor) && (restRoomTarget == null || restRoomTarget != null && restRoomTarget.onFloor != _onFloor) && (!_goHome || _goHome && (_car == null && _onFloor != null || _car != null && _onFloor != _car.onFloor)))
            {
               if(!_walk)
               {
                  this.walk = true;
               }
               if(changeCommandChance < 30)
               {
                  changeCommandChance += Math.random() * 2;
               }
               if(Calculate.chance(changeCommandChance))
               {
                  changeCommandChance = 0;
                  if(Calculate.chance(40))
                  {
                     if(_dirrection == RIGHT)
                     {
                        this.dirrection = LEFT;
                     }
                     else
                     {
                        this.dirrection = RIGHT;
                     }
                     if(!_walk)
                     {
                        this.walk = true;
                     }
                  }
                  else if(Calculate.chance(50))
                  {
                     if(restRoomTarget == null && _currentDestination == null && !_goHome)
                     {
                        randomDestinationList();
                        visitorComment = "";
                        searchDestination();
                        if(visitorComment == "")
                        {
                           visitorComment = ConversationList.getSingleConversation(this,ConversationList.getConversationDestinationArray(this));
                        }
                     }
                  }
                  else
                  {
                     _loc2_ = Math.floor(Math.random() * _loc1_.floorList.length) - 1;
                     if(_loc2_ < 0)
                     {
                        floorTarget = null;
                     }
                     else
                     {
                        floorTarget = _loc1_.floorList[_loc2_];
                     }
                  }
               }
               if(restRoomTarget != null)
               {
                  if(this.needToGo())
                  {
                     _loc1_.visitorPopularity -= Math.random() + 2;
                     restRoomTarget = null;
                     _currentDestination = null;
                     goHome = true;
                     visitorComment = ConversationList.getSingleConversation(this,ConversationList.getNotFoundRestroomArray(this));
                  }
               }
               else if(_destinationTargetList.length > 0)
               {
                  if(searchDestinationCounter-- <= 0)
                  {
                     _loc1_.visitorPopularity -= Math.random() + 2;
                     _destinationTargetList.shift();
                     searchDestinationCounter = 100;
                     visitorComment = "";
                  }
                  if(_currentDestination == null)
                  {
                     searchDestination();
                     if(visitorComment == "")
                     {
                        ConversationList.getSingleConversation(this,ConversationList.getConversationDestinationArray(this));
                     }
                  }
               }
               else if(_currentDestination != null)
               {
                  if(searchDestinationCounter-- <= 0)
                  {
                     _loc1_.visitorPopularity -= Math.random() + 2;
                     searchDestinationCounter = 100;
                     searchDestination();
                  }
               }
               else if(_goHome)
               {
                  if(searchDestinationCounter-- <= 0)
                  {
                     _loc1_.visitorPopularity -= Math.random() + 2;
                     searchDestinationCounter = 100;
                  }
               }
            }
         }
      }
      
      internal function randomDestinationList() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(Calculate.chance(60))
         {
            if(_destinationTargetList.length <= 0)
            {
               _loc1_ = Math.floor(Math.random() * _favoriteList.length);
               _loc2_ = _favoriteList[_loc1_];
               if(_loc2_ != null)
               {
                  _destinationTargetList.push(_loc2_);
               }
            }
         }
      }
      
      internal function WalkingCheck(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = _world;
         if(_loc2_ != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.gameSpeed)
            {
               if(this.parent == null)
               {
                  break;
               }
               if(!_rideCar)
               {
                  if(entertainerOnView == null)
                  {
                     checkOnIceCream();
                     checkOnCafe();
                     checkOnAtm();
                     checkOnHall();
                     if(!(visiting || restRoomUsed))
                     {
                        meetFriendCheck();
                        if(_meetFriend == null)
                        {
                           if(_restRoomPercentage < 70)
                           {
                              lookingBoothProgress();
                           }
                           else
                           {
                              lookingRestRoomProgress();
                           }
                           goHomeProgress();
                           lookingTransportProgress();
                           waitingElevatorProgress();
                        }
                     }
                     movingWhenWalk();
                  }
                  else
                  {
                     waitingElevatorProgress();
                  }
               }
               _loc3_++;
            }
         }
      }
      
      override internal function waitingElevatorProgress() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         super.waitingElevatorProgress();
         if(waitingElevator)
         {
            if(!_transportTarget.willBeEnteredBy(this) && entertainerOnView == null)
            {
               _loc1_ = Math.random() * 2;
               _loc2_ = _world;
               if(_loc2_.checkUpgradeByName("Amazing LCD TV"))
               {
                  _loc1_ *= 0.7;
               }
               waitingTreshold -= _loc1_;
               if(waitingTreshold <= 0)
               {
                  waitingElevator = false;
                  transportTarget = null;
               }
            }
         }
      }
      
      override protected function goHomeProgress() : void
      {
         super.goHomeProgress();
         if(_goHome && !_insideBooth)
         {
            if(restRoomTarget != null)
            {
               restRoomTarget.removeEventListener(BoothEvent.DESTROYED,restRoomTargetIsDestroyed);
               restRoomTarget = null;
            }
         }
      }
      
      internal function meetFriendCheck() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = _world;
         if(this.parent != null)
         {
            if(!(transportTarget is FacilityElevator && transportTarget.willBeEnteredBy(this)))
            {
               if(_meetFriend == null)
               {
                  if(!(_insideBooth || _rideElevator || _rideEscalator || _rideCar) && _restRoomPercentage < 70)
                  {
                     _loc2_ = 0;
                     while(_loc2_ < _friendList.length)
                     {
                        _loc3_ = _friendList[_loc2_];
                        if(_loc3_.parent != null && _loc3_.meetFriend == null && !(_loc3_.transportTarget is FacilityElevator && _loc3_.transportTarget.willBeEnteredBy(_loc3_)))
                        {
                           if(!(Boolean(_loc3_.insideBooth) || Boolean(_loc3_.rideElevator) || Boolean(_loc3_.rideEscalator) || Boolean(_loc3_.rideCar)))
                           {
                              if(_bodyPerimeter.hitTestObject(_loc3_.bodyPerimeter))
                              {
                                 _meetFriend = _loc3_;
                                 _loc3_.meetFriend = this;
                                 _loc1_.addConversation(this,_loc3_);
                                 break;
                              }
                           }
                        }
                        _loc2_++;
                     }
                     if(this as VisitorNormal)
                     {
                        if(_meetFriend == null)
                        {
                           _loc2_ = 0;
                           while(_loc2_ < _loc1_.visitorSpecialList.length)
                           {
                              _loc3_ = _loc1_.visitorSpecialList[_loc2_];
                              if(_loc3_.parent != null)
                              {
                                 if(!(Boolean(_loc3_.insideBooth) || Boolean(_loc3_.rideElevator) || Boolean(_loc3_.rideEscalator) || Boolean(_loc3_.rideCar)))
                                 {
                                    if(_bodyPerimeter.hitTestObject(_loc3_.bodyPerimeter))
                                    {
                                       if(_specialVisitorFans.indexOf(Utility.getClass(_loc3_)) >= 0)
                                       {
                                          _meetFriend = _loc3_;
                                          if(dialogBox != null)
                                          {
                                             dialogBox.parent.removeChild(dialogBox);
                                          }
                                          fansDialog = addConversation("Hey!! It\'s " + _loc3_.visitorName);
                                          _loc4_ = Math.random() * 0.5 + 0.2;
                                          if(_loc3_ is VisitorMrPeanut)
                                          {
                                             _loc4_ *= 1.8;
                                          }
                                          this.mood += _loc4_;
                                          break;
                                       }
                                    }
                                 }
                              }
                              _loc2_++;
                           }
                        }
                     }
                  }
               }
               else
               {
                  if(transportTarget != null)
                  {
                     if(waitingElevator)
                     {
                        waitingElevator = false;
                     }
                  }
                  if(!(_meetFriend as VisitorSpecial))
                  {
                     if(Math.abs(this.x - _meetFriend.x) > 30 || Math.abs(this.x - _meetFriend.x) < 20)
                     {
                        if(!_walk)
                        {
                           this.walk = true;
                        }
                     }
                     else if(_walk)
                     {
                        this.walk = false;
                     }
                     if(Math.abs(this.x - _meetFriend.x) >= 20)
                     {
                        if(this.x < _meetFriend.x)
                        {
                           this.dirrection = RIGHT;
                        }
                        else if(this.x > _meetFriend.x)
                        {
                           this.dirrection = LEFT;
                        }
                     }
                     else if(this.x < _meetFriend.x)
                     {
                        this.dirrection = LEFT;
                     }
                     else if(this.x > _meetFriend.x)
                     {
                        this.dirrection = RIGHT;
                     }
                     else if(_meetFriend == RIGHT)
                     {
                        this.dirrection = LEFT;
                     }
                     else
                     {
                        this.dirrection = RIGHT;
                     }
                  }
                  else
                  {
                     if(_walk)
                     {
                        this.walk = false;
                     }
                     if(this.x < _meetFriend.x)
                     {
                        this.dirrection = RIGHT;
                     }
                     else if(this.x > _meetFriend.x)
                     {
                        this.dirrection = LEFT;
                     }
                  }
                  if(_meetFriend as VisitorSpecial)
                  {
                     if(fansDialog != null && fansDialog != dialogBox)
                     {
                        _loc5_ = _specialVisitorFans.indexOf(Utility.getClass(_meetFriend));
                        if(_loc5_ in _specialVisitorFans)
                        {
                           _specialVisitorFans.splice(_loc5_,1);
                        }
                        fansDialog = null;
                     }
                     if(fansDialog == null)
                     {
                        _meetFriend = null;
                     }
                  }
               }
            }
         }
      }
      
      internal function lookingRestRoomProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(!(_goHome || _insideBooth))
         {
            if(restRoomTarget != null)
            {
               if(_onFloor == restRoomTarget.onFloor)
               {
                  if(!(_rideElevator || _rideEscalator))
                  {
                     if(gender)
                     {
                        _loc2_ = restRoomTarget.restroomBody.enteranceMenRoom;
                     }
                     else
                     {
                        _loc2_ = restRoomTarget.restroomBody.enteranceWomenRoom;
                     }
                     if(!theBody.hitTestObject(_loc2_))
                     {
                        _loc3_ = _loc1_.globalToLocal(_loc2_.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y)));
                        if(_loc3_.x < this.x)
                        {
                           this.dirrection = LEFT;
                        }
                        else if(_loc3_.x > this.x)
                        {
                           this.dirrection = RIGHT;
                        }
                        if(!_walk)
                        {
                           this.walk = true;
                        }
                        reachDestination = false;
                     }
                     else
                     {
                        if(_walk)
                        {
                           this.walk = false;
                        }
                        if(!reachDestination)
                        {
                           beginEnterRestRoom();
                           reachDestination = true;
                        }
                     }
                  }
               }
               else if(floorTarget != restRoomTarget.onFloor)
               {
                  floorTarget = restRoomTarget.onFloor;
               }
            }
         }
         else if(!_insideBooth)
         {
            if(restRoomTarget != null)
            {
               restRoomTarget.removeEventListener(BoothEvent.DESTROYED,restRoomTargetIsDestroyed);
            }
            restRoomTarget = null;
         }
      }
      
      internal function beginEnterRestRoom() : void
      {
         var _loc1_:* = undefined;
         if(gender)
         {
            _loc1_ = restRoomTarget.restroomBody.menDoor;
         }
         else
         {
            _loc1_ = restRoomTarget.restroomBody.womenDoor;
         }
         _loc1_.addEventListener(BoothEvent.DOOR_OPENED,EnterRestRoom);
         _loc1_.openTheDoor();
      }
      
      internal function EnterRestRoom(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(restRoomTarget != null)
         {
            if(restRoomTarget.roomFull(this.gender))
            {
               lastFullRestRoom = restRoomTarget;
               restRoomTarget = null;
               reachDestination = false;
               if(!_walk)
               {
                  this.walk = true;
               }
            }
            else
            {
               this.visible = false;
               restRoomUsed = true;
               _insideBooth = true;
               restRoomTarget.entered(this);
            }
         }
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,EnterRestRoom);
         _loc2_.closeTheDoor();
      }
      
      internal function ExitRestRoom(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         this.visible = true;
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,ExitRestRoom);
         restRoomTarget.leaved(this);
         _loc2_.closeTheDoor();
         _running = false;
         _insideBooth = false;
         if(restRoomTarget != null)
         {
            restRoomTarget.removeEventListener(BoothEvent.DESTROYED,restRoomTargetIsDestroyed);
         }
         var _loc3_:* = _world;
         if(_loc3_.checkUpgradeByName("Pearl Soap"))
         {
            this.mood += Math.random() * 3 + 2;
         }
         lastFullRestRoom = null;
         restRoomTarget = null;
         restRoomUsed = false;
         reachDestination = false;
         visitorComment = ConversationList.getSingleConversation(this,ConversationList.getConversationDestinationArray(this));
      }
      
      internal function checkBoothBroken() : void
      {
         if(visitTime > 5)
         {
            if(_currentDestination != null)
            {
               if(_currentDestination.boothIsBroken)
               {
                  visitTime = 5;
               }
            }
         }
      }
      
      internal function exitBoothCheck(param1:VisitorEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = param1.booth;
         if(!(_loc2_ is BoothSupermarket || _loc2_ is FacilityATM || _loc2_ is BoothIceCream || _loc2_ is BoothCinema || _loc2_ is BoothArcade))
         {
            _loc4_ = 0;
            while(itemBoughtNumberList.length > 0 && itemBoughtPriceList.length > 0)
            {
               _loc4_ += itemBoughtNumberList.shift() * itemBoughtPriceList.shift();
            }
            payTime(_loc4_,_loc2_);
         }
         if(_loc2_.boothIsBroken)
         {
            mood -= Math.random() * 10 + 10;
         }
         var _loc3_:* = _world;
         if(_loc3_.facilityList.indexOf(_loc2_) < 0)
         {
            _loc5_ = (this.mood - 50) / 50 * 1.75;
            _loc6_ = _loc5_ * 0.1;
            if(_loc5_ > 0)
            {
               if(_loc3_.checkUpgradeByName("Boardcast"))
               {
                  if(_loc5_ >= 0)
                  {
                     _loc5_ *= 1.2;
                  }
               }
               if(_loc2_ is Hall)
               {
                  if(_loc2_.currentEvent == BoothHall.LIVE_CONCERT)
                  {
                     _loc5_ *= 1.5;
                  }
                  else if(_loc2_.currentEvent == BoothHall.ORCHESTRA)
                  {
                     _loc5_ *= 1.8;
                  }
                  else
                  {
                     _loc5_ *= 1.2;
                  }
                  if(_loc5_ >= 2)
                  {
                  }
               }
            }
            _loc3_.visitorPopularity += _loc5_ + (Math.random() * _loc6_ - 2 * _loc6_);
         }
         moodDialogAppear();
      }
      
      internal function enterBoothCheck(param1:VisitorEvent) : void
      {
      }
      
      public function payTime(param1:Number, param2:MovieClip = null) : void
      {
         var _loc3_:* = _world;
         var _loc4_:* = null;
         if(this.parent != null)
         {
            _loc4_ = _loc3_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y - this.theBody.height)));
         }
         _loc3_.addCash(param1,_loc4_);
         if(param2 != null)
         {
            param2.revenue += param1;
         }
         _currentCash -= param1;
      }
      
      internal function getBoughtTotal() : Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc2_ < itemBoughtNumberList.length)
         {
            _loc1_ += itemBoughtNumberList[_loc2_] * itemBoughtPriceList[_loc2_];
            _loc2_++;
         }
         return _loc1_;
      }
      
      internal function getBoughtItem() : Number
      {
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         while(_loc2_ < itemBoughtNumberList.length)
         {
            _loc1_ += itemBoughtNumberList[_loc2_];
            _loc2_++;
         }
         return _loc1_;
      }
      
      internal function checkExtraBrokenBooth() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(!(_currentDestination is Hall || _currentDestination is FacilityTerrace))
         {
            if(_currentDestination != null)
            {
               if(visitTime > 5)
               {
                  _loc1_ = root;
                  if(_loc1_.dayPassed > 7)
                  {
                     _loc2_ = 10 * (0.3 * _loc1_.numberCountryData());
                     _loc3_ = _world;
                     if(_loc3_.checkUpgradeByName("Generator Set"))
                     {
                        _loc2_ = 5;
                     }
                     if(Calculate.chance(_loc2_))
                     {
                        _currentDestination.boothBroken += (Math.random() * 5 + 5) / (75 * _currentDestination.boothLevel);
                     }
                  }
               }
            }
         }
      }
      
      internal function visitingProgress() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:Array = null;
         var _loc13_:* = undefined;
         var _loc14_:* = undefined;
         var _loc15_:* = undefined;
         var _loc1_:* = _world;
         if(_visiting)
         {
            if(visitTime > 0)
            {
               checkExtraBrokenBooth();
               checkOnSupermarket();
               checkOnIceCreamTick();
               checkOnCafeTick();
               checkOnAtmTick();
               checkOnHallTick();
               checkOnTerrace();
               checkBoothBroken();
               if(visitTime > 5)
               {
                  if(!(_currentDestination is FacilityTerrace || _currentDestination is FacilityTerrace))
                  {
                     if(!(_currentDestination is FacilityATM || _currentDestination is BoothIceCream))
                     {
                        if(_currentDestination is BoothCinema || _currentDestination is BoothArcade)
                        {
                           mood += (Math.random() * 3 + 2) / 5;
                        }
                        else if(_currentDestination is BoothCafe)
                        {
                           mood += (Math.random() * 3 + 2) / 10;
                        }
                        if(_loc1_.gameHour >= DefaultSetting.HOUR_OPEN && _loc1_.gameHour < DefaultSetting.HOUR_CLOSE)
                        {
                           if(_currentDestination != null)
                           {
                              if(!(_currentDestination is BoothCinema || _currentDestination is BoothArcade))
                              {
                                 _loc2_ = Math.floor((1.2 * _mood + 0.8 * BoothList.getBoughtChance(Utility.getClass(_currentDestination))) / 2 * 0.8);
                                 if(_currentDestination is BoothBurger || _currentDestination is BoothSteak)
                                 {
                                    if(_loc1_.checkUpgradeByName("Wagyu Red Meat"))
                                    {
                                       _loc2_ *= _loc2_ * 1.2;
                                    }
                                 }
                                 if(_currentDestination is BoothBoutique)
                                 {
                                    if(_loc1_.checkUpgradeByName("Cool Mannequin"))
                                    {
                                       _loc2_ *= _loc2_ * 1.2;
                                    }
                                 }
                                 if(_currentDestination is BoothCafe || _currentDestination is BoothCake || _currentDestination is BoothCandy)
                                 {
                                    if(_loc1_.checkUpgradeByName("Royal Sugar"))
                                    {
                                       _loc2_ *= _loc2_ * 1.2;
                                    }
                                 }
                                 if(_currentDestination is BoothGadget)
                                 {
                                    if(_loc1_.haveSpecialVisitorOf(VisitorSteveWork))
                                    {
                                       _loc2_ *= _loc2_ * 1.5;
                                    }
                                 }
                                 _loc3_ = 1 + _loc1_.popularity / 150;
                                 if(this as VisitorSpecial)
                                 {
                                    _loc3_ *= 1.5;
                                 }
                                 _loc2_ = getRealBoughtChance(_currentDestination,Math.min(95,_loc2_ * _loc3_));
                                 if(Calculate.chance(Math.max(_loc2_,5)))
                                 {
                                    _loc4_ = Math.floor(Math.random() * 4 * _loc3_) + 1;
                                    _loc5_ = getPriceOf(_currentDestination);
                                    _loc6_ = _loc4_;
                                    while(_currentCash - getBoughtTotal() < _loc4_ * _loc5_ && _loc4_ > 0)
                                    {
                                       _loc4_--;
                                       searchATMChance += 1 / _loc6_ * 100;
                                    }
                                    if(_loc4_ == 0)
                                    {
                                       searchATMChance = 100;
                                       visitTime = 5;
                                    }
                                    else
                                    {
                                       visitTime += Math.floor(Math.random() * 2) + 1;
                                       mood += (Math.random() * 3 + 2) / 5;
                                       itemBoughtNumberList.push(_loc4_);
                                       itemBoughtPriceList.push(_loc5_);
                                    }
                                 }
                              }
                              else if(visitTime < 25)
                              {
                                 _loc7_ = BoothList.getBoughtChance(Utility.getClass(_currentDestination));
                                 _loc8_ = BoothList.getItemTreshold(Utility.getClass(_currentDestination));
                                 if(Calculate.chance(_loc7_ * (_loc8_ / (_loc8_ + visitTreshold))))
                                 {
                                    if(_currentDestination is BoothArcade)
                                    {
                                       _loc4_ = 1;
                                       _loc5_ = getPriceOf(_currentDestination);
                                       if(_currentCash - getBoughtTotal() < _loc4_ * _loc5_)
                                       {
                                          searchATMChance = 100;
                                          visitTime = 5;
                                       }
                                       else
                                       {
                                          payTime(_loc4_ * _loc5_,_currentDestination);
                                          visitTime += Math.floor(Math.random() * 1.5) + 0.5;
                                          visitTime = Math.min(24,visitTime);
                                       }
                                    }
                                    else
                                    {
                                       visitTime += Math.floor(Math.random() * 2) + 1;
                                       visitTime = Math.min(24,visitTime);
                                    }
                                    var _loc17_:* = visitTreshold + 1;
                                    visitTreshold = _loc17_;
                                 }
                              }
                              else if(visitTime == 25)
                              {
                                 if(_currentDestination is BoothCinema)
                                 {
                                    if(_currentCash - getPriceOf(_currentDestination) < 0)
                                    {
                                       searchATMChance = 100;
                                       visitTime = 5;
                                    }
                                    else
                                    {
                                       payTime(getPriceOf(_currentDestination),_currentDestination);
                                    }
                                 }
                              }
                              else if(visitTime == 28)
                              {
                                 if(_currentDestination is BoothCinema)
                                 {
                                    if(this is VisitorSteveWork || Boolean(_loc1_.haveSpecialVisitorOf(VisitorSteveWork)) && Boolean(Calculate.chance(30)))
                                    {
                                       if(_currentCash - getPriceOf(_currentDestination) >= getPriceOf(_currentDestination))
                                       {
                                          payTime(getPriceOf(_currentDestination),_currentDestination);
                                       }
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               _loc17_ = int(visitTime - 1);
               visitTime = _loc17_;
            }
            else if(_currentDestination is Hall || _currentDestination.body != null)
            {
               if(_currentDestination is Hall)
               {
                  exitBooth(_currentDestination);
               }
               else
               {
                  _loc9_ = new Point();
                  if(_currentDestination is BoothSupermarket)
                  {
                     _loc10_ = 0;
                     while(_loc10_ < _currentDestination.queue.length)
                     {
                        _loc11_ = _currentDestination.queue[_loc10_].indexOf(this);
                        if(_loc11_ in _currentDestination.queue[_loc10_])
                        {
                           _currentDestination.queue[_loc10_].splice(_loc11_,1);
                           break;
                        }
                        _loc10_++;
                     }
                     supermarketCashier = false;
                     exitBooth(_currentDestination);
                  }
                  else if(_currentDestination is BoothIceCream || _currentDestination is BoothCafe || _currentDestination is FacilityATM || _currentDestination is FacilityTerrace)
                  {
                     exitBooth(_currentDestination);
                  }
                  else
                  {
                     _loc12_ = new Array();
                     _loc10_ = 0;
                     while(_currentDestination.body.getChildByName("exit" + _loc10_))
                     {
                        _loc13_ = _currentDestination.body.getChildByName("exit" + _loc10_);
                        _loc12_.push(_loc13_);
                        _loc10_++;
                     }
                     if(_loc12_.length > 0)
                     {
                        _loc14_ = Math.floor(Math.random() * _loc12_.length);
                        _loc9_ = _loc1_.globalToLocal(_loc12_[_loc14_].parent.localToGlobal(new Point(_loc12_[_loc14_].x,_loc12_[_loc14_].y)));
                        _loc15_ = _currentDestination.body.getChildByName("exitDoor" + _loc14_);
                        if(_loc15_ != null)
                        {
                           _loc15_.addEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
                           _loc15_.openTheDoor();
                        }
                     }
                     else
                     {
                        _loc9_ = _loc1_.globalToLocal(_currentDestination.body.localToGlobal(new Point(_currentDestination.body.enterance.x,_currentDestination.body.enterance.y)));
                        _currentDestination.addEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
                        _currentDestination.openTheDoor();
                     }
                     this.x = _loc9_.x;
                     this.y = _loc9_.y;
                  }
               }
               _visiting = false;
            }
         }
      }
      
      internal function getRealBoughtChance(param1:MovieClip, param2:Number) : Number
      {
         var _loc3_:* = BoothList.getItemTreshold(Utility.getClass(param1));
         var _loc4_:* = getBoughtItem();
         if(this is VisitorMeleeCyrus)
         {
            _loc4_ += 5;
         }
         if(this is VisitorKezya)
         {
            _loc4_ += 2;
         }
         var _loc5_:* = _loc3_ / (_loc4_ + _loc3_);
         // 9.10 et.5: concorrencia - mais lojas do mesmo tipo dividem a chance de compra
         var _loc6_:* = _world;
         var _loc7_:* = _loc6_.boothList;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc11_:* = Utility.getClass(param1);
         while(_loc9_ < _loc7_.length)
         {
            if(_loc7_[_loc9_] is _loc11_)
            {
               _loc8_++;
            }
            _loc9_++;
         }
         var _loc10_:* = Math.max(DefaultSetting.BUY_COMPETITION_FLOOR,1 - DefaultSetting.DEMAND_COMPETITION_PENALTY * (_loc8_ - 1));
         var _loc12_:* = param1.priceModifier;
         if(_loc12_ == undefined || _loc12_ == null)
         {
            _loc12_ = 1;
         }
         var _loc13_:* = Math.max(DefaultSetting.PRICE_ELASTICITY_MIN,Math.min(DefaultSetting.PRICE_ELASTICITY_MAX,2 - _loc12_));
         return param2 * _loc5_ * _loc10_ * _loc13_;
      }
      
      internal function getPriceOf(param1:MovieClip) : Number
      {
         var _loc2_:* = BoothList.getAverageItemPriceByType(Utility.getClass(param1),param1.boothLevel - 1);
         if(!(param1 is BoothCinema))
         {
            _loc2_ += Math.round(Math.random() * _loc2_ / 10 - _loc2_ / 20);
         }
         var _loc3_:* = _world;
         var _loc4_:* = 1 + _loc3_.popularity / 150;
         var _loc5_:* = param1.priceModifier;
         if(_loc5_ == undefined || _loc5_ == null)
         {
            _loc5_ = 1;
         }
         return Math.round(_loc2_ * _loc4_ * _loc5_);
      }
      
      internal function checkOnTerrace() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc1_:* = _world;
         if(_currentDestination is FacilityTerrace)
         {
            _loc2_ = _currentDestination.visitorSit.indexOf(this);
            if(_meetFriend == null)
            {
               if(visitTime > 5)
               {
                  this.mood += 0.1;
                  if(Calculate.chance((100 - _mood) / 100 * 80))
                  {
                     this.mood += Math.random() * 0.5 + 1;
                     visitTime += 3;
                  }
                  if(_mood >= 60)
                  {
                     if(Calculate.chance((_mood - 60) / 40 * 80 + 20))
                     {
                        visitTime = 5;
                     }
                  }
                  if(_loc1_.gameHour >= DefaultSetting.HOUR_CLOSE - 1 || _loc1_.gameHour < DefaultSetting.HOUR_OPEN)
                  {
                     visitTime = 0;
                  }
                  else if(!_currentDestination.hasConversation)
                  {
                     if(Calculate.chance(60))
                     {
                        if(this as VisitorNormal)
                        {
                           _loc3_ = new Array();
                           _loc4_ = 0;
                           _loc5_ = _currentDestination.visitorSit.length;
                           if(_loc2_ < 4)
                           {
                              _loc5_ = 4;
                           }
                           else
                           {
                              _loc4_ = 4;
                           }
                           _loc6_ = _loc4_;
                           while(_loc6_ < _loc5_)
                           {
                              _loc7_ = _currentDestination.visitorSit[_loc6_];
                              if(Boolean(_loc7_ != null && _loc7_ != this && _loc7_ as VisitorNormal && _loc7_.meetFriend == null) && Boolean(terraceConv.indexOf(_loc7_) < 0) && Boolean(_loc7_.canConverence()))
                              {
                                 _loc3_.push(_currentDestination.visitorSit[_loc6_]);
                              }
                              _loc6_++;
                           }
                           if(_loc3_.length > 0)
                           {
                              _loc8_ = Math.floor(Math.random() * _loc3_.length);
                              if(_loc3_[_loc8_].visiting)
                              {
                                 _meetFriend = _loc3_[_loc8_];
                                 _loc3_[_loc8_].meetFriend = this;
                                 _loc1_.addConversation(this,_loc3_[_loc8_],"Terrace",_currentDestination);
                                 _loc3_[_loc8_].addTerraceConv(this);
                                 terraceConv.push(_loc3_[_loc8_]);
                              }
                           }
                        }
                     }
                  }
               }
            }
            else
            {
               var _loc10_:int = int(visitTime + 1);
               visitTime = _loc10_;
            }
         }
      }
      
      public function canConverence() : Boolean
      {
         return visitTime > 5;
      }
      
      public function addTerraceConv(param1:MovieClip) : void
      {
         if(terraceConv.indexOf(param1) < 0)
         {
            terraceConv.push(param1);
         }
      }
      
      internal function checkOnSupermarket() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         if(visitTime <= 5)
         {
            if(_currentDestination is BoothSupermarket)
            {
               if(!supermarketCashier)
               {
                  _loc2_ = _currentDestination.queue[0];
                  _loc3_ = 1;
                  while(_loc3_ < _currentDestination.queue.length)
                  {
                     if(_loc2_.length > _currentDestination.queue[_loc3_].length)
                     {
                        _loc2_ = _currentDestination.queue[_loc3_];
                     }
                     else if(_loc2_.length == _currentDestination.queue[_loc3_].length)
                     {
                        if(Calculate.chance(50))
                        {
                           _loc2_ = _currentDestination.queue[_loc3_];
                        }
                     }
                     _loc3_++;
                  }
                  this.dirrection = RIGHT;
                  _loc2_.push(this);
                  _loc4_ = _currentDestination.queue.indexOf(_loc2_);
                  supermarketCashier = true;
                  _loc5_ = _currentDestination.body.getChildByName("exit" + _loc4_);
                  this.x = _loc5_.x;
                  this.y = _loc5_.y;
                  supermarketQueue = _loc2_;
                  boughtPriceTotal = 0;
               }
               else
               {
                  _loc6_ = supermarketQueue.indexOf(this);
                  if(_loc6_ == 0)
                  {
                     this.visible = true;
                     if(itemBoughtNumberList.length > 0)
                     {
                        if(visitTime < 5 - (3 - _currentDestination.boothLevel))
                        {
                           _loc7_ = itemBoughtNumberList.shift() * itemBoughtPriceList.shift();
                           boughtPriceTotal += _loc7_;
                           visitTime = 5;
                        }
                     }
                     else if(visitTime == 1)
                     {
                        payTime(boughtPriceTotal,_currentDestination);
                     }
                  }
                  else
                  {
                     mood -= (Math.random() * 2 + 1) / 30;
                     visitTime = 5;
                  }
               }
            }
         }
      }
      
      internal function checkOnIceCream() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         if(visiting)
         {
            _loc1_ = _world;
            if(visitTime > 0)
            {
               if(_currentDestination is BoothIceCream)
               {
                  this.dirrection = RIGHT;
                  _loc2_ = _currentDestination.visitorList.indexOf(this);
                  if(_loc2_ == 0)
                  {
                     visitTime = 5;
                     if(!_currentDestination.hasEventListener(BoothEvent.ICE_CREAM_SERVE))
                     {
                        _loc3_ = Math.floor(Math.random() * 10) + 1;
                        _loc4_ = getPriceOf(_currentDestination);
                        if(_loc1_.checkUpgradeByName("Royal Sugar"))
                        {
                           _loc3_ += Math.round(Math.random() * 5);
                        }
                        while(_loc3_ > 0 && _currentCash < _loc3_ * _loc4_)
                        {
                           _loc3_--;
                        }
                        _currentDestination.serveTime = _loc3_ * 5;
                        itemBoughtNumberList.push(_loc3_);
                        itemBoughtPriceList.push(_loc4_);
                        _currentDestination.addEventListener(BoothEvent.ICE_CREAM_SERVE,hasServe);
                     }
                  }
                  if(_currentDestination.body != null)
                  {
                     _loc5_ = _currentDestination.body.enterance;
                     if(_loc5_ != null)
                     {
                        _loc6_ = _loc1_.globalToLocal(_loc5_.parent.localToGlobal(new Point(_loc5_.x,_loc5_.y)));
                        _loc7_ = _loc6_.x - _loc2_ * 24;
                        if(_onFloor != null && _loc7_ < _onFloor.x - _onFloor.width / 2 + 5)
                        {
                           _loc7_ = _onFloor.x - _onFloor.width / 2 + 5;
                        }
                        if(this.x < _loc7_)
                        {
                           if(this.currentLabel != "Walk")
                           {
                              this.gotoAndStop("Walk");
                           }
                           ++this.x;
                        }
                        else
                        {
                           if(this.currentLabel != "Standby")
                           {
                              this.gotoAndStop("Standby");
                           }
                           this.x = _loc7_;
                        }
                     }
                  }
               }
            }
         }
      }
      
      internal function checkOnIceCreamTick() : void
      {
         var _loc1_:* = undefined;
         if(_currentDestination is BoothIceCream)
         {
            _loc1_ = _currentDestination.visitorList.indexOf(this);
            if(_loc1_ == 0)
            {
               mood += (Math.random() * 3 + 2) / 15;
            }
            else
            {
               mood -= (Math.random() * 2 + 3) / 20;
            }
         }
      }
      
      internal function checkOnCafeTick() : void
      {
         if(visitTime > 0)
         {
            if(_currentDestination is BoothCafe)
            {
               if(Calculate.chance(40))
               {
                  if(Calculate.chance(50))
                  {
                     if(this.currentLabel != "Standby")
                     {
                        this.gotoAndStop("Standby");
                     }
                  }
                  else
                  {
                     if(this.currentLabel != "Walk")
                     {
                        this.gotoAndStop("Walk");
                     }
                     if(Calculate.chance(30))
                     {
                        if(_dirrection == RIGHT)
                        {
                           this.dirrection = LEFT;
                        }
                        else
                        {
                           this.dirrection = RIGHT;
                        }
                     }
                  }
               }
            }
         }
      }
      
      internal function checkOnCafe() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(visiting)
         {
            _loc1_ = _world;
            if(visitTime > 0)
            {
               if(_currentDestination is BoothCafe)
               {
                  if(_currentDestination.body)
                  {
                     _loc2_ = _currentDestination.body.enterance;
                     if(_loc2_ != null)
                     {
                        if(this.x <= _loc2_.x - _loc2_.width / 2)
                        {
                           this.dirrection = RIGHT;
                        }
                        else if(this.x >= _loc2_.x + _loc2_.width / 2)
                        {
                           this.dirrection = LEFT;
                        }
                     }
                  }
                  if(this.currentLabel == "Walk")
                  {
                     this.x += this.scaleX;
                  }
               }
            }
         }
      }
      
      internal function checkOnAtm() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(_visiting)
         {
            _loc1_ = _world;
            if(visitTime > 0)
            {
               if(_currentDestination is FacilityATM)
               {
                  if(_currentDestination.body != null)
                  {
                     if(_currentDestination.queue.indexOf(this) < 0)
                     {
                        if(_currentDestination.body != null)
                        {
                           _loc2_ = _currentDestination.body.enterance;
                           if(_loc2_ != null)
                           {
                              if(this.x <= _loc2_.x - _loc2_.width / 2)
                              {
                                 this.dirrection = RIGHT;
                              }
                              else if(this.x >= _loc2_.x + _loc2_.width / 2)
                              {
                                 this.dirrection = LEFT;
                              }
                           }
                        }
                     }
                     else
                     {
                        _loc3_ = _currentDestination.queue.indexOf(this);
                        if(_currentDestination.body != null)
                        {
                           _loc4_ = _currentDestination.body.getChildByName("queue" + (_loc3_ + 1));
                           if(_loc4_ != null)
                           {
                              if(!_loc4_.hitTestObject(this.theBody))
                              {
                                 if(this.x < _loc4_.x)
                                 {
                                    this.dirrection = RIGHT;
                                 }
                                 else if(this.x > _loc4_.x)
                                 {
                                    this.dirrection = LEFT;
                                 }
                                 if(this.currentLabel != "Walk")
                                 {
                                    this.gotoAndStop("Walk");
                                 }
                              }
                              else
                              {
                                 if(!takeMoney)
                                 {
                                    takeMoney = true;
                                    takeMoneySymbol = new legenddialoguebox();
                                    takeMoneySymbol.iconClip = new legendtakemoney();
                                    takeMoneySymbol.relation = this;
                                    _loc1_.addDialogBox(takeMoneySymbol);
                                 }
                                 if(this.currentLabel != "Standby")
                                 {
                                    this.gotoAndStop("Standby");
                                 }
                              }
                           }
                        }
                     }
                  }
                  if(this.currentLabel == "Walk")
                  {
                     this.x += this.scaleX;
                  }
               }
            }
         }
      }
      
      internal function checkOnAtmTick() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(_visiting)
         {
            _loc1_ = _world;
            if(visitTime > 0)
            {
               if(_currentDestination is FacilityATM)
               {
                  if(_currentDestination.queue.indexOf(this) < 0)
                  {
                     if(Calculate.chance(40))
                     {
                        if(Calculate.chance(50))
                        {
                           if(this.currentLabel != "Standby")
                           {
                              this.gotoAndStop("Standby");
                           }
                        }
                        else
                        {
                           if(this.currentLabel != "Walk")
                           {
                              this.gotoAndStop("Walk");
                           }
                           if(Calculate.chance(30))
                           {
                              if(_dirrection == RIGHT)
                              {
                                 this.dirrection = LEFT;
                              }
                              else
                              {
                                 this.dirrection = RIGHT;
                              }
                           }
                        }
                     }
                     _loc2_ = _currentDestination.queue;
                     _loc3_ = _currentDestination.visitorList.indexOf(this);
                     if(_loc3_ == 0 || _loc3_ == 1)
                     {
                        if(_loc2_[0] == null && _loc2_[1] == null)
                        {
                           _loc4_ = Math.floor(Math.random() * _loc2_.length);
                           _loc2_[_loc4_] = this;
                        }
                        else
                        {
                           if(_loc2_[0] == null)
                           {
                              _loc2_[0] = this;
                           }
                           if(_loc2_[1] == null)
                           {
                              _loc2_[1] = this;
                           }
                        }
                     }
                     else
                     {
                        mood -= (Math.random() * 2 + 3) / 20;
                     }
                  }
                  else
                  {
                     if(visitTime < 5)
                     {
                        visitTime = 5;
                     }
                     if(takeMoney)
                     {
                        if(!takeMoneyProgress)
                        {
                           cashTarget = Math.floor((Math.random() * 30 + 50) * (_initialCash / 100) / 10) * 10;
                           takeMoneyDelay = Math.round((5 + Math.floor(cashTarget / 50)) / _currentDestination.boothLevel);
                           takeMoneyProgress = true;
                        }
                        else if(takeMoneyDelay > 0)
                        {
                           var _loc6_:Number = takeMoneyDelay - 1;
                           takeMoneyDelay = _loc6_;
                        }
                        else
                        {
                           if(takeMoneySymbol != null)
                           {
                              takeMoneySymbol.parent.removeChild(takeMoneySymbol);
                              takeMoneySymbol = null;
                           }
                           _currentCash += cashTarget;
                           searchATMChance = 0;
                           _visiting = false;
                           exitBooth(_currentDestination);
                        }
                     }
                  }
               }
            }
         }
      }
      
      internal function checkOnHall() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(visiting)
         {
            _loc1_ = _world;
            if(visitTime > 0)
            {
               if(_currentDestination is Hall)
               {
                  _loc2_ = _currentDestination.hallBody.enterance;
                  if(this.x <= _loc2_.x - _loc2_.width / 2)
                  {
                     if(_currentDestination.currentEvent == BoothHall.LIVE_CONCERT && dance)
                     {
                        this.dirrection = LEFT;
                     }
                     else
                     {
                        this.dirrection = RIGHT;
                     }
                  }
                  else if(this.x >= _loc2_.x + _loc2_.width / 2)
                  {
                     if(_currentDestination.currentEvent == BoothHall.LIVE_CONCERT && dance)
                     {
                        this.dirrection = RIGHT;
                     }
                     else
                     {
                        this.dirrection = LEFT;
                     }
                  }
                  if(this.currentLabel == "Walk")
                  {
                     if(!(_currentDestination.currentEvent == BoothHall.LIVE_CONCERT && dance))
                     {
                        this.x += this.scaleX * _speed;
                     }
                     else
                     {
                        this.x -= this.scaleX;
                     }
                  }
               }
            }
         }
      }
      
      internal function checkOnHallTick() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         if(visitTime > 0)
         {
            if(_currentDestination is Hall)
            {
               if(_currentDestination.boothOpen)
               {
                  if(Calculate.chance(40))
                  {
                     if(Calculate.chance(50))
                     {
                        if(this.currentLabel != "Standby")
                        {
                           this.gotoAndStop("Standby");
                        }
                        if(!(this as VisitorSpecial))
                        {
                           if(_currentDestination.currentEvent == BoothHall.LIVE_CONCERT)
                           {
                              if(_statification >= 3)
                              {
                                 if(Calculate.chance(40))
                                 {
                                    dance = true;
                                    if(_dialogBox == null)
                                    {
                                       addLegend(legendmoodhappy);
                                    }
                                 }
                                 else
                                 {
                                    dance = false;
                                 }
                              }
                           }
                           else
                           {
                              dance = false;
                           }
                        }
                     }
                     else
                     {
                        if(this.currentLabel != "Walk")
                        {
                           this.gotoAndStop("Walk");
                        }
                        if(Calculate.chance(30))
                        {
                           if(_dirrection == RIGHT)
                           {
                              this.dirrection = LEFT;
                           }
                           else
                           {
                              this.dirrection = RIGHT;
                           }
                        }
                        if(!(this as VisitorSpecial))
                        {
                           if(_currentDestination.currentEvent == BoothHall.LIVE_CONCERT)
                           {
                              if(Calculate.chance(10))
                              {
                                 dance = true;
                              }
                              else
                              {
                                 dance = false;
                              }
                           }
                           else
                           {
                              dance = false;
                           }
                        }
                     }
                  }
                  if(_currentDestination.currentEvent == BoothHall.LIVE_CONCERT)
                  {
                     if(this.currentLabel == "Standby")
                     {
                        if(dance)
                        {
                           if(_dirrection == RIGHT)
                           {
                              this.dirrection = LEFT;
                           }
                           else
                           {
                              this.dirrection = RIGHT;
                           }
                        }
                     }
                  }
                  if(visitTime <= 5)
                  {
                     if(_currentDestination.currentEvent == BoothHall.CAR_SHOW)
                     {
                        if(itemBoughtNumberList.length == 0)
                        {
                           _loc1_ = 1;
                           _loc2_ = _currentDestination.getItemPrice();
                           _loc3_ = 0;
                           _loc4_ = _currentCash - getBoughtTotal();
                           _loc5_ = _loc1_ * _loc2_;
                           if(_loc4_ >= _loc5_)
                           {
                              if(_loc4_ >= _loc5_ * 2)
                              {
                                 _loc3_ = 70;
                              }
                              else
                              {
                                 _loc3_ = (_loc5_ - _loc4_) / _loc4_ * 70;
                              }
                              if(Calculate.chance(_mood / 100 * _loc3_))
                              {
                                 itemBoughtNumberList.push(_loc1_);
                                 itemBoughtPriceList.push(_loc2_);
                              }
                           }
                        }
                     }
                  }
                  else
                  {
                     if(_currentDestination.currentEvent == BoothHall.ELEC_EXPO)
                     {
                        _loc1_ = 1;
                        _loc2_ = _currentDestination.getItemPrice();
                        _loc7_ = 0;
                        _loc4_ = _currentCash - getBoughtTotal();
                        _loc5_ = _loc1_ * _loc2_;
                        if(_loc4_ >= _loc5_)
                        {
                           if(_loc4_ >= _loc5_ * 2)
                           {
                              _loc7_ = 80;
                           }
                           else
                           {
                              _loc7_ = (_loc5_ - _loc4_) / _loc4_ * 80;
                           }
                           _loc8_ = _loc7_ * (_mood / 100) * (3 / (getBoughtItem() + 3));
                           if(Calculate.chance(_loc8_))
                           {
                              itemBoughtNumberList.push(_loc1_);
                              itemBoughtPriceList.push(_loc2_);
                           }
                        }
                     }
                     _loc6_ = 2 / (2 + visitTreshold);
                     if(_currentDestination.currentEvent == BoothHall.LIVE_CONCERT)
                     {
                        if(Calculate.chance(60 * _loc6_))
                        {
                           visitTreshold += 2;
                           visitTime -= Math.floor(Math.random() * 2) + 1;
                           if(visitTime < 5)
                           {
                              visitTime = 5;
                           }
                           this.mood += (Math.random() * 2.5 + 1) * (1.5 + _currentDestination.boothLevel / 2);
                        }
                     }
                     else if(_currentDestination.currentEvent == BoothHall.ORCHESTRA)
                     {
                        if(Calculate.chance(75 * _loc6_))
                        {
                           visitTreshold += 5;
                           visitTime -= Math.floor(Math.random() * 3) + 1;
                           if(visitTime < 5)
                           {
                              visitTime = 5;
                           }
                           this.mood += (Math.random() * 3.5 + 1) * (2.5 + _currentDestination.boothLevel / 2);
                        }
                     }
                     else if(Calculate.chance(50 * _loc6_))
                     {
                        var _loc10_:Number = visitTreshold + 1;
                        visitTreshold = _loc10_;
                        if(_currentDestination.currentEvent == BoothHall.ELEC_EXPO)
                        {
                           visitTime += Math.floor(Math.random() * 2) + 1;
                        }
                        else
                        {
                           visitTime += Math.floor(Math.random() * 1) + 0.5;
                        }
                        this.mood += Math.random() * 1.2 + 0.5;
                     }
                  }
               }
               else
               {
                  visitTime = 0;
               }
            }
         }
      }
      
      internal function hasServe(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _visiting = false;
         visitTime = 5;
         var _loc3_:* = 0;
         while(itemBoughtNumberList.length > 0 && itemBoughtPriceList.length > 0)
         {
            _loc3_ += itemBoughtNumberList.shift() * itemBoughtPriceList.shift();
         }
         exitBooth(_currentDestination);
         payTime(_loc3_,_loc2_);
         _loc2_.removeEventListener(BoothEvent.ICE_CREAM_SERVE,hasServe);
      }
      
      internal function checkTrash() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(_dialogBox == null)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.trashList.length)
            {
               _loc3_ = _loc1_.trashList[_loc2_];
               if(this.theBody.hitTestObject(_loc3_.trashHitBody))
               {
                  if(Calculate.chance(_loc3_.trashLevel <= 10 ? 0 : Number(_loc3_.trashLevel)))
                  {
                     mood -= _loc3_.trashLevel / 10;
                     if(Boolean(this as VisitorNormal) && Boolean(_loc1_.getConversationNumberOnScreen() < 5) && Calculate.chance(_loc3_.trashLevel <= 20 ? 0 : (_loc3_.trashLevel - 20) / 4))
                     {
                        addConversation("eeeeew!!!");
                     }
                     else
                     {
                        addLegend(legenditsdirty);
                     }
                     break;
                  }
               }
               _loc2_++;
            }
         }
      }
      
      internal function checkElectricityProblem() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = _world;
         if(_dialogBox == null)
         {
            _loc2_ = _loc1_.boothList.concat(_loc1_.atmList);
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc3_];
               if(_loc4_.boothOpen)
               {
                  if(_loc4_.boothIsBroken)
                  {
                     if(this.theBody.hitTestObject(_loc4_.colArea))
                     {
                        if(Calculate.chance(75))
                        {
                           mood -= (Math.random() * 2 + 3) / 3;
                           addLegend(legendelectricityproblem);
                           break;
                        }
                     }
                  }
               }
               _loc3_++;
            }
         }
      }
      
      internal function checkIdle() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(_dialogBox == null)
         {
            _loc1_ = _world;
            _loc2_ = _loc1_.main;
            if(_loc1_.checkUpgradeByName("Da Vinci\'s Art"))
            {
               mood += Math.random() * 0.5 + 0.5;
            }
            if(!_goHome)
            {
               if(_currentDestination == null && restRoomTarget == null)
               {
                  if(_destinationTargetList.length > 0)
                  {
                     if(Calculate.chance(10))
                     {
                        mood -= (Math.random() * 2 + 1) / 9;
                        if(BoothList.GENERAL_STORE_LIST.indexOf(destinationTargetList[0]) >= 0)
                        {
                           addLegend(legendneedmoreshop);
                        }
                        else if(BoothList.FOOD_CENTER_LIST.indexOf(destinationTargetList[0]) >= 0)
                        {
                           addLegend(legendhungry);
                        }
                        else if(BoothList.ENTERTAINMENT_LIST.indexOf(destinationTargetList[0]) >= 0)
                        {
                           addLegend(legendneedentertainment);
                        }
                     }
                  }
                  else
                  {
                     mood += Math.random() * 0.2;
                  }
               }
               else
               {
                  _loc3_ = restRoomTarget != null ? restRoomTarget.onFloor : (_currentDestination != null ? _currentDestination.onFloor : null);
                  if(_loc3_ != onFloor && transportTarget == null)
                  {
                     if(transportProblem >= 5)
                     {
                        if(Calculate.chance(10))
                        {
                           mood -= (Math.random() * 2 + 2) / 8;
                           var _loc5_:Number = transportProblem + 1;
                           transportProblem = _loc5_;
                           if(Calculate.chance(transportProblem * 0.5))
                           {
                              _loc1_.visitorPopularity -= Math.random() * 2 + 1;
                           }
                           if(Boolean(this.theBody.hitTestObject(_loc2_.screenArea)) && Boolean(_loc1_.getConversationNumberOnScreen() < 5) && Calculate.chance(transportProblem * 0.5))
                           {
                              addConversation(ConversationList.getSingleConversation(this,ConversationList.TRANSPORT_PROBLEM));
                           }
                           else
                           {
                              addLegend(legendneedmoreelevator);
                           }
                        }
                     }
                  }
                  else
                  {
                     _loc5_ = transportProblem - 1;
                     transportProblem = _loc5_;
                  }
               }
            }
            else if(onFloor != null && transportTarget == null)
            {
               if(transportProblem >= 5)
               {
                  if(Calculate.chance(10))
                  {
                     mood -= (Math.random() * 2 + 2) / 8;
                     _loc5_ = transportProblem + 1;
                     transportProblem = _loc5_;
                     if(Calculate.chance(transportProblem * 0.5))
                     {
                        _loc1_.visitorPopularity -= Math.random() * 2 + 1;
                     }
                     if(Boolean(this.theBody.hitTestObject(_loc2_.screenArea)) && Boolean(_loc1_.getConversationNumberOnScreen() < 5) && Calculate.chance(transportProblem * 0.5))
                     {
                        addConversation(ConversationList.getSingleConversation(this,ConversationList.CANT_GO_HOME));
                     }
                     else
                     {
                        addLegend(legendneedmoreelevator);
                     }
                  }
               }
            }
            else
            {
               _loc5_ = transportProblem - 1;
               transportProblem = _loc5_;
            }
         }
      }
      
      internal function moodManipulation() : void
      {
         if(this.insideMall())
         {
            if(!(_insideBooth || _rideElevator || _rideEscalator))
            {
               if(_meetFriend == null)
               {
                  checkEntertainer();
                  if(entertainerOnView == null)
                  {
                     checkTrash();
                     checkElectricityProblem();
                     checkIdle();
                  }
               }
               else if(entertainerOnView != null)
               {
                  entertainerOnView = null;
               }
            }
            else if(entertainerOnView != null)
            {
               entertainerOnView = null;
            }
         }
      }
      
      internal function checkEntertainer() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = _world;
         if(!_goHome && restRoomTarget == null)
         {
            if(entertainerOnView == null)
            {
               if(this.restRoomPercentage < 70)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc1_.entertainerList.length)
                  {
                     _loc3_ = _loc1_.entertainerList[_loc2_];
                     if(_loc3_.funArea.hitTestObject(this.theBody))
                     {
                        if(_loc3_.dancing)
                        {
                           _loc4_ = (100 - _mood) / 100 * 75 + 5;
                           if(Calculate.chance(_loc4_))
                           {
                              entertainerOnView = _loc3_;
                              this.walk = false;
                           }
                        }
                     }
                     _loc2_++;
                  }
               }
            }
            else if(Boolean(entertainerOnView.dancing) && Boolean(!entertainerOnView.goHome) && !(_rideElevator || _rideEscalator || _insideBooth))
            {
               this.dirrection = entertainerOnView.x < this.x ? LEFT : RIGHT;
               this.mood += 0.5 + entertainerOnView.employeeLevel * 0.5;
            }
            else
            {
               entertainerOnView = null;
            }
         }
      }
      
      internal function addLegend(param1:Class) : void
      {
         var _loc2_:* = _world;
         var _loc3_:* = new legenddialoguebox();
         _loc3_.iconClip = new param1();
         _loc3_.relation = this;
         _loc3_.delay = 7;
         _loc2_.addDialogBox(_loc3_);
      }
      
      internal function addConversation(param1:String) : Object
      {
         var _loc2_:* = _world;
         var _loc3_:* = new LegendDialogTextBox();
         _loc3_.animate = true;
         _loc3_.text = param1;
         _loc3_.relation = this;
         _loc3_.delay = 7;
         _loc2_.addDialogBox(_loc3_);
         return _loc3_;
      }
      
      internal function EnterTheBooth(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.boothOpen)
         {
            if(_loc2_.boothIsBroken)
            {
               lastBrokenBoothReport = _loc2_;
               searchDestination();
               if(!_walk)
               {
                  this.walk = true;
               }
            }
            else if(_loc2_.maxCapacity())
            {
               lastFullBoothReport = _loc2_;
               searchDestination();
               if(!_walk)
               {
                  this.walk = true;
               }
            }
            else if(!(_loc2_ is Hall) || _loc2_ is Hall && _currentCash >= _loc2_.getTicketPrice())
            {
               enterBooth(_loc2_);
            }
            else
            {
               searchATMChance = 99;
               searchDestination();
            }
         }
         else
         {
            searchDestination();
         }
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
         _loc2_.closeTheDoor();
      }
      
      internal function enterBooth(param1:MovieClip) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(!(param1 is BoothIceCream || param1 is BoothCafe || param1 is FacilityATM || param1 is Hall || param1 is FacilityTerrace))
         {
            this.visible = false;
         }
         _visiting = true;
         visitTreshold = 0;
         visitTime = 30;
         if(param1 is BoothCafe || param1 is FacilityATM || param1 is Hall || param1 is BoothSupermarket)
         {
            _loc3_ = param1.extraContainer.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
            this.x = _loc3_.x;
            this.y = _loc3_.y;
            param1.extraContainer.addChild(this);
         }
         if(param1 is Hall)
         {
            payTime(param1.getTicketPrice(),param1);
         }
         if(param1 is FacilityTerrace)
         {
            _loc4_ = new Array();
            _loc5_ = 0;
            while(_loc5_ < param1.visitorSit.length)
            {
               if(param1.visitorSit[_loc5_] == null)
               {
                  _loc4_.push(param1.chairList[_loc5_]);
               }
               _loc5_++;
            }
            if(_loc4_.length > 0)
            {
               _loc6_ = Math.floor(Math.random() * _loc4_.length);
               param1.visitorSit[param1.chairList.indexOf(_loc4_[_loc6_])] = this;
               this.walk = false;
               this.scaleX = 1;
               this.x = 0;
               this.y = 0;
               _loc4_[_loc6_].addChild(this);
               this.gotoAndStop("Sit");
            }
         }
         _currentDestination = param1;
         var _loc2_:* = _currentDestination.visitorList.indexOf(this);
         if(_loc2_ < 0)
         {
            _currentDestination.visitorList.push(this);
         }
         _insideBooth = true;
         ++param1.visitorVisit;
         dispatchEvent(new VisitorEvent(VisitorEvent.ENTER_BOOTH,param1));
      }
      
      public function exitBooth(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = _world;
         this.visible = true;
         if(_destinationTargetList.length > 0)
         {
            _destinationTargetList.shift();
         }
         var _loc3_:* = param1.visitorList.indexOf(this);
         if(_loc3_ >= 0)
         {
            param1.visitorList.splice(_loc3_,1);
         }
         if(param1 is BoothCafe || param1 is FacilityATM || param1 is Hall || param1 is BoothSupermarket || param1 is FacilityTerrace || param1 is FacilitySubway)
         {
            _loc4_ = _loc2_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
            this.x = _loc4_.x;
            this.y = _loc4_.y;
            _loc5_ = _loc2_.basementList.indexOf(_onFloor);
            if(_loc5_ >= 0)
            {
               _loc2_.containerBVisitor[_loc5_].addChild(this);
            }
            else
            {
               _loc2_.containerVisitor[_loc2_.floorList.indexOf(_onFloor) + 1].addChild(this);
            }
         }
         if(param1 is FacilityTerrace)
         {
            param1.visitorSit[param1.visitorSit.indexOf(this)] = null;
         }
         if(param1 is FacilityATM)
         {
            _loc6_ = param1.queue.indexOf(this);
            if(_loc6_ in param1.queue)
            {
               param1.queue[_loc6_] = null;
            }
         }
         takeMoney = false;
         takeMoneyProgress = false;
         if(param1 is Hall)
         {
            justVisit = true;
            visitedHall = true;
         }
         _insideBooth = false;
         visitorComment = "";
         searchDestination();
         if(visitorComment == "")
         {
            visitorComment = ConversationList.getSingleConversation(this,ConversationList.getConversationDestinationArray(this));
         }
         this.walk = true;
         dispatchEvent(new VisitorEvent(VisitorEvent.EXIT_BOOTH,param1));
      }
      
      internal function ExitTheBooth(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         exitBooth(_currentDestination);
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
         var _loc3_:* = param1.target;
         if(!(_loc3_ is Booth))
         {
            _loc3_.closeTheDoor();
         }
      }
      
      internal function CheckRestroomDestination(param1:VisitorEvent) : void
      {
         var _loc2_:* = undefined;
         if(!(_goHome || _insideBooth))
         {
            if(_restRoomPercentage > 70)
            {
               if(restRoomTarget != null)
               {
                  restRoomTarget.removeEventListener(BoothEvent.DESTROYED,restRoomTargetIsDestroyed);
               }
               _loc2_ = restRoomTarget;
               restRoomTarget = searchRestRoom();
               if(restRoomTarget == null)
               {
                  if(_currentDestination != null)
                  {
                     _currentDestination.removeEventListener(BoothEvent.DESTROYED,destinationIsDestroyed);
                  }
                  _currentDestination = null;
                  goHome = true;
                  if(_loc2_ != null)
                  {
                     visitorComment = ConversationList.getSingleConversation(this,ConversationList.getNotFoundRestroomArray(this));
                  }
                  floorTarget = null;
               }
               else
               {
                  restRoomTarget.addEventListener(BoothEvent.DESTROYED,restRoomTargetIsDestroyed);
                  floorTarget = restRoomTarget.onFloor;
                  if(restRoomTarget.onFloor == _onFloor)
                  {
                     waitingElevator = false;
                     transportTarget = null;
                  }
               }
            }
         }
         if(!_walk)
         {
            this.walk = true;
         }
      }
      
      public function get visiting() : Boolean
      {
         return _visiting;
      }
      
      public function set gender(param1:Boolean) : void
      {
         _gender = param1;
      }
      
      public function get gender() : Boolean
      {
         return _gender;
      }
      
      public function get bodyPerimeter() : MovieClip
      {
         return _bodyPerimeter;
      }
      
      public function set friendList(param1:Array) : void
      {
         _friendList = param1;
      }
      
      public function get friendList() : Array
      {
         return _friendList;
      }
      
      public function set meetFriend(param1:MovieClip) : void
      {
         _meetFriend = param1;
      }
      
      public function get meetFriend() : MovieClip
      {
         return _meetFriend;
      }
      
      public function needToGo() : Boolean
      {
         return _restRoomPercentage >= 85;
      }
      
      public function set currentCash(param1:Number) : void
      {
         _currentCash = param1;
      }
      
      public function get currentCash() : Number
      {
         return _currentCash;
      }
      
      public function set restRoomPercentage(param1:Number) : void
      {
         _restRoomPercentage = param1;
      }
      
      public function get restRoomPercentage() : Number
      {
         return _restRoomPercentage;
      }
      
      public function set initialCash(param1:Number) : void
      {
         _initialCash = param1;
      }
      
      public function get initialCash() : Number
      {
         return _initialCash;
      }
      
      public function set destinationTargetList(param1:Array) : void
      {
         _destinationTargetList = param1;
      }
      
      public function get destinationTargetList() : Array
      {
         return _destinationTargetList;
      }
      
      public function set favoriteList(param1:Array) : void
      {
         _favoriteList = param1;
      }
      
      public function get favoriteList() : Array
      {
         return _favoriteList;
      }
      
      public function set statification(param1:int) : void
      {
         _statification = param1;
      }
      
      public function get statification() : int
      {
         return _statification;
      }
      
      public function set restRoomTarget(param1:MovieClip) : void
      {
         _restRoomTarget = param1;
      }
      
      public function get restRoomTarget() : MovieClip
      {
         return _restRoomTarget;
      }
      
      public function set transportProblem(param1:Number) : void
      {
         _transportProblem = Math.max(0,Math.min(100,param1));
      }
      
      public function get transportProblem() : Number
      {
         return _transportProblem;
      }
      
      override public function set mood(param1:Number) : void
      {
         var _loc2_:* = _world;
         var _loc3_:* = param1 - _mood;
         if(_loc3_ > 0)
         {
            if(_loc2_.checkUpgradeByName("Basement Lv 3"))
            {
               _loc3_ += _loc3_ * 0.5;
            }
         }
         else if(_loc3_ < 0)
         {
            if(_loc2_.checkUpgradeByName("Amazing LCD TV"))
            {
               _loc3_ += _loc3_ * 0.5;
            }
         }
         param1 = _mood + _loc3_;
         super.mood = param1;
      }
      
      public function set mayHaveCar(param1:Boolean) : void
      {
         _mayHaveCar = param1;
      }
      
      public function get mayHaveCar() : Boolean
      {
         return _mayHaveCar;
      }
      
      public function set visitorComment(param1:String) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _visitorComment = param1;
         if(_visitorComment != "" && !_rideCar)
         {
            _loc2_ = _world;
            _loc3_ = _loc2_.main;
            if(_meetFriend == null)
            {
               if(this.theBody.hitTestObject(_loc3_.screenArea))
               {
                  _loc4_ = _visitorComment.replace(/&sp/g,"\n");
                  if(this as VisitorSpecial)
                  {
                     if((this.goHome || Calculate.chance(30)) && (dialogBox == null || !(dialogBox as DialogTextBox)))
                     {
                        addConversation(_loc4_);
                     }
                  }
                  else if(_loc2_.getConversationNumberOnScreen() < 5 && Calculate.chance(10) && dialogBox == null)
                  {
                     addConversation(_loc4_);
                  }
               }
            }
         }
      }
      
      public function get visitorComment() : String
      {
         return _visitorComment;
      }
      
      public function set visitorName(param1:String) : void
      {
         _visitorName = param1;
      }
      
      public function get visitorName() : String
      {
         return _visitorName;
      }
      
      public function set specialVisitorFans(param1:Array) : void
      {
         _specialVisitorFans = param1;
      }
      
      public function get specialVisitorFans() : Array
      {
         return _specialVisitorFans;
      }
   }
}