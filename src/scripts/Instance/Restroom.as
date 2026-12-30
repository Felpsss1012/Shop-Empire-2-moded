package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import greensock.TweenLite;
   
   public class Restroom extends Booth
   {
      
      public var restroomBody:RestroomBody;
      
      internal var _menList:Array = new Array();
      
      internal var _womenList:Array = new Array();
      
      public function Restroom()
      {
         super();
      }
      
      override internal function Initialize(param1:Event) : void
      {
         addEventListener(MouseEvent.CLICK,super.boothOnClick);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
         restroomBody.gotoAndStop(_boothLevel);
      }
      
      override internal function removed(param1:Event) : void
      {
         removeEventListener(MouseEvent.CLICK,super.boothOnClick);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      override internal function endFlashing() : void
      {
         var _loc2_:Number = _boothLevel + 1;
         _boothLevel = _loc2_;
         dispatchEvent(new BoothEvent(BoothEvent.BEFORE_FLASHING_UPGRADE,_boothLevel));
         restroomBody.gotoAndStop(_boothLevel);
         TweenLite.to(this,0.5,{
            "tint":null,
            "onStart":initFrame,
            "onComplete":super.completeUpgrade
         });
      }
      
      override internal function initFrame() : void
      {
         restroomBody.mouseEnabled = false;
         restroomBody.mouseChildren = false;
         dispatchEvent(new BoothEvent(BoothEvent.AFTER_FLASHING_UPGRADE,_boothLevel));
         onUpgrade = false;
      }
      
      override public function destroy() : Boolean
      {
         var _loc1_:* = _world;
         var _loc2_:* = _loc1_.restroomList.indexOf(this);
         if(_loc2_ >= 0)
         {
            _loc1_.restroomList.splice(_loc2_,1);
         }
         var _loc3_:* = this.restroomBody.enteranceMenRoom;
         var _loc4_:* = this.restroomBody.enteranceWomenRoom;
         var _loc5_:* = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
         var _loc6_:* = _loc1_.globalToLocal(_loc4_.parent.localToGlobal(new Point(_loc4_.x,_loc4_.y)));
         var _loc7_:* = 0;
         while(_loc7_ < _visitorList.length)
         {
            if(_menList.indexOf(_visitorList[_loc7_]) >= 0)
            {
               _visitorList[_loc7_].x = _loc5_.x;
               _visitorList[_loc7_].y = _loc5_.y;
            }
            if(_womenList.indexOf(_visitorList[_loc7_]) >= 0)
            {
               _visitorList[_loc7_].x = _loc6_.x;
               _visitorList[_loc7_].y = _loc6_.y;
            }
            _loc7_++;
         }
         _visitorList = [];
         _menList = [];
         _womenList = [];
         dispatchEvent(new BoothEvent(BoothEvent.DESTROYED));
         this.parent.removeChild(this);
         return true;
      }
      
      override internal function tick(param1:ShopGameEvent) : void
      {
      }
      
      public function entered(param1:MovieClip) : void
      {
         _visitorList.push(param1);
         if(param1.gender)
         {
            _menList.push(param1);
         }
         else
         {
            _womenList.push(param1);
         }
      }
      
      public function leaved(param1:MovieClip) : void
      {
         var _loc2_:* = _visitorList.indexOf(param1);
         if(_loc2_ >= 0)
         {
            _visitorList.splice(_loc2_,1);
         }
         var _loc3_:* = _menList.indexOf(param1);
         if(_loc3_ >= 0)
         {
            _menList.splice(_loc3_,1);
         }
         var _loc4_:* = _womenList.indexOf(param1);
         if(_loc4_ >= 0)
         {
            _womenList.splice(_loc4_,1);
         }
      }
      
      public function roomFull(param1:Boolean) : Boolean
      {
         var _loc2_:* = false;
         var _loc3_:* = BoothList.getMaxVisitor(Utility.getClass(this),_boothLevel - 1);
         if(param1)
         {
            if(_loc3_ > 0)
            {
               _loc2_ = _menList.length >= _loc3_;
            }
         }
         else if(_loc3_ > 0)
         {
            _loc2_ = _womenList.length >= _loc3_;
         }
         return _loc2_;
      }
      
      public function get menList() : Array
      {
         return _menList;
      }
      
      public function get womenList() : Array
      {
         return _womenList;
      }
   }
}

