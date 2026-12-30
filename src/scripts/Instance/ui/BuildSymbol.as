package Instance.ui
{
   import flash.display.MovieClip;
   import flash.events.*;
   import flash.geom.*;
   
   public class BuildSymbol extends MovieClip
   {
      
      public var upperPosition:MovieClip;
      
      public var buildBody:MovieClip;
      
      public var buildBody2:MovieClip;
      
      public var lowerPosition:MovieClip;
      
      public var buildBody1:MovieClip;
      
      internal var _gridX:uint;
      
      internal var _gridY:uint;
      
      internal var _canBuild:Boolean;
      
      internal var _buildRelation:Class;
      
      internal var _world:MovieClip;
      
      public function BuildSymbol()
      {
         super();
         _gridX = 1;
         _gridY = 1;
         _canBuild = false;
         this.alpha = 0.6;
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = this.parent.globalToLocal(new Point(stage.mouseX,stage.mouseY + this.height / 2));
         this.x = _loc2_.x;
         this.y = _loc2_.y;
         addEventListener(Event.ENTER_FRAME,UpdatePosition);
      }
      
      internal function UpdatePosition(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(this.parent != null)
         {
            _loc2_ = _world.globalToLocal(new Point(stage.mouseX - this.width / 2,stage.mouseY + this.height / 2));
            _loc2_.x = Math.round(_loc2_.x / _gridX) * _gridX;
            _loc2_.y = Math.round(_loc2_.y / _gridY) * _gridY;
            _loc3_ = this.parent.globalToLocal(_world.localToGlobal(_loc2_));
            this.x = _loc3_.x + this.width / 2;
            this.y = _loc3_.y;
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,UpdatePosition);
         }
      }
      
      public function set gridX(param1:uint) : void
      {
         _gridX = Math.max(param1,1);
      }
      
      public function get gridX() : uint
      {
         return _gridX;
      }
      
      public function set gridY(param1:uint) : void
      {
         _gridY = Math.max(param1,1);
      }
      
      public function get gridY() : uint
      {
         return _gridY;
      }
      
      public function set canBuild(param1:Boolean) : void
      {
         _canBuild = param1;
         if(_canBuild)
         {
            this.transform.colorTransform = new ColorTransform(1,1,1,this.alpha,0,0,0,0);
         }
         else
         {
            this.transform.colorTransform = new ColorTransform(1,0,0,this.alpha,0,0,0,0);
         }
      }
      
      public function get canBuild() : Boolean
      {
         return _canBuild;
      }
      
      public function set buildRelation(param1:Class) : void
      {
         _buildRelation = param1;
      }
      
      public function get buildRelation() : Class
      {
         return _buildRelation;
      }
      
      public function set world(param1:MovieClip) : void
      {
         _world = param1;
      }
   }
}

