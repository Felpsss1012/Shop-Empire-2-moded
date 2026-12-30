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
   import greensock.easing.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2220")]
   public dynamic class dll_bundletaken_607 extends MovieClip
   {
      
      public var i:*;
      
      public var temp:*;
      
      public function dll_bundletaken_607()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function changeXPos(param1:MovieClip, param2:Number) : void
      {
         param1.x += param2;
      }
      
      internal function frame1() : *
      {
         i = 0;
         while(i < numChildren)
         {
            temp = getChildAt(i);
            temp.gotoAndPlay(Math.ceil(Math.random() * temp.totalFrames));
            if(i == 0)
            {
               TweenLite.to(temp,0.7,{
                  "y":-45,
                  "ease":Back.easeOut,
                  "easeParams":[5],
                  "onComplete":removeChild,
                  "onCompleteParams":[temp]
               });
            }
            else if(i == 1 || i == 2)
            {
               TweenLite.to(temp,0.65,{
                  "y":-20,
                  "ease":Back.easeOut,
                  "easeParams":[4],
                  "onUpdate":changeXPos,
                  "onUpdateParams":[temp,i % 2 == 0 ? -2 : 2],
                  "onComplete":removeChild,
                  "onCompleteParams":[temp]
               });
            }
            else
            {
               TweenLite.to(temp,0.6,{
                  "y":-5,
                  "ease":Back.easeOut,
                  "easeparams":[2],
                  "onUpdate":changeXPos,
                  "onUpdateParams":[temp,i % 2 == 0 ? -4 : 4],
                  "onComplete":removeChild,
                  "onCompleteParams":[temp]
               });
            }
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
      }
   }
}

