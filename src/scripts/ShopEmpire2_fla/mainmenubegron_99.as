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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3673")]
   public dynamic class mainmenubegron_99 extends MovieClip
   {
      
      public var mc17:MovieClip;
      
      public var mc18:MovieClip;
      
      public var mc19:MovieClip;
      
      public var mc1:MovieClip;
      
      public var mc2:MovieClip;
      
      public var mc3:MovieClip;
      
      public var mc4:MovieClip;
      
      public var mc10:MovieClip;
      
      public var mc5:MovieClip;
      
      public var mc20:MovieClip;
      
      public var mc11:MovieClip;
      
      public var mc6:MovieClip;
      
      public var mc21:MovieClip;
      
      public var mc12:MovieClip;
      
      public var mc7:MovieClip;
      
      public var mc13:MovieClip;
      
      public var mc8:MovieClip;
      
      public var mc14:MovieClip;
      
      public var mc9:MovieClip;
      
      public var mc15:MovieClip;
      
      public var mc16:MovieClip;
      
      public var clipList:Array;
      
      public function mainmenubegron_99()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function initClipList() : void
      {
         var _loc1_:* = 0;
         while(getChildByName("mc" + (_loc1_ + 1)) != null)
         {
            clipList.push(getChildByName("mc" + (_loc1_ + 1)));
            _loc1_++;
         }
      }
      
      public function swaping(param1:Event) : void
      {
         clipList.sortOn("currentFrame",Array.DESCENDING);
         var _loc2_:* = 0;
         while(_loc2_ < clipList.length)
         {
            addChild(clipList[_loc2_]);
            _loc2_++;
         }
      }
      
      public function removed(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,swaping);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      internal function frame1() : *
      {
         clipList = new Array();
         initClipList();
         addEventListener(Event.ENTER_FRAME,swaping);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
   }
}

