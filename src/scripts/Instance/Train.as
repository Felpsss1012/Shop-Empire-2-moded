package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class Train extends ShopEmpireObject
   {
      
      internal var _carriage:uint;
      
      internal var _passanger:uint;
      
      internal var trainSpeed:Number;
      
      internal var dropDelay:uint;
      
      internal var _trainHeadWidth:Number;
      
      internal var _trainBodyWidth:Number;
      
      internal var _trainBackWidth:Number;
      
      internal var _trainSubway:Object;
      
      internal var arrive:Boolean;
      
      public function Train()
      {
         super();
         _carriage = 0;
         _passanger = 0;
         trainSpeed = 20;
         dropDelay = 5;
         arrive = false;
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc6_:* = undefined;
         var _loc2_:* = 0;
         var _loc3_:* = new TrainHead();
         _loc3_.x = 0;
         _loc3_.y = 0;
         addChild(_loc3_);
         _trainHeadWidth = _loc3_.width;
         _loc2_ += _loc3_.width;
         _trainBodyWidth = 0;
         var _loc4_:* = 0;
         while(_loc4_ < _carriage)
         {
            _loc6_ = new TrainBody();
            _loc6_.x = _loc2_;
            _loc6_.y = 0;
            addChild(_loc6_);
            _loc2_ += _loc6_.width;
            _trainBodyWidth += _loc6_.width;
            _loc4_++;
         }
         var _loc5_:* = new TrainBack();
         _loc5_.x = _loc2_;
         _loc5_.y = 0;
         addChild(_loc5_);
         _trainBackWidth += _loc5_.width;
         addEventListener(Event.ENTER_FRAME,movingTrain);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      internal function movingTrain(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.gameSpeed)
         {
            _loc4_ = this.scaleX == 1 ? -_trainSubway.width / 2 : _trainSubway.width / 2;
            this.x -= trainSpeed * this.scaleX;
            if(_passanger > 0)
            {
               if(Math.abs(this.x + this.width / 2 * this.scaleX) < 60)
               {
                  if(trainSpeed > 0)
                  {
                     if(trainSpeed > 5)
                     {
                        trainSpeed -= 5;
                     }
                     else
                     {
                        var _loc6_:Number = trainSpeed - 1;
                        trainSpeed = _loc6_;
                     }
                  }
                  else if(!arrive)
                  {
                     arrive = true;
                     dropDelay = 5;
                     _loc2_.addEventListener(ShopGameEvent.UPDATE,dropVisitor);
                  }
               }
            }
            else if(trainSpeed < 20)
            {
               if(trainSpeed < 5)
               {
                  _loc6_ = trainSpeed + 1;
                  trainSpeed = _loc6_;
               }
               else
               {
                  trainSpeed += 5;
               }
            }
            if(_loc4_ <= 0)
            {
               if(this.x + this.width < _loc4_)
               {
                  this.parent.removeChild(this);
                  break;
               }
            }
            else if(_loc4_ >= 0)
            {
               if(this.x - this.width > _loc4_)
               {
                  this.parent.removeChild(this);
                  break;
               }
            }
            _loc3_++;
         }
      }
      
      internal function dropVisitor(param1:ShopGameEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(dropDelay > 0)
         {
            var _loc4_:Number = dropDelay - 1;
            dropDelay = _loc4_;
         }
         else
         {
            dispatchEvent(new VisitorEvent(VisitorEvent.TRAIN_DROP_VISITOR));
            _loc2_.removeEventListener(ShopGameEvent.UPDATE,dropVisitor);
            arrive = false;
         }
      }
      
      internal function removed(param1:Event) : void
      {
         _world.removeEventListener(ShopGameEvent.UPDATE,dropVisitor);
         removeEventListener(Event.ENTER_FRAME,movingTrain);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      public function set carriage(param1:uint) : void
      {
         _carriage = param1;
      }
      
      public function get carriage() : uint
      {
         return _carriage;
      }
      
      public function set passanger(param1:uint) : void
      {
         _passanger = param1;
      }
      
      public function get passanger() : uint
      {
         return _passanger;
      }
      
      public function get trainHeadWidth() : Number
      {
         return _trainHeadWidth;
      }
      
      public function get trainBodyWidth() : Number
      {
         return _trainBodyWidth;
      }
      
      public function get trainBackWidth() : Number
      {
         return _trainBackWidth;
      }
      
      public function set trainSubway(param1:Object) : void
      {
         _trainSubway = param1;
      }
      
      public function get trainSubway() : Object
      {
         return _trainSubway;
      }
   }
}

