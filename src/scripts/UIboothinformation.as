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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol899")]
   public dynamic class UIboothinformation extends InformationTable
   {
      
      public function UIboothinformation()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function checkUpgradeEffect() : void
      {
         upgradeEffect.text = BoothList.getUpgradeEffect(relation);
         upgradeSlider.visible = upgradeEffect.height > upgradeMask.height;
      }
      
      public function correctUpgradeCost(param1:BoothEvent) : void
      {
         upgradeCost.text = relation.boothLevel < relation.MAX_LEVEL ? "$" + Utility.numberToMoney(BoothList.getUpgradeCost(Utility.getClass(relation),relation.boothLevel - 1)) : "-";
         checkUpgradeEffect();
      }
      
      public function boothNameOnClick(param1:MouseEvent) : void
      {
         if(boothName.type != TextFieldType.INPUT)
         {
            setToInput();
         }
      }
      
      public function confirmChange(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.ENTER)
         {
            setToDynamic();
            relation.boothName = boothName.text;
            stage.removeEventListener(KeyboardEvent.KEY_UP,confirmChange);
         }
      }
      
      public function tableOnClose(param1:InformationTableEvent) : void
      {
         setToDynamic();
         relation.boothName = boothName.text;
         boothName.removeEventListener(MouseEvent.CLICK,boothNameOnClick);
         removeEventListener(InformationTableEvent.ON_CLOSE,tableOnClose);
      }
      
      public function setToInput() : void
      {
         var _loc1_:* = relation.world;
         _loc1_.canScroll = false;
         boothName.type = TextFieldType.INPUT;
         boothName.background = true;
         boothName.textColor = 0;
         boothName.maxChars = 12;
         boothName.setSelection(0,boothName.maxChars);
         stage.addEventListener(KeyboardEvent.KEY_UP,confirmChange);
      }
      
      public function setToDynamic() : void
      {
         var _loc1_:* = relation.world;
         _loc1_.canScroll = true;
         boothName.type = TextFieldType.DYNAMIC;
         boothName.background = false;
         boothName.textColor = 16777215;
         stage.removeEventListener(KeyboardEvent.KEY_UP,confirmChange);
      }
      
      public function showList() : void
      {
         var _loc1_:* = relation.getMaxCapacity();
         numberVisitor.text = "" + relation.visitorList.length + "/" + (_loc1_ <= 0 ? "-" : _loc1_);
         totalVisitor.text = "" + relation.visitorVisit;
         var _loc2_:* = BoothList.getAverageItemPriceByType(Utility.getClass(relation),relation.boothLevel - 1);
         var _loc3_:* = relation.world;
         if(relation is BoothCinema)
         {
            _loc2_ = Math.round(_loc2_ * (1 + _loc3_.popularity / 150));
         }
         averageItemPrice.text = "$" + Utility.numberToMoney(_loc2_);
         revenue.text = "$" + Utility.numberToMoney(relation.revenue);
      }
      
      public function updateList(param1:Event) : void
      {
         showList();
      }
      
      public function sliderBarChangePosition(param1:SliderBarEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         upgradeEffect.y = upgradeMask.y - _loc2_.getPosition() * (upgradeEffect.height - upgradeMask.height);
      }
      
      internal function frame1() : *
      {
         boothType.autoSize = TextFieldAutoSize.CENTER;
         boothType.mouseEnabled = false;
         upgradeEffect.autoSize = TextFieldAutoSize.LEFT;
         numberVisitor.mouseEnabled = false;
         totalVisitor.mouseEnabled = false;
         averageItemPrice.mouseEnabled = false;
         revenue.mouseEnabled = false;
         upgradeCost.mouseEnabled = false;
         itemPriceHeader.mouseEnabled = false;
         revenue.autoSize = TextFieldAutoSize.RIGHT;
         boothType.text = BoothList.compareShowNameByType(Utility.getClass(this.relation)).toUpperCase();
         boothName.text = this.relation.boothName;
         upgradeCost.text = relation.boothLevel < relation.MAX_LEVEL ? "$" + Utility.numberToMoney(BoothList.getUpgradeCost(Utility.getClass(relation),relation.boothLevel - 1)) : "-";
         checkUpgradeEffect();
         upgradeEffect.text = BoothList.getUpgradeEffect(relation);
         relation.addEventListener(BoothEvent.END_UPGRADE,correctUpgradeCost);
         if(relation is BoothCinema)
         {
            itemPriceHeader.text = "Ticket/person";
         }
         else if(relation is BoothArcade)
         {
            itemPriceHeader.text = "Price/game";
         }
         setToDynamic();
         boothName.addEventListener(MouseEvent.CLICK,boothNameOnClick);
         addEventListener(Event.ENTER_FRAME,updateList);
         addEventListener(InformationTableEvent.ON_CLOSE,tableOnClose);
         upgradeSlider.addEventListener(SliderBarEvent.CHANGE_POSITION,sliderBarChangePosition);
         showList();
      }
   }
}

