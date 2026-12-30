package Instance.ui
{
   import flash.display.*;
   import flash.events.*;
   import flash.text.*;
   
   public class TutorialText extends MovieClip
   {
      
      public static const NONE:* = "none";
      
      public static const CENTER:* = "center";
      
      public static const SIDE:* = "side";
      
      public static const TOP_DOWN:* = "topDown";
      
      public static const CORNER:* = "corner";
      
      public var left:MovieClip;
      
      public var notice:TextField;
      
      public var top:MovieClip;
      
      public var topLeft:MovieClip;
      
      public var right:MovieClip;
      
      public var bottomLeft:MovieClip;
      
      public var topRight:MovieClip;
      
      public var bottom:MovieClip;
      
      public var center:MovieClip;
      
      public var bottomRight:MovieClip;
      
      internal var _alignment:String;
      
      internal var _text:String;
      
      internal var _readAsHtml:Boolean;
      
      internal var _animate:Boolean;
      
      internal var _mouseRelative:String;
      
      internal var customFormat:Array;
      
      internal var animatedText:String;
      
      internal var tempAnimatedText:String;
      
      internal var _textComplete:Boolean;
      
      internal var _animationSpeed:Number;
      
      internal var speedTemp:Number;
      
      public function TutorialText()
      {
         super();
         _alignment = TextFieldAutoSize.LEFT;
         _text = "";
         _readAsHtml = false;
         _animate = false;
         _mouseRelative = NONE;
         _animationSpeed = 1;
         speedTemp = 0;
         customFormat = new Array();
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function Initialize(param1:Event) : void
      {
         if(_alignment == TextFormatAlign.JUSTIFY)
         {
            notice.autoSize = TextFieldAutoSize.LEFT;
         }
         else
         {
            notice.autoSize = _alignment;
         }
         if(!_readAsHtml)
         {
            notice.text = _text;
         }
         else
         {
            notice.htmlText = _text;
         }
         var _loc2_:* = notice.getTextFormat();
         _loc2_.align = _alignment;
         notice.setTextFormat(_loc2_);
         correctSize(notice.width,notice.height);
         if(mouseRelative != NONE)
         {
            correctPosition();
            stage.addEventListener(MouseEvent.MOUSE_MOVE,correctMousePosition);
         }
         if(_animate)
         {
            animatedText = _text;
            tempAnimatedText = "";
            if(readAsHtml)
            {
               notice.htmlText = "";
            }
            else
            {
               notice.text = "";
            }
            speedTemp = 0;
            addEventListener(Event.ENTER_FRAME,AnimateText);
         }
         _textComplete = !_animate;
         addEventListener(Event.REMOVED_FROM_STAGE,removedFromStage);
      }
      
      internal function removedFromStage(param1:Event) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,correctMousePosition);
      }
      
      internal function correctMousePosition(param1:MouseEvent) : void
      {
         correctPosition();
      }
      
      internal function correctPosition() : void
      {
         var _loc1_:* = stage.mouseX;
         var _loc2_:* = stage.mouseY;
         if(_mouseRelative == CENTER || _mouseRelative == TOP_DOWN)
         {
            this.x = _loc1_ - this.width / 2;
         }
         else if(_mouseRelative == SIDE || _mouseRelative == CORNER)
         {
            if(_loc1_ > stage.stageWidth / 2)
            {
               this.x = _loc1_ - this.width - 5;
            }
            else
            {
               this.x = _loc1_ + 5;
            }
         }
         if(_mouseRelative == CENTER || _mouseRelative == SIDE)
         {
            this.y = _loc2_ - this.height / 2;
         }
         else if(_mouseRelative == TOP_DOWN || _mouseRelative == CORNER)
         {
            if(_loc2_ > stage.stageHeight / 2)
            {
               this.y = _loc2_ - this.height - 5;
            }
            else
            {
               this.y = _loc2_ + 5;
            }
         }
      }
      
      internal function correctSize(param1:Number, param2:Number) : void
      {
         topLeft.x = 0;
         topLeft.y = 0;
         top.x = topLeft.x + topLeft.width;
         top.y = 0;
         top.width = param1;
         topRight.x = top.x + top.width;
         topRight.y = 0;
         left.x = 0;
         left.y = topLeft.y + topLeft.height;
         left.height = param2;
         center.x = left.x + left.width;
         center.y = top.y + top.height;
         center.width = param1;
         center.height = param2;
         right.x = center.x + center.width;
         right.y = topLeft.y + topLeft.height;
         right.height = param2;
         bottomLeft.x = 0;
         bottomLeft.y = left.y + left.height;
         bottom.x = bottomLeft.x + bottomLeft.width;
         bottom.y = center.y + center.height;
         bottom.width = param1;
         bottomRight.x = bottom.x + bottom.width;
         bottomRight.y = right.y + right.height;
         notice.x = center.x;
         notice.y = center.y;
      }
      
      internal function AnimateText(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = tempAnimatedText;
         while(speedTemp < _animationSpeed)
         {
            if(animatedText.length <= 0)
            {
               _textComplete = true;
               removeEventListener(Event.ENTER_FRAME,AnimateText);
               break;
            }
            if(readAsHtml)
            {
               if(animatedText.charAt(0) != "<")
               {
                  _loc2_ += animatedText.charAt(0);
                  animatedText = animatedText.substr(1);
               }
               else
               {
                  _loc3_ = animatedText.indexOf(">");
                  _loc2_ += animatedText.substring(0,_loc3_ + 1);
                  animatedText = animatedText.substr(_loc3_ + 1);
               }
               notice.htmlText = _loc2_;
               tempAnimatedText = _loc2_;
            }
            else
            {
               _loc2_ = notice.text;
               _loc2_ += animatedText.charAt(0);
               animatedText = animatedText.substr(1);
               notice.text = _loc2_;
            }
            var _loc5_:Number = speedTemp + 1;
            speedTemp = _loc5_;
         }
         speedTemp -= _animationSpeed;
      }
      
      public function set alignment(param1:String) : void
      {
         _alignment = param1;
      }
      
      public function get alignment() : String
      {
         return _alignment;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function set readAsHtml(param1:Boolean) : void
      {
         _readAsHtml = param1;
      }
      
      public function get readAsHtml() : Boolean
      {
         return _readAsHtml;
      }
      
      public function set animate(param1:Boolean) : void
      {
         _animate = param1;
      }
      
      public function get animate() : Boolean
      {
         return _animate;
      }
      
      public function set mouseRelative(param1:String) : void
      {
         _mouseRelative = param1;
      }
      
      public function get mouseRelative() : String
      {
         return _mouseRelative;
      }
      
      public function get textComplete() : Boolean
      {
         return _textComplete;
      }
      
      public function set animationSpeed(param1:Number) : void
      {
         _animationSpeed = param1;
      }
      
      public function get animationSpeed() : Number
      {
         return _animationSpeed;
      }
   }
}

