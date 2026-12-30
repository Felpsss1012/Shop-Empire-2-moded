package Instance.ui
{
   import Instance.events.SliderBarEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class SliderBar extends MovieClip
   {
      
      public var slideArea:MovieClip;
      
      public var slideIndicator:MovieClip;
      
      public var indicatorSign:MovieClip;
      
      public const HORIZONTAL:* = "horizontal";
      
      public const VERTICAL:* = "vertical";
      
      internal var _slideMode:String;
      
      internal var _grid:int;
      
      public function SliderBar()
      {
         super();
         _slideMode = HORIZONTAL;
         _grid = 0;
         slideArea.buttonMode = true;
         slideArea.tabEnabled = false;
         slideIndicator.buttonMode = true;
         slideIndicator.tabEnabled = false;
         slideIndicator.addEventListener(MouseEvent.MOUSE_DOWN,dragIndicator);
         slideArea.addEventListener(MouseEvent.MOUSE_DOWN,holdDown);
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function dragIndicator(param1:MouseEvent) : void
      {
         if(this.enabled)
         {
            stage.addEventListener(MouseEvent.MOUSE_MOVE,moveIndicator);
            stage.addEventListener(MouseEvent.MOUSE_UP,releaseIndicator);
         }
      }
      
      internal function holdDown(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         if(this.enabled)
         {
            if(_slideMode == HORIZONTAL)
            {
               slideIndicator.x = mouseX;
               if(_grid > 0)
               {
                  _loc2_ = slideArea.width / _grid;
                  slideIndicator.x = slideArea.x + Math.round((slideIndicator.x - slideArea.x) / _loc2_) * _loc2_;
               }
            }
            else
            {
               slideIndicator.y = mouseY;
               if(_grid > 0)
               {
                  _loc2_ = slideArea.height / _grid;
                  slideIndicator.y = slideArea.y + Math.round((slideIndicator.y - slideArea.y) / _loc2_) * _loc2_;
               }
            }
            dispatchEvent(new SliderBarEvent(SliderBarEvent.CHANGE_POSITION));
            dragIndicator(param1);
         }
      }
      
      internal function moveIndicator(param1:MouseEvent) : void
      {
         if(_slideMode == HORIZONTAL)
         {
            slideIndicator.x = mouseX;
         }
         else
         {
            slideIndicator.y = mouseY;
         }
         correctPosition();
         dispatchEvent(new SliderBarEvent(SliderBarEvent.CHANGE_POSITION));
      }
      
      internal function releaseIndicator(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,moveIndicator);
         stage.removeEventListener(MouseEvent.MOUSE_UP,releaseIndicator);
      }
      
      public function getPosition() : Number
      {
         var _loc1_:* = 0;
         if(_slideMode == HORIZONTAL)
         {
            _loc1_ = (slideIndicator.x - slideArea.x) / slideArea.width;
         }
         else if(_slideMode == VERTICAL)
         {
            _loc1_ = (slideIndicator.y - slideArea.y) / slideArea.height;
         }
         if(_grid > 0)
         {
            _loc1_ *= _grid;
         }
         return _loc1_;
      }
      
      internal function Initialize(param1:Event) : void
      {
         correctPosition();
      }
      
      internal function correctPosition() : void
      {
         var _loc1_:* = undefined;
         if(_slideMode == HORIZONTAL)
         {
            slideIndicator.x = slideIndicator.x < slideArea.x ? slideArea.x : (slideIndicator.x > slideArea.x + slideArea.width ? slideArea.x + slideArea.width : slideIndicator.x);
            slideIndicator.y = slideArea.y;
            if(_grid > 0)
            {
               _loc1_ = slideArea.width / _grid;
               slideIndicator.x = slideArea.x + Math.round((slideIndicator.x - slideArea.x) / _loc1_) * _loc1_;
            }
         }
         else
         {
            slideIndicator.x = slideArea.x;
            slideIndicator.y = slideIndicator.y < slideArea.y ? slideArea.y : (slideIndicator.y > slideArea.y + slideArea.height ? slideArea.y + slideArea.height : slideIndicator.y);
            if(_grid > 0)
            {
               _loc1_ = slideArea.height / _grid;
               slideIndicator.y = slideArea.y + Math.round((slideIndicator.y - slideArea.y) / _loc1_) * _loc1_;
            }
         }
      }
      
      public function setPosition(param1:Number) : void
      {
         if(_slideMode == HORIZONTAL)
         {
            if(_grid > 0)
            {
               slideIndicator.x = slideArea.x + slideArea.width * Math.round(param1 / _grid);
            }
            else
            {
               slideIndicator.x = slideArea.x + slideArea.width * param1;
            }
         }
         else if(_grid > 0)
         {
            slideIndicator.y = slideArea.y + slideArea.height * Math.round(param1 / _grid);
         }
         else
         {
            slideIndicator.y = slideArea.y + slideArea.height * param1;
         }
         dispatchEvent(new SliderBarEvent(SliderBarEvent.CHANGE_POSITION));
      }
      
      public function set grid(param1:int) : void
      {
         _grid = param1;
      }
      
      public function get grid() : int
      {
         return _grid;
      }
      
      public function set slideMode(param1:String) : *
      {
         _slideMode = param1;
         correctPosition();
      }
   }
}

