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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol877")]
   public dynamic class UIentertainerinformation extends InformationTable
   {
      
      public var workAreaShown:*;
      
      public var workTimeShown:*;
      
      public function UIentertainerinformation()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function UpdateEXPBar(param1:VisitorEvent) : void
      {
         expBar.expBarFill.scaleX = relation.employeeLevel < relation.MAX_LEVEL ? relation.expPercentage() : 1;
         if(!btnUpgrade.enabled)
         {
            if(relation.canBePromoted())
            {
               btnUpgrade.enabled = true;
               btnUpgrade.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
            }
         }
      }
      
      public function UpdateStaminaBar(param1:VisitorEvent) : void
      {
         staminaBar.barFill.scaleX = relation.stamina / 100;
      }
      
      public function UpdateWorkArea(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = relation.world;
         var _loc4_:* = Math.max(_loc3_.floorList.length - 1,0);
         if(_loc2_.name == "btnUp")
         {
            var _loc6_:Number = workAreaShown + 1;
            workAreaShown = _loc6_;
            if(workAreaShown > _loc4_)
            {
               workAreaShown = -1;
            }
            btnConfirmWorkArea.visible = true;
         }
         else if(_loc2_.name == "btnDown")
         {
            _loc6_ = workAreaShown - 1;
            workAreaShown = _loc6_;
            if(workAreaShown < -1)
            {
               workAreaShown = _loc4_;
            }
            btnConfirmWorkArea.visible = true;
         }
         checkWorkArea();
      }
      
      public function btnMoveOnClick(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = relation.world;
            _loc3_.setMovingMode(relation);
            this.closeTable();
         }
      }
      
      public function promoteUpdate(param1:VisitorEvent) : void
      {
         wagePerDay.text = ": $" + relation.getWage();
         checkPromote();
      }
      
      public function UpdateWorkTime(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.target;
         if(_loc2_.name == "btnUp")
         {
            if(workTimeShown == "Day")
            {
               workTimeShown = "Night";
            }
            else if(workTimeShown == "Night")
            {
               workTimeShown = "All";
            }
            else
            {
               workTimeShown = "Day";
            }
            btnConfirmWorkTime.visible = true;
         }
         else if(_loc2_.name == "btnDown")
         {
            if(workTimeShown == "Day")
            {
               workTimeShown = "All";
            }
            else if(workTimeShown == "Night")
            {
               workTimeShown = "Day";
            }
            else
            {
               workTimeShown = "Night";
            }
            btnConfirmWorkTime.visible = true;
         }
         checkWorkTime();
      }
      
      public function checkWorkTime() : void
      {
         currentWorkTime.textColor = workTimeShown == "Day" ? 65280 : (workTimeShown == "Night" ? 255 : 16711680);
         currentWorkTime.text = workTimeShown;
      }
      
      public function checkWorkArea() : void
      {
         if(workAreaShown == -1)
         {
            currentWorkArea.text = "All";
         }
         else if(workAreaShown == 0)
         {
            currentWorkArea.text = "Ground";
         }
         else
         {
            currentWorkArea.text = "Floor " + workAreaShown;
         }
      }
      
      public function confirmWorkArea(param1:MouseEvent) : void
      {
         relation.workArea = workAreaShown;
         btnConfirmWorkArea.visible = false;
      }
      
      public function confirmWorkTime(param1:MouseEvent) : void
      {
         var _loc2_:* = "";
         if(relation.startWorkTime == 10 && relation.finishWorkTime == 16)
         {
            _loc2_ = "Day";
         }
         else if(relation.startWorkTime == 16 && relation.finishWorkTime == 22)
         {
            _loc2_ = "Night";
         }
         else if(relation.startWorkTime == 10 && relation.finishWorkTime == 22)
         {
            _loc2_ = "All";
         }
         if(_loc2_ != workTimeShown)
         {
            if(!relation.goHome)
            {
               relation.payTime();
            }
         }
         if(workTimeShown == "Day")
         {
            relation.startWorkTime = 10;
            relation.finishWorkTime = 16;
         }
         else if(workTimeShown == "Night")
         {
            relation.startWorkTime = 16;
            relation.finishWorkTime = 22;
         }
         else if(workTimeShown == "All")
         {
            relation.startWorkTime = 10;
            relation.finishWorkTime = 22;
         }
         btnConfirmWorkTime.visible = false;
         wagePerDay.text = ": $" + Utility.numberToMoney(relation.getWage());
      }
      
      public function checkGoHome(param1:VisitorEvent) : void
      {
         btnMove.enabled = !relation.goHome;
         if(btnMove.enabled)
         {
            btnMove.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         else
         {
            btnMove.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
      }
      
      public function changeModelApperance(param1:MouseEvent) : void
      {
         relation.changeModel();
      }
      
      public function sliderBarChangePosition(param1:SliderBarEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         upgradeEffect.y = upgradeMask.y - _loc2_.getPosition() * (upgradeEffect.height - upgradeMask.height);
      }
      
      public function checkPromote() : void
      {
         upgradeEffect.text = VisitorList.getUpgradeEffect(relation);
         upgradeSlider.visible = upgradeEffect.height > upgradeMask.height;
         promotionCost.text = relation.employeeLevel < relation.MAX_LEVEL ? "$" + Utility.numberToMoney(VisitorList.getPromotionCost(Utility.getClass(relation),relation.employeeLevel - 1)) : "-";
      }
      
      internal function frame1() : *
      {
         staffType.autoSize = TextFieldAutoSize.CENTER;
         staffType.mouseEnabled = false;
         currentWorkArea.autoSize = TextFieldAutoSize.LEFT;
         currentWorkArea.mouseEnabled = false;
         upgradeEffect.mouseEnabled = false;
         upgradeEffect.autoSize = TextFieldAutoSize.LEFT;
         wagePerDay.mouseEnabled = false;
         btnConfirmWorkArea.visible = false;
         btnConfirmWorkTime.visible = false;
         btnMove.enabled = !relation.goHome;
         btnConfirmWorkArea.addEventListener(MouseEvent.CLICK,confirmWorkArea);
         btnConfirmWorkTime.addEventListener(MouseEvent.CLICK,confirmWorkTime);
         btnMove.addEventListener(MouseEvent.CLICK,btnMoveOnClick);
         btnChangeModel.addEventListener(MouseEvent.CLICK,changeModelApperance);
         relation.addEventListener(VisitorEvent.GO_HOME_UPDATE,checkGoHome);
         workAreaShown = relation.workArea;
         workTimeShown = "Unknown";
         if(relation.startWorkTime == 10 && relation.finishWorkTime == 16)
         {
            workTimeShown = "Day";
         }
         else if(relation.startWorkTime == 16 && relation.finishWorkTime == 22)
         {
            workTimeShown = "Night";
         }
         else if(relation.startWorkTime == 10 && relation.finishWorkTime == 22)
         {
            workTimeShown = "All";
         }
         if(this.relation is CrewJanitor)
         {
            staffType.text = "STAFF: JANITOR";
         }
         else if(this.relation is CrewElectrician)
         {
            staffType.text = "STAFF: ELECTRICIAN";
         }
         else if(this.relation is CrewSecurity)
         {
            staffType.text = "STAFF: SECURITY";
         }
         relation.addEventListener(VisitorEvent.EXP_GAIN,UpdateEXPBar);
         relation.addEventListener(VisitorEvent.STAMINA_UPDATE,UpdateStaminaBar);
         expBar.expBarFill.scaleX = relation.employeeLevel < relation.MAX_LEVEL ? relation.expPercentage() : 1;
         staminaBar.barFill.scaleX = relation.stamina / 100;
         relation.addEventListener(VisitorEvent.AFTER_FLASHING_PROMOTE,promoteUpdate);
         wagePerDay.text = ": $" + Utility.numberToMoney(relation.getWage());
         checkWorkArea();
         checkWorkTime();
         checkPromote();
         workAreaDial.addEventListener(MouseEvent.CLICK,UpdateWorkArea);
         workTimeDial.addEventListener(MouseEvent.CLICK,UpdateWorkTime);
         upgradeSlider.addEventListener(SliderBarEvent.CHANGE_POSITION,sliderBarChangePosition);
      }
   }
}

