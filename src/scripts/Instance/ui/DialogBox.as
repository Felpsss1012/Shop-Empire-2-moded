package Instance.ui
{
   import Instance.*;
   import Instance.events.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class DialogBox extends MovieClip
   {
      
      public var iconPosition:MovieClip;
      
      internal var _relation:MovieClip;
      
      internal var _iconClip:MovieClip;
      
      internal var _delay:Number;
      
      internal var ctr:Number;
      
      public function DialogBox()
      {
         super();
         _relation = null;
         _iconClip = null;
         _delay = 0;
         ctr = 0;
         this.visible = false;
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(_relation != null)
         {
            if(_relation.parent != null)
            {
               _loc2_ = this.parent;
               _loc3_ = _loc2_.globalToLocal(_relation.parent.localToGlobal(new Point(_relation.parent.x,_relation.parent.y)));
               this.x = _loc3_.x;
               this.y = _loc3_.y - _relation.theBody.height;
               addEventListener(Event.ENTER_FRAME,correctPosition);
               if(_delay > 0)
               {
                  stage.addEventListener(ShopGameEvent.UPDATE,tick);
               }
               addEventListener(Event.REMOVED_FROM_STAGE,removedFromStage);
            }
         }
      }
      
      internal function removedFromStage(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,correctPosition);
         if(_delay > 0)
         {
            stage.removeEventListener(ShopGameEvent.UPDATE,tick);
         }
      }
      
      internal function correctPosition(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(this.parent != null)
         {
            if(_relation.parent != null)
            {
               this.visible = true;
               _loc2_ = this.parent;
               _loc3_ = _loc2_.globalToLocal(_relation.parent.localToGlobal(new Point(_relation.x,_relation.y)));
               this.x = _loc3_.x;
               this.y = _loc3_.y - _relation.theBody.height;
            }
            else
            {
               this.parent.removeChild(this);
            }
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,correctPosition);
         }
      }
      
      internal function tick(param1:ShopGameEvent) : void
      {
         if(_delay > 0)
         {
            var _loc3_:Number = ctr + 1;
            ctr = _loc3_;
            if(ctr >= _delay)
            {
               stage.removeEventListener(ShopGameEvent.UPDATE,tick);
               this.parent.removeChild(this);
            }
         }
      }
      
      public function set relation(param1:MovieClip) : void
      {
         _relation = param1;
         if(_relation as HumanObject)
         {
            _relation.dialogBox = this;
         }
      }
      
      public function get relation() : MovieClip
      {
         return _relation;
      }
      
      public function set iconClip(param1:MovieClip) : void
      {
         if(_iconClip != null)
         {
            if(getChildByName(_iconClip.name) != null)
            {
               removeChild(_iconClip);
            }
         }
         _iconClip = param1;
         if(_iconClip != null)
         {
            _iconClip.x = iconPosition.x;
            _iconClip.y = iconPosition.y;
            addChild(_iconClip);
         }
      }
      
      public function get iconClip() : MovieClip
      {
         return _iconClip;
      }
      
      public function set delay(param1:Number) : void
      {
         _delay = param1;
         if(_delay > 0)
         {
            ctr = 0;
            if(stage != null)
            {
               stage.addEventListener(ShopGameEvent.UPDATE,tick);
            }
         }
         else if(stage != null)
         {
            stage.removeEventListener(ShopGameEvent.UPDATE,tick);
         }
      }
      
      public function get delay() : Number
      {
         return _delay;
      }
   }
}

