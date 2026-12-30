package ShopEmpire2_fla
{
   import Instance.events.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3484")]
   public dynamic class Legend_391 extends MovieClip
   {
      
      public var slideBar:LegendSlider;
      
      public var legendPage:MovieClip;
      
      public function Legend_391()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function sliderBarChangePosition(param1:SliderBarEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         legendPage.y = -_loc2_.getPosition() * 120;
      }
      
      internal function frame1() : *
      {
         slideBar.addEventListener(SliderBarEvent.CHANGE_POSITION,sliderBarChangePosition);
      }
   }
}

