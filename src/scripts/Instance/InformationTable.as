package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.TextField;
   
   public class InformationTable extends MovieClip
   {
      
      public var visitorName:TextField;
      
      public var itemPriceHeader:TextField;
      
      public var wagePerDay:TextField;
      
      public var star1:MovieClip;
      
      public var btnChangeModel:SimpleButton;
      
      public var staffType:TextField;
      
      public var star2:MovieClip;
      
      public var upgradeMask:MovieClip;
      
      public var workTimeDial:MovieClip;
      
      public var star3:MovieClip;
      
      public var revenue:TextField;
      
      public var favoriteList:TextField;
      
      public var boothType:TextField;
      
      public var btnClose:SimpleButton;
      
      public var numberWomenHeader:TextField;
      
      public var elevatorExpand:TextField;
      
      public var numberVisitor:TextField;
      
      public var totalVisitor:TextField;
      
      public var currentWorkArea:TextField;
      
      public var btnConfirmWorkTime:SimpleButton;
      
      public var btnDestroy:SimpleButton;
      
      public var commentSlider:UI_VisitorInfoSlider;
      
      public var btnMove:SimpleButton;
      
      public var staminaBar:MovieClip;
      
      public var statificationMeter:MovieClip;
      
      public var currentCash:TextField;
      
      public var btnConfirmWorkArea:SimpleButton;
      
      public var promotionCost:TextField;
      
      public var upgradeCost:TextField;
      
      public var commentMask:MovieClip;
      
      public var numberVisitorHeader:TextField;
      
      public var boothName:TextField;
      
      public var upgradeSlider:UI_BoothInfoSlider;
      
      public var currentWorkTime:TextField;
      
      public var upgradeEffect:TextField;
      
      public var commentInfo:TextField;
      
      public var numberWomen:TextField;
      
      public var facilityType:TextField;
      
      public var workAreaDial:MovieClip;
      
      public var expBar:MovieClip;
      
      public var averageItemPrice:TextField;
      
      public var btnUpgrade:SimpleButton;
      
      public var dragArea:MovieClip;
      
      internal var _relation:MovieClip;
      
      internal var starList:Array = new Array();
      
      internal var dragPos:Point;
      
      public function InformationTable()
      {
         var _loc2_:* = undefined;
         super();
         if(Boolean(star1) && Boolean(star2) && Boolean(star3))
         {
            starList.push(star1);
            starList.push(star2);
            starList.push(star3);
         }
         var _loc1_:* = 0;
         while(_loc1_ < starList.length)
         {
            starList[_loc1_].gotoAndStop("Inactive");
            _loc1_++;
         }
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
         if(btnUpgrade)
         {
            btnUpgrade.addEventListener(MouseEvent.CLICK,UpgradeProgress);
         }
         if(btnDestroy != null)
         {
            btnDestroy.addEventListener(MouseEvent.CLICK,DestroyProgress);
         }
         btnClose.addEventListener(MouseEvent.CLICK,CloseProgress);
         dragArea.addEventListener(MouseEvent.MOUSE_DOWN,StartDrag);
         _loc1_ = 0;
         while(_loc1_ < numChildren)
         {
            _loc2_ = getChildAt(_loc1_);
            if(_loc2_ as SimpleButton)
            {
               _loc2_.tabEnabled = false;
            }
            _loc1_++;
         }
         dragPos = new Point(0,0);
      }
      
      internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = undefined;
         if(_relation as Booth)
         {
            _loc2_ = 0;
            while(_loc2_ < _relation.boothLevel)
            {
               if(_loc2_ in starList)
               {
                  starList[_loc2_].gotoAndStop("Active");
               }
               _loc2_++;
            }
            _relation.addEventListener(BoothEvent.END_UPGRADE,afterUpgradeCheck);
            if(_relation.boothLevel >= _relation.MAX_LEVEL)
            {
               btnUpgrade.enabled = false;
               btnUpgrade.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
            }
         }
         else if(_relation as Employee)
         {
            _loc2_ = 0;
            while(_loc2_ < _relation.employeeLevel)
            {
               if(_loc2_ in starList)
               {
                  starList[_loc2_].gotoAndStop("Active");
               }
               _loc2_++;
            }
            _relation.addEventListener(VisitorEvent.END_PROMOTE,afterPromoteCheck);
            if(!_relation.canBePromoted())
            {
               btnUpgrade.enabled = false;
               btnUpgrade.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
            }
         }
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      internal function UpgradeProgress(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(btnUpgrade.enabled)
         {
            _loc2_ = _relation.world;
            if(_relation as Booth)
            {
               _loc3_ = BoothList.getUpgradeCost(Utility.getClass(_relation),_relation.boothLevel - 1);
               if(_relation is FacilityElevator)
               {
                  _loc3_ += Math.max(_relation.roomList.length - 2,0) * (BoothList.getExpandCost(_relation.boothLevel) - BoothList.getExpandCost(_relation.boothLevel - 1));
               }
               if(_loc2_.cash >= _loc3_)
               {
                  _relation.upgradeBooth();
                  _loc2_.addCash(-_loc3_);
                  _loc2_.upgradeReport += _loc3_;
                  starList[_relation.boothLevel].gotoAndPlay("Transform");
                  btnUpgrade.enabled = false;
                  btnUpgrade.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
               }
               else
               {
                  _loc2_.showNotification(Notice.NOT_ENOUGH_CASH);
               }
            }
            else if(_relation as Employee)
            {
               _loc3_ = VisitorList.getPromotionCost(Utility.getClass(_relation),_relation.employeeLevel - 1);
               if(_loc2_.cash >= _loc3_)
               {
                  _relation.promote();
                  _loc2_.addCash(-_loc3_);
                  _relation.paid += _loc3_;
                  starList[_relation.employeeLevel].gotoAndPlay("Transform");
                  btnUpgrade.enabled = false;
                  btnUpgrade.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
               }
               else
               {
                  _loc2_.showNotification(Notice.NOT_ENOUGH_CASH);
               }
            }
         }
      }
      
      internal function afterUpgradeCheck(param1:BoothEvent) : void
      {
         if(param1.boothLevel < _relation.MAX_LEVEL)
         {
            btnUpgrade.enabled = true;
            btnUpgrade.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
      }
      
      internal function afterPromoteCheck(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.canBePromoted())
         {
            btnUpgrade.enabled = true;
            btnUpgrade.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
      }
      
      internal function DestroyProgress(param1:MouseEvent) : void
      {
         if(_relation as Booth)
         {
            if(_relation.destroy())
            {
               CloseProgress(param1);
            }
         }
         else if(_relation as Employee)
         {
            _relation.fire();
            CloseProgress(param1);
         }
      }
      
      internal function StartDrag(param1:MouseEvent) : void
      {
         dragPos = globalToLocal(new Point(stage.mouseX,stage.mouseY));
         stage.addEventListener(MouseEvent.MOUSE_MOVE,DragProgress);
         stage.addEventListener(MouseEvent.MOUSE_UP,StopDrag);
      }
      
      internal function DragProgress(param1:MouseEvent) : void
      {
         this.x = stage.mouseX - dragPos.x;
         this.y = stage.mouseY - dragPos.y;
      }
      
      internal function StopDrag(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,DragProgress);
         stage.removeEventListener(MouseEvent.MOUSE_UP,StopDrag);
      }
      
      internal function CloseProgress(param1:MouseEvent) : void
      {
         closeTable();
      }
      
      public function closeTable() : void
      {
         dispatchEvent(new InformationTableEvent(InformationTableEvent.ON_CLOSE,this.x,this.y));
         if(this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
      
      public function set relation(param1:MovieClip) : void
      {
         _relation = param1;
      }
      
      public function get relation() : MovieClip
      {
         return _relation;
      }
      
      internal function removed(param1:Event) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,DragProgress);
         stage.removeEventListener(MouseEvent.MOUSE_UP,StopDrag);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
   }
}

