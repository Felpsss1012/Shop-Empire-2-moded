package
{
   import Instance.InformationTable;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol784")]
   public dynamic class UIvisitorinformation extends InformationTable
   {
      
      public function UIvisitorinformation()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function sliderBarChangePosition(param1:SliderBarEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         commentInfo.y = commentMask.y - _loc2_.getPosition() * (commentInfo.height - commentMask.height);
      }
      
      public function checkUpdate(param1:Event) : void
      {
         if(statificationMeter.currentFrame != relation.statification + 1)
         {
            statificationMeter.gotoAndStop(relation.statification + 1);
         }
         checkState();
      }
      
      public function checkRemove(param1:Event) : void
      {
         this.closeTable();
      }
      
      public function removed(param1:Event) : void
      {
         relation.removeEventListener(Event.REMOVED_FROM_STAGE,checkRemove);
         removeEventListener(Event.ENTER_FRAME,checkUpdate);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      public function checkFavoriteList() : void
      {
         var _loc4_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = "";
         var _loc3_:* = 0;
         while(_loc3_ < relation.favoriteList.length)
         {
            _loc4_ = relation.favoriteList[_loc3_];
            if(_loc4_ != _loc1_)
            {
               if(_loc2_.length > 0)
               {
                  _loc2_ += "\n";
               }
               _loc2_ += BoothList.compareShowNameByType(_loc4_);
               _loc1_ = _loc4_;
            }
            _loc3_++;
         }
         if(_loc2_.length <= 0)
         {
            _loc2_ = "(none)";
         }
         favoriteList.text = _loc2_;
      }
      
      public function checkState() : void
      {
         currentCash.text = Utility.numberToMoney(relation.currentCash);
         commentInfo.text = relation.visitorComment.replace(/&sp/g," ");
         commentSlider.visible = commentInfo.height > commentMask.height;
      }
      
      public function checkTransform(param1:VisitorEvent) : void
      {
         relation.removeEventListener(VisitorEvent.ON_OUT_WORLD,checkRemove);
         relation.removeEventListener(VisitorEvent.OUT_BY_CAR,checkRemove);
         relation.removeEventListener(VisitorEvent.TRANSFORM_TO_NORMAL,checkTransform);
         relation = param1.related;
         checkState();
         checkFavoriteList();
         visitorName.text = relation.visitorName.toUpperCase();
         relation.addEventListener(VisitorEvent.ON_OUT_WORLD,checkRemove);
         relation.addEventListener(VisitorEvent.OUT_BY_CAR,checkRemove);
         relation.addEventListener(VisitorEvent.TRANSFORM_TO_NORMAL,checkTransform);
      }
      
      internal function frame1() : *
      {
         statificationMeter.gotoAndStop(relation.statification + 1);
         commentInfo.autoSize = TextFieldAutoSize.LEFT;
         commentInfo.mouseEnabled = false;
         favoriteList.autoSize = TextFieldAutoSize.CENTER;
         favoriteList.mouseEnabled = false;
         currentCash.mouseEnabled = false;
         visitorName.mouseEnabled = false;
         visitorName.text = relation.visitorName.toUpperCase();
         relation.addEventListener(VisitorEvent.ON_OUT_WORLD,checkRemove);
         relation.addEventListener(VisitorEvent.OUT_BY_CAR,checkRemove);
         relation.addEventListener(VisitorEvent.TRANSFORM_TO_NORMAL,checkTransform);
         checkFavoriteList();
         checkState();
         addEventListener(Event.ENTER_FRAME,checkUpdate);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
         commentSlider.addEventListener(SliderBarEvent.CHANGE_POSITION,sliderBarChangePosition);
      }
   }
}

