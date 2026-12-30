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
   
   [SWF(width="640",height="480",backgroundColor="#666666",frameRate="24")]
   public dynamic class MainTimeline extends MovieClip
   {
      
      public var preloaderClip:MovieClip;
      
      public var mainProgram:MovieClip;
      
      public var customContextMenu:ContextMenu;
      
      public var temp:*;
      
      public var variables2:URLVariables;
      
      public var request2:URLRequest;
      
      public var loader2:URLLoader;
      
      public function MainTimeline()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function loading(param1:ProgressEvent) : void
      {
         var _loc2_:Number = param1.bytesLoaded;
         var _loc3_:Number = param1.bytesTotal;
         var _loc4_:Number = _loc2_ / _loc3_ * 100;
         preloaderClip.preloadPercent = _loc4_;
      }
      
      public function completes(param1:Event) : void
      {
         if(preloaderClip.loadTreshold < 10)
         {
            this.nextFrame();
         }
         this.loaderInfo.removeEventListener(ProgressEvent.PROGRESS,loading);
         this.loaderInfo.removeEventListener(Event.COMPLETE,completes);
      }
      
      public function lgLink(param1:ContextMenuEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.littlegiantworld.com");
         navigateToURL(_loc2_,"_blank");
      }
      
      internal function frame1() : *
      {
         customContextMenu = new ContextMenu();
         customContextMenu.hideBuiltInItems();
         temp = new ContextMenuItem("LITTLEGIANTWORLD");
         temp.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,lgLink);
         customContextMenu.customItems.push(temp);
         contextMenu = customContextMenu;
         this.loaderInfo.addEventListener(ProgressEvent.PROGRESS,loading);
         this.loaderInfo.addEventListener(Event.COMPLETE,completes);
         stage.showDefaultContextMenu = false;
         stop();
         if(loaderInfo.url.substring(0,4) != "file")
         {
            Security.allowDomain("*");
            Security.loadPolicyFile("http://track.g-bot.net/crossdomain.xml");
            variables2 = new URLVariables();
            variables2.id = "shopempire2";
            variables2.ui = loaderInfo.url;
            request2 = new URLRequest("http://track.g-bot.net/track.php");
            request2.method = "POST";
            request2.data = variables2;
            loader2 = new URLLoader();
            loader2.load(request2);
         }
      }
   }
}

