package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class StaffEntertainer extends Employee
   {
      
      public var body:MovieClip;
      
      public var hitBody:MovieClip;
      
      public var funArea:MovieClip;
      
      internal var _model:uint;
      
      internal var danceDelay:uint;
      
      internal var danceProgress:uint;
      
      internal var _dancing:Boolean;
      
      public function StaffEntertainer()
      {
         super();
         bodyClip = body;
         theBody = hitBody;
         _speed = 2;
         _runModifier = 1;
         _model = 0;
         danceDelay = 0;
         danceProgress = 0;
         _dancing = false;
         lastFrame = 0;
         this.funArea.visible = false;
         addEventListener(ShopFrameEvent.ENTER_SOME_FRAME,checkRandomModel);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = _world;
         lastFrame = this.bodyClip.currentFrame;
         if(_model == 0 || _model > this.totalFrames)
         {
            this.gotoAndStop(Math.ceil(Math.random() * this.totalFrames));
         }
         else
         {
            this.gotoAndStop(_model);
         }
         floorTarget = _onFloor;
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         addEventListener(Event.ENTER_FRAME,WalkingCheck);
         addEventListener(VisitorEvent.AFTER_FLASHING_PROMOTE,checkStatusOnUpgrade);
         addEventListener(VisitorEvent.STAMINA_UPDATE,checkCurrentCondition);
         addEventListener(MouseEvent.CLICK,EmployeeOnClick);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
         checkAround();
         super.tick(param1);
      }
      
      override internal function checkStamina() : void
      {
         super.checkStamina();
         if(_dancing)
         {
            this.stamina -= (Math.random() * 0.9 + 0.6) / _employeeLevel;
         }
         if(this.stamina <= 0)
         {
            dancing = false;
         }
      }
      
      internal function checkAround() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = _world;
         if(!recovery && this.insideMall())
         {
            if(!(_rideElevator || _rideEscalator || _insideBooth || _goHome))
            {
               if(danceDelay > 0)
               {
                  if(!_dancing)
                  {
                     var _loc7_:Number = danceDelay - 1;
                     danceDelay = _loc7_;
                  }
                  else if(danceProgress > 0)
                  {
                     _loc7_ = danceProgress - 1;
                     danceProgress = _loc7_;
                     _loc2_ = Math.random() * 0.5;
                     if(_loc1_.checkUpgradeByName("Motivation"))
                     {
                        _loc2_ *= 1.2;
                     }
                     experience += _loc2_;
                     this.parent.addChild(this);
                  }
                  else
                  {
                     dancing = false;
                  }
               }
               else
               {
                  _loc3_ = _loc1_.visitorList.concat(_loc1_.visitorVillainList);
                  _loc4_ = 0;
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.length)
                  {
                     if(!(Boolean(_loc3_[_loc5_].insideBooth) || Boolean(_loc3_[_loc5_].rideElevator) || Boolean(_loc3_[_loc5_].rideEscalator)))
                     {
                        if(this.funArea.hitTestObject(_loc3_[_loc5_].theBody))
                        {
                           _loc4_ += (100 - _loc3_[_loc5_].mood) / 100 * 20;
                           _loc3_[_loc5_].mood += 0.1;
                        }
                     }
                     _loc5_++;
                  }
                  if(Calculate.chance(Math.min(_loc4_,80)))
                  {
                     doDancing();
                  }
               }
            }
         }
         if(goHome)
         {
            this.dancing = false;
         }
      }
      
      internal function doDancing() : void
      {
         if(Calculate.chance(_stamina / 100 * 80))
         {
            this.dancing = true;
            danceDelay = 15;
            danceProgress = 20;
            floorTarget = _onFloor;
         }
      }
      
      internal function checkRandomModel(param1:ShopFrameEvent) : void
      {
         bodyClip = this.body;
         bodyClip.gotoAndStop(lastFrame);
         this.walk = _walk;
      }
      
      override protected function movingWhenWalk() : void
      {
         if(!_dancing)
         {
            super.movingWhenWalk();
         }
      }
      
      public function set model(param1:uint) : void
      {
         _model = param1;
      }
      
      public function get model() : uint
      {
         return _model;
      }
      
      public function getModelType() : String
      {
         return this.currentLabel;
      }
      
      public function set dancing(param1:Boolean) : void
      {
         var _loc2_:* = undefined;
         _dancing = param1;
         if(_dancing)
         {
            _loc2_ = Math.floor(Math.random() * 2);
            if(_loc2_ == 0)
            {
               bodyClip.gotoAndStop("Spin Dance");
            }
            else
            {
               bodyClip.gotoAndStop("Flap");
            }
         }
         else
         {
            this.walk = _walk;
         }
      }
      
      public function get dancing() : Boolean
      {
         return _dancing;
      }
      
      override public function set walk(param1:Boolean) : void
      {
         _walk = param1;
         if(!_dancing)
         {
            if(_walk && !recovery)
            {
               if(bodyClip.currentLabel != "Walk")
               {
                  bodyClip.gotoAndStop("Walk");
               }
            }
            else if(bodyClip.currentLabel != "Standby")
            {
               bodyClip.gotoAndStop("Standby");
            }
         }
      }
      
      public function changeModel() : void
      {
         var _loc1_:* = [];
         var _loc2_:* = 1;
         while(_loc2_ <= this.totalFrames)
         {
            if(_loc2_ != this.currentFrame)
            {
               _loc1_.push(_loc2_);
            }
            _loc2_++;
         }
         lastFrame = this.bodyClip.currentFrame;
         this.gotoAndStop(_loc1_[Math.floor(Math.random() * _loc1_.length)]);
      }
      
      override public function get doSomething() : Boolean
      {
         _doSomething = _dancing;
         return _doSomething;
      }
      
      override public function clearAllDestination() : void
      {
         _rideEscalator = false;
         _rideElevator = false;
         _insideBooth = false;
         _dancing = false;
         danceProgress = 0;
         clearDestination();
      }
   }
}

