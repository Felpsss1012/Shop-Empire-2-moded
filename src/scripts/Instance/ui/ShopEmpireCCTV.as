package Instance.ui
{
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import greensock.TweenLite;
   import greensock.easing.*;
   
   public class ShopEmpireCCTV extends MovieClip
   {
      
      public var border:MovieClip;
      
      public var btnTurnOff:SimpleButton;
      
      public var screen:MovieClip;
      
      internal const FRAME_WIDTH:* = 240;
      
      internal const FRAME_HEIGHT:* = 150;
      
      internal var captured:DisplayObject;
      
      internal var mainCap:Object;
      
      internal var bitmap:Bitmap;
      
      internal var bgBitmap:Bitmap;
      
      internal var landBitmap:Bitmap;
      
      internal var capturedPos:Point;
      
      internal var backPos:Point;
      
      internal var landPos:Point;
      
      internal var frameWidth:Number;
      
      internal var frameHeight:Number;
      
      internal var areaWidth:Number;
      
      internal var areaHeight:Number;
      
      internal var scale:Number;
      
      internal var screenContainer:MovieClip;
      
      internal var skyColor:uint;
      
      public function ShopEmpireCCTV(param1:* = null, param2:Number = 0, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:Number = 240, param7:Number = 150)
      {
         super();
         screenContainer = new MovieClip();
         captureBitmap(param1,param2,param3,param4,param5,param6,param7);
         addChildAt(screenContainer,1);
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function Initialize(param1:Event) : void
      {
         TweenLite.from(screenContainer,0.5,{
            "y":FRAME_HEIGHT / 2,
            "scaleY":0,
            "ease":Elastic.easeInOut
         });
      }
      
      public function captureBitmap(param1:* = null, param2:Number = 0, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:Number = 240, param7:Number = 150) : void
      {
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc13_:* = undefined;
         var _loc14_:* = undefined;
         if(param1 != null)
         {
            captured = param1;
            capturedPos = new Point(param2,param3);
            frameWidth = param6;
            frameHeight = param7;
            _loc8_ = param4 / frameWidth;
            _loc9_ = param5 / frameHeight;
            scale = Math.max(_loc8_,_loc9_);
            if(scale < 1)
            {
               scale = 1;
            }
            areaWidth = frameWidth * scale;
            areaHeight = frameHeight * scale;
            if(capturedPos.y + areaHeight > 272)
            {
               capturedPos.y = -areaHeight + 272;
            }
            _loc10_ = captured;
            if(_loc10_.main != null)
            {
               mainCap = _loc10_.main;
               skyColor = mainCap.skyColor;
               _loc11_ = new MovieClip();
               _loc11_.graphics.clear();
               _loc11_.graphics.beginFill(skyColor);
               _loc11_.graphics.drawRect(0,0,areaWidth,areaHeight);
               _loc11_.graphics.endFill();
               screenContainer.addChild(_loc11_);
               _loc12_ = captured.localToGlobal(new Point(capturedPos.x + areaWidth / 2,capturedPos.y));
               if(mainCap.landmark != null)
               {
                  _loc13_ = mainCap.landmark.globalToLocal(new Point(_loc12_.x * 0.5,_loc12_.y));
                  landPos = new Point(_loc13_.x - areaWidth / 2,_loc13_.y);
                  landBitmap = Utility.crop(mainCap.landmark,landPos.x,landPos.y,areaWidth,areaHeight);
                  screenContainer.addChild(landBitmap);
               }
               if(mainCap.backContainer != null)
               {
                  _loc14_ = mainCap.backContainer.globalToLocal(new Point(_loc12_.x * 0.75,_loc12_.y));
                  backPos = new Point(_loc14_.x - areaWidth / 2,_loc14_.y);
                  bgBitmap = Utility.crop(mainCap.backContainer,backPos.x,backPos.y,areaWidth,areaHeight);
                  screenContainer.addChild(bgBitmap);
               }
            }
            bitmap = Utility.crop(captured,capturedPos.x,capturedPos.y,areaWidth,areaHeight);
            screenContainer.addChild(bitmap);
            screenContainer.scaleX = 1 / scale;
            screenContainer.scaleY = 1 / scale;
            addEventListener(Event.ENTER_FRAME,Animate);
         }
      }
      
      public function maskOn(param1:MovieClip) : *
      {
         screenContainer.mask = param1;
      }
      
      public function turnOff() : void
      {
         TweenLite.to(screenContainer,0.5,{
            "y":FRAME_HEIGHT / 2,
            "scaleY":0,
            "ease":Elastic.easeInOut,
            "onComplete":this.parent.removeChild,
            "onCompleteParams":[this]
         });
      }
      
      internal function Animate(param1:Event) : void
      {
         var _loc2_:* = undefined;
         if(this.parent != null)
         {
            if(captured != null)
            {
               while(screenContainer.numChildren > 0)
               {
                  screenContainer.removeChildAt(0);
               }
               _loc2_ = new MovieClip();
               _loc2_.graphics.clear();
               _loc2_.graphics.beginFill(skyColor);
               _loc2_.graphics.drawRect(0,0,areaWidth,areaHeight);
               _loc2_.graphics.endFill();
               screenContainer.addChild(_loc2_);
               if(landBitmap != null)
               {
                  landBitmap = Utility.crop(mainCap.landmark,landPos.x,landPos.y,areaWidth,areaHeight);
                  screenContainer.addChild(landBitmap);
               }
               if(bgBitmap != null)
               {
                  bgBitmap = Utility.crop(mainCap.backContainer,backPos.x,backPos.y,areaWidth,areaHeight);
                  screenContainer.addChild(bgBitmap);
               }
               bitmap = Utility.crop(captured,capturedPos.x,capturedPos.y,areaWidth,areaHeight);
               screenContainer.addChild(bitmap);
            }
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,Animate);
         }
      }
   }
}

