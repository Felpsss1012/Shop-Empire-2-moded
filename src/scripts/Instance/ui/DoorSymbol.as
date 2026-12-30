package Instance.ui
{
   import Instance.events.BoothEvent;
   import Instance.events.ShopGameEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class DoorSymbol extends MovieClip
   {
      
      internal var _doorSpeed:int;
      
      internal var ctr:int;
      
      public function DoorSymbol()
      {
         super();
         stop();
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
         _doorSpeed = 1;
         ctr = 0;
      }
      
      internal function Initialize(param1:Event) : void
      {
         stage.addEventListener(ShopGameEvent.SPEED_CHANGE,changeDoorSpeed);
      }
      
      internal function changeDoorSpeed(param1:ShopGameEvent) : void
      {
         _doorSpeed = param1.speed;
      }
      
      internal function OpenAnimate(param1:Event) : void
      {
         var _loc2_:* = 0;
         while(_loc2_ < _doorSpeed)
         {
            if(currentLabel != "Open" || ctr < 3)
            {
               nextFrame();
            }
            if(currentLabel == "Open")
            {
               if(ctr >= 3)
               {
                  removeEventListener(Event.ENTER_FRAME,OpenAnimate);
                  dispatchEvent(new BoothEvent(BoothEvent.DOOR_OPENED));
                  break;
               }
               var _loc4_:int = int(ctr + 1);
               ctr = _loc4_;
            }
            _loc2_++;
         }
      }
      
      internal function CloseAnimate(param1:Event) : void
      {
         var _loc2_:* = undefined;
         if(currentLabel != "Close1")
         {
            _loc2_ = 0;
            while(_loc2_ < _doorSpeed)
            {
               nextFrame();
               if(currentFrame >= totalFrames)
               {
                  gotoAndStop(1);
                  removeEventListener(Event.ENTER_FRAME,CloseAnimate);
                  dispatchEvent(new BoothEvent(BoothEvent.DOOR_CLOSED));
                  break;
               }
               _loc2_++;
            }
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,CloseAnimate);
         }
      }
      
      public function closeTheDoor() : void
      {
         ctr = 0;
         addEventListener(Event.ENTER_FRAME,CloseAnimate);
      }
      
      public function openTheDoor() : void
      {
         addEventListener(Event.ENTER_FRAME,OpenAnimate);
      }
      
      public function set doorSpeed(param1:int) : void
      {
         _doorSpeed = param1;
      }
      
      public function get doorSpeed() : int
      {
         return _doorSpeed;
      }
   }
}

