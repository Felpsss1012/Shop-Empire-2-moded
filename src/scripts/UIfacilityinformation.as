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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol819")]
   public dynamic class UIfacilityinformation extends InformationTable
   {
      
      public var initUpgradeCost:*;
      
      public function UIfacilityinformation()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function showList() : void
      {
         numberVisitorHeader.text = relation is FacilityElevator || relation is FacilityEscalator ? "Passanger" : (relation is FacilityRestroom ? "Gent" : (relation is FacilityParkingLot ? "Current car" : "Current visitor"));
         numberWomenHeader.visible = relation is FacilityRestroom;
         numberWomen.visible = relation is FacilityRestroom;
         elevatorExpand.visible = relation is FacilityElevator;
         var _loc1_:* = relation.getMaxCapacity();
         if(relation is FacilityElevator)
         {
            elevatorExpand.text = "Drag the body to expand\nExpand Cost : " + Utility.numberToMoney(BoothList.getExpandCost(relation.boothLevel - 1)) + "/room";
         }
         if(relation is FacilityRestroom)
         {
            numberVisitor.text = "" + relation.menList.length + "/" + (_loc1_ <= 0 ? "-" : _loc1_);
            numberWomen.text = "" + relation.womenList.length + "/" + (_loc1_ <= 0 ? "-" : _loc1_);
         }
         else if(relation is FacilityParkingLot)
         {
            numberVisitor.text = "" + relation.carList.length + "/2";
         }
         else
         {
            numberVisitor.text = "" + relation.visitorList.length + "/" + (_loc1_ <= 0 ? "-" : _loc1_);
         }
      }
      
      public function correctUpgradeCost(param1:BoothEvent) : void
      {
         var _loc2_:* = BoothList.getUpgradeCost(Utility.getClass(relation),relation.boothLevel - 1);
         if(relation is FacilityElevator)
         {
            _loc2_ += Math.max(relation.roomList.length - 2,0) * (BoothList.getExpandCost(relation.boothLevel) - BoothList.getExpandCost(relation.boothLevel - 1));
         }
         upgradeCost.text = relation.boothLevel < relation.MAX_LEVEL ? "$" + Utility.numberToMoney(_loc2_) : "-";
         checkUpgradeEffect();
      }
      
      public function checkUpgradeEffect() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = BoothList.getUpgradeEffect(relation);
         if(relation is FacilityElevator)
         {
            _loc2_ = BoothList.getMaxVisitor(Utility.getClass(relation),relation.boothLevel);
            _loc3_ = relation.world;
            if(_loc3_.checkUpgradeByName("Deluxe Elevator"))
            {
               _loc2_ *= 2;
            }
            _loc1_ = _loc1_.replace(/&elevatorCapacity/g,"" + _loc2_ + "");
         }
         upgradeEffect.text = _loc1_;
         upgradeSlider.visible = upgradeEffect.height > upgradeMask.height;
      }
      
      public function sliderBarChangePosition(param1:SliderBarEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         upgradeEffect.y = upgradeMask.y - _loc2_.getPosition() * (upgradeEffect.height - upgradeMask.height);
      }
      
      public function updateList(param1:Event) : void
      {
         showList();
      }
      
      internal function frame1() : *
      {
         numberVisitorHeader.mouseEnabled = false;
         numberVisitor.mouseEnabled = false;
         numberWomenHeader.mouseEnabled = false;
         numberWomen.mouseEnabled = false;
         upgradeCost.mouseEnabled = false;
         upgradeEffect.mouseEnabled = false;
         upgradeEffect.autoSize = TextFieldAutoSize.LEFT;
         showList();
         checkUpgradeEffect();
         facilityType.autoSize = TextFieldAutoSize.CENTER;
         upgradeCost.mouseEnabled = false;
         facilityType.text = BoothList.compareShowNameByType(Utility.getClass(this.relation)).toUpperCase();
         initUpgradeCost = relation.boothLevel < relation.MAX_LEVEL ? BoothList.getUpgradeCost(Utility.getClass(relation),relation.boothLevel - 1) : 0;
         if(relation is FacilityElevator)
         {
            initUpgradeCost += Math.max(relation.roomList.length - 2,0) * (BoothList.getExpandCost(relation.boothLevel) - BoothList.getExpandCost(relation.boothLevel - 1));
            relation.addEventListener(BoothEvent.ELEVATOR_EXPANDED,correctUpgradeCost);
         }
         upgradeCost.text = relation.boothLevel < relation.MAX_LEVEL ? "$" + Utility.numberToMoney(initUpgradeCost) : "-";
         upgradeSlider.addEventListener(SliderBarEvent.CHANGE_POSITION,sliderBarChangePosition);
         relation.addEventListener(BoothEvent.END_UPGRADE,correctUpgradeCost);
         addEventListener(Event.ENTER_FRAME,updateList);
      }
   }
}

