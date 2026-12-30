package Instance.ui
{
   import flash.events.*;
   import flash.geom.*;
   
   public class HireSymbol extends BuildSymbol
   {
      
      public function HireSymbol()
      {
         super();
      }
      
      override internal function UpdatePosition(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(this.parent != null)
         {
            _loc2_ = _world.globalToLocal(new Point(stage.mouseX,stage.mouseY));
            _loc2_.x = Math.round(_loc2_.x / _gridX) * _gridX;
            _loc3_ = 0;
            _loc4_ = 0;
            while(_loc4_ < _world.floorList.length - 1)
            {
               _loc6_ = _world.floorList[_loc4_];
               if(!(_loc2_.y < _loc6_.y && _loc2_.x >= _loc6_.x - _loc6_.width / 2 && _loc2_.x <= _loc6_.x + _loc6_.width / 2))
               {
                  break;
               }
               _loc3_ = _loc6_.y;
               _loc4_++;
            }
            _loc2_.y = _loc3_;
            _loc5_ = this.parent.globalToLocal(_world.localToGlobal(_loc2_));
            this.x = _loc5_.x;
            this.y = _loc5_.y;
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,UpdatePosition);
         }
      }
   }
}

