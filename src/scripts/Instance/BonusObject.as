package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class BonusObject extends ShopEmpireObject
   {
      
      public var idle:MovieClip;
      
      public var taken:MovieClip;
      
      public var coinBody:MovieClip;
      
      internal var speedX:Number;
      
      internal var speedY:Number;
      
      internal var vanishDelay:uint;
      
      internal var _bonusValue:Number;
      
      public function BonusObject()
      {
         super();
         stop();
         this.buttonMode = true;
         this.tabEnabled = false;
         vanishDelay = 30;
      }
      
      override internal function Initialize(param1:Event) : void
      {
         speedY = -Math.round(Math.random() * 2 + 1);
         speedX = Math.round(Math.random() * 4) - 2;
         addEventListener(Event.ENTER_FRAME,moveBonus);
         addEventListener(MouseEvent.MOUSE_OVER,bonusTaken);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      internal function getNearestFloor() : MovieClip
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.floorList.length)
         {
            _loc4_ = _loc2_.floorList[_loc3_];
            if(this.x >= _loc4_.x - _loc4_.width / 2 && this.x <= _loc4_.x + _loc4_.width / 2)
            {
               if(_loc4_.y > this.y)
               {
                  if(_loc1_ == null)
                  {
                     _loc1_ = _loc4_;
                  }
                  else
                  {
                     _loc5_ = Math.abs(this.y - _loc4_.y);
                     _loc6_ = Math.abs(this.y - _loc1_.y);
                     if(_loc5_ < _loc6_)
                     {
                        _loc1_ = _loc4_;
                     }
                  }
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      internal function moveBonus(param1:Event) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.gameSpeed)
         {
            this.x += speedX;
            _loc4_ = getNearestFloor();
            this.y += speedY;
            speedY += 0.5;
            _loc5_ = 0;
            if(_loc4_ != null)
            {
               _loc5_ = _loc4_.y;
            }
            if(this.y >= _loc5_)
            {
               this.y = _loc5_;
               _loc2_.addEventListener(ShopGameEvent.UPDATE,vanishingProgress);
               addEventListener(Event.ENTER_FRAME,vanishingCheck);
               removeEventListener(Event.ENTER_FRAME,moveBonus);
               break;
            }
            _loc3_++;
         }
      }
      
      internal function vanishingProgress(param1:ShopGameEvent) : void
      {
         if(vanishDelay-- <= 0)
         {
            this.parent.removeChild(this);
         }
      }
      
      internal function vanishingCheck(param1:Event) : void
      {
         if(vanishDelay <= 10)
         {
            if(this.alpha == 1)
            {
               this.alpha = 0;
            }
            else
            {
               this.alpha = 1;
            }
         }
      }
      
      internal function removed(param1:Event) : void
      {
         var _loc2_:* = _world;
         _loc2_.removeEventListener(ShopGameEvent.UPDATE,vanishingProgress);
         removeEventListener(Event.ENTER_FRAME,moveBonus);
         removeEventListener(MouseEvent.MOUSE_OVER,bonusTaken);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      internal function bonusTaken(param1:MouseEvent) : void
      {
         var _loc2_:* = _world;
         _loc2_.removeEventListener(ShopGameEvent.UPDATE,vanishingProgress);
         _loc2_.addCash(_bonusValue,new Point(this.x,this.y));
         _loc2_.miscInReport += _bonusValue;
         this.gotoAndStop("taken");
         this.buttonMode = false;
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.alpha = 1;
         removeEventListener(Event.ENTER_FRAME,vanishingCheck);
         removeEventListener(Event.ENTER_FRAME,moveBonus);
         removeEventListener(MouseEvent.MOUSE_OVER,bonusTaken);
         dispatchEvent(new BonusEvent(BonusEvent.TAKEN,_bonusValue));
      }
      
      public function set bonusValue(param1:Number) : void
      {
         _bonusValue = param1;
      }
      
      public function get bonusValue() : Number
      {
         return _bonusValue;
      }
   }
}

