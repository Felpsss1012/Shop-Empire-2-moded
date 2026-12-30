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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3080")]
   public dynamic class UI_WorkTimePullDownMenu_295 extends MovieClip
   {
      
      public var highlightAll:MovieClip;
      
      public var pullDownNight:MovieClip;
      
      public var pullDownAll:MovieClip;
      
      public var highlightDay:MovieClip;
      
      public var pullDownDay:MovieClip;
      
      public var highlightNight:MovieClip;
      
      public var pullDownList:*;
      
      public var highlightList:*;
      
      public function UI_WorkTimePullDownMenu_295()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function initPullDown() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < pullDownList.length)
         {
            pullDownList[_loc1_].buttonMode = true;
            pullDownList[_loc1_].tabEnabled = false;
            pullDownList[_loc1_].addEventListener(MouseEvent.MOUSE_OVER,pullDownOnOver);
            pullDownList[_loc1_].addEventListener(MouseEvent.MOUSE_OUT,pullDownOnOut);
            _loc1_++;
         }
      }
      
      public function initHighlight() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < highlightList.length)
         {
            highlightList[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      public function pullDownOnOver(param1:MouseEvent) : void
      {
         var _loc2_:* = pullDownList.indexOf(param1.currentTarget);
         if(_loc2_ in highlightList)
         {
            highlightList[_loc2_].visible = true;
         }
      }
      
      public function pullDownOnOut(param1:MouseEvent) : void
      {
         var _loc2_:* = pullDownList.indexOf(param1.currentTarget);
         if(_loc2_ in highlightList)
         {
            highlightList[_loc2_].visible = false;
         }
      }
      
      internal function frame1() : *
      {
         pullDownList = new Array();
         pullDownList.push(pullDownDay);
         pullDownList.push(pullDownNight);
         pullDownList.push(pullDownAll);
         highlightList = new Array();
         highlightList.push(highlightDay);
         highlightList.push(highlightNight);
         highlightList.push(highlightAll);
         initPullDown();
         initHighlight();
      }
   }
}

