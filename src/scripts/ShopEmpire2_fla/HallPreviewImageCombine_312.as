package ShopEmpire2_fla
{
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import greensock.TweenLite;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2979")]
   public dynamic class HallPreviewImageCombine_312 extends MovieClip
   {
      
      public var liveConcert:MovieClip;
      
      public var carShow:MovieClip;
      
      public var orchestra:MovieClip;
      
      public var electronicExpo:MovieClip;
      
      public var currentEvent:int;
      
      public var onTween:Boolean;
      
      public function HallPreviewImageCombine_312()
      {
         super();
         addFrameScript(0,frame1,1,frame2,2,frame3);
      }
      
      public function clearTween(param1:Object) : void
      {
         param1.parent.removeChild(param1);
         onTween = false;
      }
      
      public function setCurrentEvent(param1:int) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(numChildren > 0)
         {
            _loc3_ = getChildAt(0);
            if(param1 < currentEvent)
            {
               TweenLite.to(_loc3_,0.3,{
                  "x":-_loc3_.width,
                  "onComplete":clearTween,
                  "onCompleteParams":[_loc3_]
               });
               onTween = true;
            }
            else
            {
               TweenLite.to(_loc3_,0.3,{
                  "x":_loc3_.width,
                  "onComplete":clearTween,
                  "onCompleteParams":[_loc3_]
               });
               onTween = true;
            }
         }
         var _loc2_:* = root;
         currentEvent = param1;
         if(_loc2_ != null)
         {
            _loc4_ = _loc2_.mainProgram;
            if(currentEvent >= Math.min(_loc4_.numberCountryData(),4))
            {
               currentEvent = 0;
            }
            if(currentEvent < 0)
            {
               currentEvent = Math.min(_loc4_.numberCountryData() - 1,3);
            }
         }
         switch(currentEvent)
         {
            case 0:
               addChildAt(electronicExpo,0);
               break;
            case 1:
               addChildAt(carShow,0);
               break;
            case 2:
               addChildAt(liveConcert,0);
               break;
            case 3:
               addChildAt(orchestra,0);
         }
         if(numChildren > 0)
         {
            _loc3_ = getChildAt(0);
            _loc3_.x = 0;
         }
      }
      
      public function setCurrentEventTo(param1:int) : void
      {
         removeAllChild();
         currentEvent = param1;
         switch(currentEvent)
         {
            case 0:
               addChildAt(electronicExpo,0);
               break;
            case 1:
               addChildAt(carShow,0);
               break;
            case 2:
               addChildAt(liveConcert,0);
               break;
            case 3:
               addChildAt(orchestra,0);
         }
      }
      
      public function removeAllChild() : void
      {
         while(numChildren > 0)
         {
            removeChildAt(0);
         }
      }
      
      internal function frame1() : *
      {
         mouseEnabled = false;
         onTween = false;
         setCurrentEventTo(0);
         stop();
      }
      
      internal function frame2() : *
      {
         removeAllChild();
         setCurrentEvent(currentEvent);
      }
      
      internal function frame3() : *
      {
         removeAllChild();
         setCurrentEvent(currentEvent);
      }
   }
}

