package ShopEmpire2_fla
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3506")]
   public dynamic class Legend_394 extends MovieClip
   {
      
      public var boxDustbinBiebir:MovieClip;
      
      public var boxChuckNourish:MovieClip;
      
      public var boxKatyBerry:MovieClip;
      
      public var boxSteveWork:MovieClip;
      
      public var boxLadyGogo:MovieClip;
      
      public var boxArnold:MovieClip;
      
      public var boxMrPeanut:MovieClip;
      
      public var boxKezya:MovieClip;
      
      public var boxMeleeCyrus:MovieClip;
      
      public var boxKateCentertown:MovieClip;
      
      public var theRoot:*;
      
      public var boxList:Array;
      
      public var i:*;
      
      public function Legend_394()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function Initialize(param1:Event) : void
      {
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         var _loc3_:* = 0;
         while(_loc3_ < boxList.length)
         {
            boxList[_loc3_].visitorIcon.transform.colorTransform = new ColorTransform(0,0,0,1,0,0,0,0);
            boxList[_loc3_].questionMark.visible = true;
            boxList[_loc3_].visitorName.text = "?????";
            ShopFilter.setGrayScale(boxList[_loc3_].flag_mapIndia);
            ShopFilter.setGrayScale(boxList[_loc3_].flag_mapRusia);
            ShopFilter.setGrayScale(boxList[_loc3_].flag_mapArabian);
            ShopFilter.setGrayScale(boxList[_loc3_].flag_mapItaly);
            ShopFilter.setGrayScale(boxList[_loc3_].flag_mapBritain);
            _loc3_++;
         }
         var _loc4_:* = theRoot.currentGameplay.main;
         checkSpecialVisitorHasAppear(theRoot.currentGameplay,_loc4_.country);
         for(_loc3_ in theRoot.countryData)
         {
            if(_loc3_ != _loc4_.country)
            {
               checkSpecialVisitorHasAppear(theRoot.countryData[_loc3_].gameplay,_loc3_);
            }
         }
         theRoot.addEventListener(ShopGameEvent.VISITOR_ARRIVE,checkVisitorCome);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      public function removed(param1:Event) : void
      {
         theRoot.removeEventListener(ShopGameEvent.VISITOR_ARRIVE,checkVisitorCome);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      public function checkSpecialVisitorHasAppear(param1:Object, param2:String = "") : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc3_:* = 0;
         while(_loc3_ < param1.specialVisitorAlreadyVisit.length)
         {
            _loc4_ = param1.specialVisitorAlreadyVisit[_loc3_];
            _loc5_ = VisitorList.SPECIAL_VISITOR_LIST.indexOf(_loc4_);
            if(_loc5_ in boxList)
            {
               if(boxList[_loc5_].questionMark.visible)
               {
                  boxList[_loc5_].questionMark.visible = false;
                  boxList[_loc5_].visitorIcon.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
                  boxList[_loc5_].visitorName.text = VisitorList.getSpecialVisitorName(_loc4_);
               }
               _loc6_ = boxList[_loc5_].getChildByName("flag_" + param2);
               if(_loc6_ != null)
               {
                  ShopFilter.removeGrayScale(_loc6_);
               }
            }
            _loc3_++;
         }
      }
      
      public function checkVisitorCome(param1:ShopGameEvent) : void
      {
         var _loc2_:* = theRoot.currentGameplay.main;
         checkSpecialVisitorHasAppear(theRoot.currentGameplay,_loc2_.country);
      }
      
      internal function frame1() : *
      {
         boxList = new Array();
         boxList.push(boxArnold);
         boxList.push(boxChuckNourish);
         boxList.push(boxDustbinBiebir);
         boxList.push(boxKateCentertown);
         boxList.push(boxKatyBerry);
         boxList.push(boxKezya);
         boxList.push(boxLadyGogo);
         boxList.push(boxMeleeCyrus);
         boxList.push(boxMrPeanut);
         boxList.push(boxSteveWork);
         i = 0;
         while(i < boxList.length)
         {
            boxList[i].visitorIcon.gotoAndStop(i + 1);
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
   }
}

