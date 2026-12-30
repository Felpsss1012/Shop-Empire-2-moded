package Instance
{
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.MovieClip;
   import flash.events.*;
   
   public class Trash extends ShopEmpireObject
   {
      
      public var trashHitBody:MovieClip;
      
      internal var _trashLevel:Number;
      
      internal var _onFloor:MovieClip;
      
      internal var _janitorOnDuty:MovieClip;
      
      public function Trash()
      {
         super();
         _trashLevel = 0;
         _janitorOnDuty = null;
         stop();
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = _world;
         checkTrashLevel();
      }
      
      internal function checkTrashLevel() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(_trashLevel > 90)
         {
            gotoAndStop("Max Dirty");
         }
         else if(_trashLevel > 70)
         {
            gotoAndStop("Very Dirty");
         }
         else if(_trashLevel > 50)
         {
            gotoAndStop("Dirty");
         }
         else if(_trashLevel > 30)
         {
            gotoAndStop("Looks Dirty");
         }
         else if(_trashLevel > 20)
         {
            gotoAndStop("Little Dirty");
         }
         else
         {
            gotoAndStop("Not Dirty");
         }
         this.visible = _trashLevel > 10;
         if(_trashLevel <= 0)
         {
            _loc1_ = _world;
            _loc2_ = _loc1_.trashList.indexOf(this);
            if(_loc2_ >= 0)
            {
               _loc1_.trashList.splice(_loc2_,1);
            }
            this.parent.removeChild(this);
         }
      }
      
      public function set trashLevel(param1:Number) : *
      {
         _trashLevel = Math.min(param1,100);
         checkTrashLevel();
      }
      
      public function get trashLevel() : Number
      {
         return _trashLevel;
      }
      
      public function set onFloor(param1:MovieClip) : *
      {
         _onFloor = param1;
      }
      
      public function get onFloor() : MovieClip
      {
         return _onFloor;
      }
      
      public function set janitorOnDuty(param1:MovieClip) : void
      {
         _janitorOnDuty = param1;
      }
      
      public function get janitorOnDuty() : MovieClip
      {
         return _janitorOnDuty;
      }
   }
}

