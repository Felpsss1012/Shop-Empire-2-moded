package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import greensock.TweenLite;
   
   public class Bandit extends HumanObject
   {
      
      internal var _stealing:Boolean;
      
      internal var _hiding:Boolean;
      
      internal var _arrested:Boolean;
      
      internal var _securityLocked:Array;
      
      internal var _securityChase:Array;
      
      internal var hideCtr:int;
      
      internal var stealTime:int;
      
      internal var stealBountyTime:int;
      
      internal var stolenBooth:Array = new Array();
      
      internal var swapDelay:int;
      
      internal var cancelEnterElevatorDelay:int;
      
      internal var breakLock:MovieClip;
      
      internal var _bounty:Number;
      
      internal var boothBounty:Number;
      
      internal var vision:Object;
      
      internal var theRoot:Object;
      
      protected var _experienceCarrier:Number;
      
      public function Bandit()
      {
         super();
         stop();
         _speed = 3;
         _runModifier = 2;
         _stealing = false;
         _arrested = false;
         this.alpha = 0.6;
         _hiding = true;
         _securityLocked = new Array();
         _securityChase = new Array();
         _experienceCarrier = 10;
         _bounty = 0;
         boothBounty = 0;
         hideCtr = 0;
         stealTime = 30;
         stealBountyTime = stealTime - 5;
         theBody = this.getChildByName("hitBody");
         vision = this.getChildByName("sight");
         swapDelay = 0;
         cancelEnterElevatorDelay = 0;
         breakLock = null;
         addEventListener(Event.ENTER_FRAME,WalkingCheck);
         addEventListener(VisitorEvent.REACH_EDGE,SwapDirrection);
         addEventListener(VisitorEvent.BECOMES_ENTER_ELEVATOR,CheckWhenEnterElevator);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         var _loc3_:* = _world;
         searchDestination();
         _loc3_.addEventListener(ShopGameEvent.UPDATE,tick);
         addEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         _loc3_.main.addEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
      }
      
      internal function gameplayRemoved(param1:Event) : void
      {
         var _loc2_:* = _world;
         _loc2_.main.removeEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
         removeEventListener(Event.ENTER_FRAME,WalkingCheck);
         removeEventListener(VisitorEvent.REACH_EDGE,SwapDirrection);
         removeEventListener(VisitorEvent.BECOMES_ENTER_ELEVATOR,CheckWhenEnterElevator);
         _loc2_.removeEventListener(ShopGameEvent.UPDATE,tick);
         removeEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         addEventListener(Event.ADDED_TO_STAGE,initAgain);
      }
      
      internal function initAgain(param1:Event) : void
      {
         var _loc2_:* = _world;
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         addEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         addEventListener(Event.ENTER_FRAME,WalkingCheck);
         addEventListener(VisitorEvent.REACH_EDGE,SwapDirrection);
         addEventListener(VisitorEvent.BECOMES_ENTER_ELEVATOR,CheckWhenEnterElevator);
         removeEventListener(Event.ADDED_TO_STAGE,initAgain);
         _loc2_.main.addEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
      }
      
      internal function CheckWhenEnterElevator(param1:VisitorEvent) : void
      {
         var _loc6_:* = undefined;
         var _loc2_:* = param1.booth;
         var _loc3_:* = false;
         var _loc4_:* = null;
         var _loc5_:* = 0;
         while(_loc5_ < _loc2_.visitorList.length)
         {
            _loc6_ = _loc2_.visitorList[_loc5_];
            if(_loc6_ is CrewSecurity)
            {
               _loc3_ = true;
               if(!_loc6_.action)
               {
                  _loc4_ = _loc6_;
                  break;
               }
            }
            _loc5_++;
         }
         if(_loc3_)
         {
            if(_loc4_ != null)
            {
               _loc4_.catchTheBandit(this);
               _loc4_.forcedExit = true;
            }
            else
            {
               waitingElevator = false;
               cancelEnterElevatorDelay = 5;
               transportTarget = null;
               _running = true;
               if(_dirrection == LEFT)
               {
                  this.dirrection = RIGHT;
               }
               else
               {
                  this.dirrection = LEFT;
               }
               this.walk = true;
            }
         }
      }
      
      internal function SwapDirrection(param1:VisitorEvent) : void
      {
         if(_dirrection == LEFT)
         {
            this.dirrection = RIGHT;
         }
         else
         {
            this.dirrection = LEFT;
         }
         swapDelay = 10;
      }
      
      internal function searchDestination() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = _world;
         if(_loc1_ != null)
         {
            if(Calculate.chance(Math.max(100 - stolenBooth.length * 20,10)))
            {
               _loc2_ = _loc1_.boothList.concat(_loc1_.atmList);
               _loc3_ = new Array();
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  if(stolenBooth.indexOf(_loc2_[_loc4_]) < 0)
                  {
                     _loc3_.push(_loc2_[_loc4_]);
                  }
                  _loc4_++;
               }
               if(_loc3_.length > 0)
               {
                  _loc5_ = Math.floor(Math.random() * _loc3_.length);
                  _currentDestination = _loc3_[_loc5_];
               }
               else
               {
                  goHome = true;
                  _currentDestination = null;
               }
            }
            else
            {
               goHome = true;
               _currentDestination = null;
            }
         }
      }
      
      override internal function beginEnterBooth() : void
      {
         _currentDestination.addEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
         _currentDestination.banditList.push(this);
         breakLock = new legenddialoguebox();
         breakLock.iconClip = new legendlockbreaking();
         breakLock.relation = this;
         var _loc1_:* = _world;
         _loc1_.addDialogBox(breakLock);
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         if(!_arrested)
         {
            if(_stealing)
            {
               stealingProgress();
            }
            else
            {
               chaseCheck();
               hidingCheck();
               openDoorCheck();
               worldTimeCheck();
            }
         }
      }
      
      override protected function removeTick(param1:VisitorEvent) : void
      {
         super.removeTick(param1);
         removeEventListener(VisitorEvent.REACH_EDGE,SwapDirrection);
      }
      
      override protected function movingWhenWalk() : void
      {
         var _loc1_:* = undefined;
         if(_securityChase.length > 0)
         {
            if(!_walk)
            {
               this.walk = true;
            }
         }
         if(_walk && !_insideBooth)
         {
            _loc1_ = 0;
            if(_running)
            {
               _loc1_ = _runModifier;
            }
            this.x += this.scaleX * (_speed + _loc1_);
            if(_securityChase.length <= 0)
            {
               limitnessMove();
            }
            checkEdge();
         }
      }
      
      internal function chaseCheck() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = _world;
         if(!(_rideElevator || stealing))
         {
            if(cancelEnterElevatorDelay > 0)
            {
               var _loc6_:int = int(cancelEnterElevatorDelay - 1);
               cancelEnterElevatorDelay = _loc6_;
            }
            _loc2_ = 0;
            while(_loc2_ < _loc1_.securityList.length)
            {
               _loc3_ = _loc1_.securityList[_loc2_];
               if(!(Boolean(_loc3_.rideElevator) || Boolean(_loc3_.goHome)))
               {
                  _loc4_ = _securityLocked.indexOf(_loc3_);
                  if(_loc4_ < 0)
                  {
                     if(_loc3_.hitBody.hitTestObject(this.vision))
                     {
                        _securityLocked.push(_loc3_);
                     }
                  }
               }
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < _securityLocked.length)
            {
               _loc3_ = _securityLocked[_loc2_];
               if(_loc3_.banditLocked.indexOf(this) >= 0)
               {
                  if(_securityChase.indexOf(_loc3_) < 0)
                  {
                     _securityChase.push(_loc3_);
                  }
               }
               _loc2_++;
            }
         }
      }
      
      internal function getStolenBountyOf(param1:MovieClip) : Number
      {
         var _loc2_:* = 0;
         if(!(param1 is FacilityATM))
         {
            _loc2_ = BoothList.getAverageItemPriceByType(Utility.getClass(param1),param1.boothLevel - 1);
            _loc2_ += Math.round(Math.random() * _loc2_ / 10 - _loc2_ / 20);
         }
         else
         {
            _loc2_ = 50;
         }
         var _loc3_:* = _world;
         return Math.round(_loc2_ * (1 + _loc3_.popularity / 150));
      }
      
      internal function stealingProgress() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(_stealing && _currentDestination.banditInside.indexOf(this) >= 0)
         {
            _loc1_ = _world;
            if(stealTime > 0 && !_loc1_.alarmTrigger)
            {
               var _loc6_:int = int(stealTime - 1);
               stealTime = _loc6_;
               if(Calculate.chance(30))
               {
                  _loc2_ = Math.floor(Math.random() * 3) - 1;
                  stealTime += _loc2_;
                  if(_loc2_ > 0)
                  {
                     _currentDestination.boothBroken += (Math.random() * 15 + 5) / (10 * _currentDestination.boothLevel);
                     _currentDestination.dispatchEvent(new BoothEvent(BoothEvent.BECOMES_ROBBED,_currentDestination.boothLevel));
                     boothBounty += Math.floor(Math.random() * 4 + 1) * getStolenBountyOf(_currentDestination);
                  }
               }
               if(stealTime <= stealBountyTime)
               {
                  _currentDestination.boothBroken += (Math.random() * 15 + 5) / (10 * _currentDestination.boothLevel);
                  _currentDestination.dispatchEvent(new BoothEvent(BoothEvent.BECOMES_ROBBED,_currentDestination.boothLevel));
                  boothBounty += Math.floor(Math.random() * 4 + 1) * getStolenBountyOf(_currentDestination);
                  stealBountyTime -= 5;
               }
            }
            else
            {
               _loc3_ = _currentDestination.body.enterance;
               _loc4_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               if(stolenBooth.indexOf(_currentDestination) < 0)
               {
                  stolenBooth.push(_currentDestination);
               }
               this.x = _loc4_.x;
               this.y = _loc4_.y;
               _currentDestination.addEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
               _currentDestination.openTheDoor();
               _stealing = false;
               stealTime = 30;
               stealBountyTime = stealTime - 5;
            }
         }
      }
      
      internal function stopEnterBooth() : void
      {
         if(breakLock != null && breakLock.parent != null)
         {
            breakLock.parent.removeChild(breakLock);
            breakLock = null;
         }
      }
      
      internal function worldTimeCheck() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(!(_insideBooth || _rideElevator || _rideEscalator))
         {
            _loc1_ = _world;
            if((_loc1_.gameHour >= 5 || _loc1_.gameHour >= 4 && _loc1_.gameMinute >= 30) && _loc1_.gameHour < DefaultSetting.HOUR_CLOSE)
            {
               if(_currentDestination != null)
               {
                  _loc2_ = _currentDestination.banditList.indexOf(this);
                  if(_loc2_ >= 0)
                  {
                     _currentDestination.banditList.splice(_loc2_,1);
                     stopEnterBooth();
                  }
                  _currentDestination.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
               }
               goHome = true;
               _currentDestination = null;
               floorTarget = null;
            }
         }
      }
      
      internal function openDoorCheck() : void
      {
         if(_currentDestination != null)
         {
            if(_currentDestination.banditList.indexOf(this) >= 0)
            {
               if(_currentDestination.lockedDoor > 0)
               {
                  --_currentDestination.lockedDoor;
                  if(_currentDestination.lockedDoor <= 0)
                  {
                     _currentDestination.openTheDoor();
                  }
               }
            }
         }
      }
      
      internal function hidingCheck() : void
      {
         var _loc1_:* = _world;
         if(Boolean(_loc1_.alarmTrigger || _currentDestination != null && _currentDestination.banditList.indexOf(this) >= 0) || Boolean(_rideElevator) || _securityChase.length > 0)
         {
            if(_hiding)
            {
               hiding = false;
            }
         }
         else if(!_hiding)
         {
            if(hideCtr > 0)
            {
               var _loc3_:int = int(hideCtr - 1);
               hideCtr = _loc3_;
            }
            else
            {
               hiding = true;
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
                  removeEventListener(Event.ENTER_FRAME,WalkingCheck);
                  break;
               }
               if(!_arrested)
               {
                  if(!_stealing)
                  {
                     if(!_rideElevator)
                     {
                        if(!(Boolean(_loc2_.alarmTrigger) || _securityChase.length > 0 || cancelEnterElevatorDelay > 0))
                        {
                           lookingBoothProgress();
                           goHomeProgress();
                        }
                     }
                     if(securityChase.length <= 0)
                     {
                        swapDelay = 0;
                        lookingTransportProgress();
                        waitingElevatorProgress();
                     }
                     runAwayProgress();
                  }
                  movingWhenWalk();
               }
               _loc3_++;
            }
         }
      }
      
      override internal function limitnessMove() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = _world;
         if(transportTarget == null && !_rideElevator && !((_goHome || _loc1_.alarmTrigger || _securityChase.length > 0) && _onFloor == null))
         {
            _loc2_ = null;
            if(_onFloor == null)
            {
               _loc2_ = _loc1_.floorList[0];
            }
            else
            {
               _loc3_ = _loc1_.floorList.indexOf(_onFloor);
               if(_loc3_ >= 0)
               {
                  if(_loc3_ + 1 in _loc1_.floorList)
                  {
                     _loc2_ = _loc1_.floorList[_loc3_ + 1];
                  }
               }
            }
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
      
      internal function searchNearestPursuer() : MovieClip
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = _world;
         var _loc3_:* = null;
         var _loc4_:* = _loc2_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
         var _loc5_:* = _loc2_.floorList.indexOf(_onFloor);
         var _loc6_:* = 0;
         while(_loc6_ < _securityChase.length)
         {
            _loc7_ = _securityChase[_loc6_];
            if(_loc3_ == null)
            {
               _loc3_ = _loc7_;
            }
            else if(_loc3_.onFloor == _onFloor)
            {
               _loc8_ = _loc2_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc9_ = _loc2_.globalToLocal(_loc7_.parent.localToGlobal(new Point(_loc7_.x,_loc7_.y)));
               if(_loc3_.hitBody.hitTestObject(this.vision))
               {
                  if(_loc7_.hitBody.hitTestObject(this.vision))
                  {
                     if(Math.abs(_loc4_.x - _loc8_.x) > Math.abs(_loc4_.x - _loc9_.x))
                     {
                        _loc3_ = _loc7_;
                     }
                  }
               }
               else if(_loc7_.hitBody.hitTestObject(this.vision))
               {
                  _loc3_ = _loc7_;
               }
               else if(Math.abs(_loc4_.x - _loc8_.x) > Math.abs(_loc4_.x - _loc9_.x))
               {
                  _loc3_ = _loc7_;
               }
            }
            else if(_loc7_.onFloor == _onFloor)
            {
               _loc3_ = _loc7_;
            }
            else
            {
               _loc10_ = _loc2_.floorList.indexOf(_loc10_);
               _loc11_ = _loc2_.floorList.indexOf(_loc11_);
               if(Math.abs(_loc11_ - _loc5_) > Math.abs(_loc10_ - _loc5_))
               {
                  _loc3_ = _loc7_;
               }
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      internal function runAwayProgress() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         if(!_rideElevator)
         {
            _loc1_ = _world;
            checkSecurityOutRange();
            if(swapDelay > 0)
            {
               var _loc7_:int = int(swapDelay - 1);
               swapDelay = _loc7_;
            }
            if(_securityChase.length > 0)
            {
               running = true;
               _loc2_ = searchNearestPursuer();
               if(_loc2_ != null)
               {
                  if(!(Boolean(_loc2_.rideElevator) || Boolean(_loc2_.examine)))
                  {
                     waitingElevator = false;
                     if(transportTarget is FacilityElevator)
                     {
                        transportTarget = null;
                     }
                     if(_currentDestination != null)
                     {
                        _loc3_ = _currentDestination.banditList.indexOf(this);
                        if(_loc3_ >= 0)
                        {
                           _currentDestination.banditList.splice(_loc3_,1);
                           stopEnterBooth();
                        }
                     }
                     if(swapDelay <= 0)
                     {
                        if(!_rideEscalator)
                        {
                           if(_loc2_.x < this.x)
                           {
                              if(_dirrection != RIGHT)
                              {
                                 swapDelay = 10;
                                 this.dirrection = RIGHT;
                              }
                           }
                           else if(_loc2_.x > this.x)
                           {
                              if(_dirrection != LEFT)
                              {
                                 swapDelay = 10;
                                 this.dirrection = LEFT;
                              }
                           }
                        }
                        else
                        {
                           _loc4_ = this.parent.globalToLocal(_loc2_.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y)));
                           if(_loc4_.x > this.x)
                           {
                              if(this.scaleX == 1)
                              {
                                 swapDelay = 10;
                              }
                              this.scaleX = -1;
                           }
                           else if(_loc4_.x < this.y)
                           {
                              if(this.scaleX == -1)
                              {
                                 swapDelay = 10;
                              }
                              this.scaleY = 1;
                           }
                        }
                     }
                     if(!rideElevator)
                     {
                        if(!_walk)
                        {
                           this.walk = true;
                        }
                     }
                  }
               }
            }
            else if(_loc1_.alarmTrigger)
            {
               if(_currentDestination != null)
               {
                  _loc5_ = _currentDestination.banditList.indexOf(this);
                  if(_loc5_ >= 0)
                  {
                     _currentDestination.banditList.splice(_loc5_,1);
                     stopEnterBooth();
                  }
                  _currentDestination.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
               }
               running = true;
               floorTarget = null;
               if(!_rideElevator)
               {
                  if(!waitingElevator)
                  {
                     if(!_walk)
                     {
                        this.walk = true;
                     }
                  }
                  else if(_onFloor == null)
                  {
                     waitingElevator = false;
                     transportTarget = null;
                  }
               }
            }
            else if(cancelEnterElevatorDelay <= 0)
            {
               running = false;
            }
         }
      }
      
      internal function checkSecurityOutRange() : void
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = new Array();
         var _loc3_:* = _loc1_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y)));
         var _loc4_:* = _loc1_.floorList.indexOf(_onFloor);
         var _loc5_:* = 0;
         while(_loc5_ < _securityLocked.length)
         {
            _loc6_ = _securityLocked[_loc5_];
            if(_securityChase.indexOf(_loc6_) < 0)
            {
               if(_loc6_.onFloor != _onFloor)
               {
                  _loc2_.push(_loc6_);
               }
               else
               {
                  _loc7_ = _loc1_.globalToLocal(_loc6_.parent.localToGlobal(new Point(_loc6_.x,_loc6_.y)));
                  if(!this.vision.hitTestObject(_loc6_.theBody) && Math.abs(_loc7_.x - _loc3_.x) > this.vision.width / 2)
                  {
                     _loc2_.push(_loc6_);
                  }
               }
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _securityChase.length)
         {
            _loc6_ = _securityChase[_loc5_];
            if(_loc6_.banditLocked.indexOf(this) < 0)
            {
               _loc2_.push(_loc6_);
            }
            else
            {
               _loc8_ = _loc1_.floorList.indexOf(_loc6_.onFloor);
               _loc9_ = Math.abs(_loc8_ - _loc4_);
               if(_loc9_ > 1)
               {
                  _loc2_.push(_loc6_);
               }
               else
               {
                  _loc7_ = _loc1_.globalToLocal(_loc6_.parent.localToGlobal(new Point(_loc6_.x,_loc6_.y)));
                  _loc10_ = Math.max(Math.abs(_loc7_ - _loc3_) - _loc9_ * 50,0);
                  if(_loc10_ > _loc6_.sight.width * 2)
                  {
                     _loc2_.push(_loc6_);
                  }
               }
            }
            _loc5_++;
         }
         while(_loc2_.length > 0)
         {
            _loc11_ = _loc2_.pop();
            _loc12_ = _securityLocked.indexOf(_loc11_);
            if(_loc12_ >= 0)
            {
               _securityLocked.splice(_loc12_,1);
            }
            _loc12_ = _securityChase.indexOf(_loc11_);
            if(_loc12_ >= 0)
            {
               _securityChase.splice(_loc12_,1);
            }
         }
      }
      
      internal function EnterTheBooth(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(!_arrested && _securityChase.length <= 0)
         {
            enterBooth(_loc2_);
         }
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
         _loc2_.closeTheDoor();
      }
      
      internal function enterBooth(param1:MovieClip) : void
      {
         this.visible = false;
         _stealing = true;
         _insideBooth = true;
         var _loc2_:* = param1.banditList.indexOf(this);
         if(_loc2_ >= 0)
         {
            param1.banditList.splice(_loc2_,1);
            stopEnterBooth();
         }
         _currentDestination.removeEventListener(BoothEvent.DOOR_OPENED,EnterTheBooth);
         param1.banditInside.push(this);
         dispatchEvent(new VisitorEvent(VisitorEvent.ENTER_BOOTH,param1));
      }
      
      internal function ArrestedCheck(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(this.parent != null)
         {
            _loc2_ = this.getChildByName("body");
            if(_loc2_)
            {
               _loc2_.stop();
               _loc3_ = _world;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.gameSpeed)
               {
                  if(_loc2_.currentLabel == "Disappear")
                  {
                     _loc5_ = _loc3_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y - this.theBody.height)));
                     _loc6_ = getBonus();
                     _loc3_.addCash(_bounty,_loc5_);
                     if(_bounty > _loc3_.miscOutReport)
                     {
                        _loc3_.miscInReport += _bounty - _loc3_.miscOutReport;
                        _loc3_.miscOutReport = 0;
                     }
                     else
                     {
                        _loc3_.miscOutReport -= _bounty;
                     }
                     _loc3_.addBonus(_loc6_,_loc5_);
                  }
                  if(_loc2_.currentFrame >= _loc2_.totalFrames)
                  {
                     removeEventListener(Event.ENTER_FRAME,ArrestedCheck);
                     dispatchEvent(new VisitorEvent(VisitorEvent.ARRESTED));
                     break;
                  }
                  _loc2_.nextFrame();
                  _loc4_++;
               }
            }
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,ArrestedCheck);
         }
      }
      
      internal function getBonus() : Number
      {
         return Math.round(Math.max(10,_bounty / 10));
      }
      
      internal function exitBooth(param1:MovieClip) : void
      {
         var _loc5_:* = undefined;
         var _loc2_:* = _world;
         this.visible = true;
         this.walk = true;
         var _loc3_:* = param1.banditInside.indexOf(this);
         if(_loc3_ >= 0)
         {
            param1.banditInside.splice(_loc3_,1);
         }
         var _loc4_:* = _loc2_.globalToLocal(this.parent.localToGlobal(new Point(this.x,this.y - this.theBody.height)));
         _loc2_.addCash(-boothBounty,_loc4_,false);
         _loc2_.miscOutReport += boothBounty;
         _bounty += boothBounty;
         boothBounty = 0;
         _insideBooth = false;
         searchDestination();
         if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_HIRE_SECURITY) < 0 && _loc2_.securityList.length <= 0)
         {
            if(_bounty > 0)
            {
               _loc5_ = _loc2_.main;
               _loc5_.setNewTutor(Tutorial.TUTOR_HIRE_SECURITY);
               _loc5_.GameInterface.activeCCTV(_loc2_,param1);
            }
         }
         dispatchEvent(new VisitorEvent(VisitorEvent.EXIT_BOOTH,param1));
      }
      
      internal function ExitTheBooth(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         exitBooth(_currentDestination);
         this.hiding = false;
         _loc2_.removeEventListener(BoothEvent.DOOR_OPENED,ExitTheBooth);
         var _loc3_:* = param1.target;
         _loc3_.closeTheDoor();
      }
      
      internal function set hiding(param1:Boolean) : void
      {
         if(param1 && !_hiding)
         {
            TweenLite.to(this,0.2,{"alpha":0.6});
         }
         _hiding = param1;
         if(!_hiding)
         {
            this.alpha = 1;
            hideCtr = 10;
         }
      }
      
      internal function get hiding() : Boolean
      {
         return _hiding;
      }
      
      public function set arrested(param1:Boolean) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _arrested = param1;
         if(_arrested)
         {
            gotoAndStop("Arrested");
            this.hiding = false;
            if(_currentDestination != null)
            {
               _loc4_ = _currentDestination.banditList.indexOf(this);
               if(_loc4_ >= 0)
               {
                  _currentDestination.banditList.splice(_loc4_,1);
                  stopEnterBooth();
               }
            }
            _insideBooth = false;
            if(transportTarget != null && !(_rideElevator || _rideEscalator))
            {
               transportTarget = null;
            }
            _loc2_ = _world;
            _loc3_ = _loc2_.banditList.indexOf(this);
            if(_loc3_ in _loc2_.banditList)
            {
               _loc2_.banditList.splice(_loc3_,1);
            }
            _loc2_.main.removeEventListener(Event.REMOVED_FROM_STAGE,gameplayRemoved);
            removeEventListener(Event.ENTER_FRAME,WalkingCheck);
            removeEventListener(VisitorEvent.REACH_EDGE,SwapDirrection);
            removeEventListener(VisitorEvent.BECOMES_ENTER_ELEVATOR,CheckWhenEnterElevator);
            _loc2_.removeEventListener(ShopGameEvent.UPDATE,tick);
            removeEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
            addEventListener(Event.ENTER_FRAME,ArrestedCheck);
            dispatchEvent(new VisitorEvent(VisitorEvent.BEGIN_ARRESTED));
         }
      }
      
      public function get arrested() : Boolean
      {
         return _arrested;
      }
      
      public function get stealing() : Boolean
      {
         return _stealing;
      }
      
      public function get experienceCarrier() : Number
      {
         return _experienceCarrier;
      }
      
      public function get securityLocked() : Array
      {
         return _securityLocked;
      }
      
      public function get securityChase() : Array
      {
         return _securityChase;
      }
      
      public function get bounty() : Number
      {
         return _bounty;
      }
   }
}

