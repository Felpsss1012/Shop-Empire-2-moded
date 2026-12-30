package Instance
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class ShopEmpireObject extends MovieClip
   {
      
      protected var _world:DisplayObject;
      
      public function ShopEmpireObject()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function Initialize(param1:Event) : void
      {
      }
      
      public function set world(param1:DisplayObject) : void
      {
         _world = param1;
      }
      
      public function get world() : DisplayObject
      {
         return _world;
      }
   }
}

