package
{
   import Instance.UI_ParameterDetail;
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import adobe.utils.*;
   import fl.motion.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3086")]
   public dynamic class UI_StaffDetailInformation extends UI_ParameterDetail
   {
      
      public var currentList:Array;
      
      public var buttonList:*;
      
      public var workTimeAreaList:*;
      
      public var i:*;
      
      public function UI_StaffDetailInformation()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function InitializePage(param1:Event) : void
      {
         readCategory();
         addEventListener(Event.ENTER_FRAME,UpdateFrame);
         addEventListener(Event.REMOVED_FROM_STAGE,removePage);
      }
      
      public function changeCategory(param1:ParameterDetailEvent) : void
      {
         if(this.category != param1.param)
         {
            this.category = param1.param;
            this.page = 0;
            readCategory();
         }
      }
      
      public function changePage(param1:ParameterDetailEvent) : void
      {
         if(this.page != param1.param)
         {
            if(param1.param < 0)
            {
               this.page = this.maxPage - 1;
            }
            else if(param1.param >= this.maxPage)
            {
               this.page = 0;
            }
            else
            {
               this.page = param1.param;
            }
         }
         readCategory();
      }
      
      public function checkPageAndCategory(param1:ShopGameEvent) : void
      {
         readCategory();
      }
      
      public function readCategory() : void
      {
         var _loc3_:* = undefined;
         var _loc1_:Array = new Array();
         if(this.category == 0)
         {
            _loc1_ = world.janitorList.concat();
         }
         else if(this.category == 1)
         {
            _loc1_ = world.electricianList.concat();
         }
         else if(this.category == 2)
         {
            _loc1_ = world.securityList.concat();
         }
         else if(this.category == 3)
         {
            _loc1_ = world.entertainerList.concat();
         }
         this.maxPage = Math.max(Math.ceil(_loc1_.length / detailBoxList.length),1);
         if(this.page >= this.maxPage)
         {
            this.page = this.maxPage - 1;
         }
         currentList = [];
         var _loc2_:* = 0;
         while(_loc2_ < detailBoxList.length)
         {
            detailBoxList[_loc2_].removeEventListener(MouseEvent.CLICK,detailBoxOnClick);
            _loc3_ = _loc2_ + this.page * detailBoxList.length;
            if(_loc3_ < _loc1_.length)
            {
               detailBoxList[_loc2_].visible = true;
               detailBoxList[_loc2_].addEventListener(MouseEvent.CLICK,detailBoxOnClick);
            }
            else
            {
               detailBoxList[_loc2_].visible = false;
            }
            buttonList[_loc2_].visible = detailBoxList[_loc2_].visible;
            workTimeAreaList[_loc2_].visible = detailBoxList[_loc2_].visible;
            currentList.push(_loc1_[_loc3_]);
            _loc2_++;
         }
         pageInfo.text = this.page + 1 + "/" + this.maxPage;
         nextPageButton.visible = this.maxPage > 1;
         prevPageButton.visible = this.maxPage > 1;
      }
      
      public function parameterPromoteButtonOnClick(param1:MouseEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:* = buttonList.indexOf(param1.currentTarget);
         var _loc3_:* = param1.target;
         if(_loc3_.name == "promoteButton")
         {
            if(_loc3_.enabled)
            {
               if(_loc2_ in currentList)
               {
                  _loc4_ = VisitorList.getPromotionCost(Utility.getClass(currentList[_loc2_]),currentList[_loc2_].employeeLevel - 1);
                  if(world.cash >= _loc4_)
                  {
                     currentList[_loc2_].promote();
                     world.addCash(-_loc4_);
                     currentList[_loc2_].paid += _loc4_;
                  }
                  else
                  {
                     world.showNotification(Notice.NOT_ENOUGH_CASH);
                  }
               }
            }
         }
         else if(_loc3_.name == "fireButton")
         {
            if(_loc3_.enabled)
            {
               if(_loc2_ in currentList)
               {
                  currentList[_loc2_].fire();
               }
            }
         }
      }
      
      public function updateWorkTimeArea(param1:MouseEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = workTimeAreaList.indexOf(param1.currentTarget);
         var _loc3_:* = param1.target;
         if(_loc3_.name == "btnUp")
         {
            if(_loc3_.enabled)
            {
               if(_loc2_ in currentList)
               {
                  ++currentList[_loc2_].workArea;
               }
            }
         }
         else if(_loc3_.name == "btnDown")
         {
            if(_loc3_.enabled)
            {
               if(_loc2_ in currentList)
               {
                  --currentList[_loc2_].workArea;
               }
            }
         }
         else
         {
            _loc4_ = param1.currentTarget;
            _loc5_ = localToGlobal(new Point(detailBoxList[_loc2_].x + detailBoxList[_loc2_].width / 2,detailBoxList[_loc2_].y + detailBoxList[_loc2_].height / 2));
            if(_loc3_.name == "pullDownDay")
            {
               if(_loc4_.workTime.text != "Day" && !currentList[_loc2_].goHome)
               {
                  world.main.addCash(-currentList[_loc2_].getWage(),_loc5_);
               }
               if(currentList[_loc2_] is CrewEntertainer)
               {
                  currentList[_loc2_].startWorkTime = DefaultSetting.HOUR_OPEN;
                  currentList[_loc2_].finishWorkTime = 16;
               }
               else
               {
                  currentList[_loc2_].startWorkTime = DefaultSetting.HOUR_OPEN;
                  currentList[_loc2_].finishWorkTime = 19;
               }
               _loc4_.hideWorkTimePullDown();
            }
            else if(_loc3_.name == "pullDownNight")
            {
               if(_loc4_.workTime.text != "Night" && !currentList[_loc2_].goHome)
               {
                  world.main.addCash(-currentList[_loc2_].getWage(),_loc5_);
               }
               if(currentList[_loc2_] is CrewEntertainer)
               {
                  currentList[_loc2_].startWorkTime = 16;
                  currentList[_loc2_].finishWorkTime = DefaultSetting.HOUR_CLOSE;
               }
               else
               {
                  currentList[_loc2_].startWorkTime = 19;
                  currentList[_loc2_].finishWorkTime = 5;
               }
               _loc4_.hideWorkTimePullDown();
            }
            else if(_loc3_.name == "pullDownAll")
            {
               if(_loc4_.workTime.text != "All" && !currentList[_loc2_].goHome)
               {
                  world.main.addCash(-currentList[_loc2_].getWage(),_loc5_);
               }
               if(currentList[_loc2_] is CrewEntertainer)
               {
                  currentList[_loc2_].startWorkTime = DefaultSetting.HOUR_OPEN;
                  currentList[_loc2_].finishWorkTime = DefaultSetting.HOUR_CLOSE;
               }
               else
               {
                  currentList[_loc2_].startWorkTime = DefaultSetting.HOUR_OPEN;
                  currentList[_loc2_].finishWorkTime = 5;
               }
               _loc4_.hideWorkTimePullDown();
            }
         }
      }
      
      public function detailBoxOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = detailBoxList.indexOf(param1.currentTarget);
         if(_loc2_ in currentList)
         {
            currentList[_loc2_].dispatchEvent(new VisitorEvent(VisitorEvent.VISITOR_CLICK));
         }
      }
      
      public function UpdateFrame(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc2_:* = 0;
         while(_loc2_ < currentList.length)
         {
            if(detailBoxList[_loc2_].cropContainer.getChildByName("CroppedImage") != null)
            {
               detailBoxList[_loc2_].cropContainer.removeChild(detailBoxList[_loc2_].cropContainer.getChildByName("CroppedImage"));
            }
            if(detailBoxList[_loc2_].visible)
            {
               _loc3_ = Utility.crop(currentList[_loc2_],-45,-60,90,80);
               _loc3_.name = "CroppedImage";
               _loc4_ = currentList[_loc2_].localToGlobal(new Point(-1,0)).x;
               _loc5_ = currentList[_loc2_].localToGlobal(new Point(1,0)).x;
               if(_loc4_ > _loc5_)
               {
                  _loc3_.scaleX = -1;
               }
               else
               {
                  _loc3_.scaleX = 1;
               }
               _loc3_.x = 5 + _loc3_.width * Math.max(-1 * _loc3_.scaleX,0);
               _loc3_.y = 4;
               _loc3_.transform.colorTransform = currentList[_loc2_].transform.colorTransform;
               detailBoxList[_loc2_].cropContainer.addChild(_loc3_);
               _loc6_ = 0;
               while(_loc6_ < detailBoxList[_loc2_].starSymbol.length)
               {
                  if(_loc6_ < currentList[_loc2_].employeeLevel)
                  {
                     detailBoxList[_loc2_].starSymbol[_loc6_].gotoAndStop("Active");
                  }
                  else
                  {
                     detailBoxList[_loc2_].starSymbol[_loc6_].gotoAndStop("Inactive");
                  }
                  _loc6_++;
               }
               detailBoxList[_loc2_].staminaBar.maskBox.scaleX = currentList[_loc2_].stamina / 100;
               _loc7_ = new ColorTransform();
               if(currentList[_loc2_].stamina > 50)
               {
                  _loc7_.color = Color.interpolateColor(16746496,65280,(currentList[_loc2_].stamina - 50) / 50);
                  detailBoxList[_loc2_].staminaBar.fillBox.transform.colorTransform = _loc7_;
               }
               else
               {
                  _loc7_.color = Color.interpolateColor(16711680,16746496,currentList[_loc2_].stamina / 50);
                  detailBoxList[_loc2_].staminaBar.fillBox.transform.colorTransform = _loc7_;
               }
               if(currentList[_loc2_].employeeLevel < currentList[_loc2_].MAX_LEVEL)
               {
                  detailBoxList[_loc2_].expBar.maskBox.scaleX = currentList[_loc2_].expPercentage();
               }
               else
               {
                  detailBoxList[_loc2_].expBar.maskBox.scaleX = 1;
               }
               detailBoxList[_loc2_].currentDuty.textColor = currentList[_loc2_].inHome ? 16711680 : (currentList[_loc2_].goHome ? 16746496 : (currentList[_loc2_].arrival ? 34816 : 65280));
               detailBoxList[_loc2_].currentDuty.text = currentList[_loc2_].inHome ? "Out of duty" : (currentList[_loc2_].goHome ? "Leaving" : (currentList[_loc2_].arrival ? "Arrival" : "On Duty"));
            }
            if(buttonList[_loc2_].visible)
            {
               if(Boolean(currentList[_loc2_].onUpgrade) || !currentList[_loc2_].canBePromoted())
               {
                  buttonList[_loc2_].promoteButton.enabled = false;
                  buttonList[_loc2_].promoteButton.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
               }
               else
               {
                  buttonList[_loc2_].promoteButton.enabled = true;
                  buttonList[_loc2_].promoteButton.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
               }
            }
            if(workTimeAreaList[_loc2_].visible)
            {
               if(currentList[_loc2_].workArea == -1)
               {
                  workTimeAreaList[_loc2_].workArea.text = "All";
               }
               else if(currentList[_loc2_].workArea == 0)
               {
                  workTimeAreaList[_loc2_].workArea.text = "Ground";
               }
               else
               {
                  workTimeAreaList[_loc2_].workArea.text = "Floor " + currentList[_loc2_].workArea;
               }
               if(currentList[_loc2_] is CrewEntertainer)
               {
                  if(currentList[_loc2_].startWorkTime == 10 && currentList[_loc2_].finishWorkTime == 16)
                  {
                     workTimeAreaList[_loc2_].workTime.textColor = 65280;
                     workTimeAreaList[_loc2_].workTime.text = "Day";
                  }
                  else if(currentList[_loc2_].startWorkTime == 16 && currentList[_loc2_].finishWorkTime == 22)
                  {
                     workTimeAreaList[_loc2_].workTime.textColor = 255;
                     workTimeAreaList[_loc2_].workTime.text = "Night";
                  }
                  if(currentList[_loc2_].startWorkTime == 10 && currentList[_loc2_].finishWorkTime == 22)
                  {
                     workTimeAreaList[_loc2_].workTime.textColor = 16711680;
                     workTimeAreaList[_loc2_].workTime.text = "All";
                  }
               }
               else
               {
                  if(currentList[_loc2_].startWorkTime == 9 && currentList[_loc2_].finishWorkTime == 19)
                  {
                     workTimeAreaList[_loc2_].workTime.textColor = 65280;
                     workTimeAreaList[_loc2_].workTime.text = "Day";
                  }
                  else if(currentList[_loc2_].startWorkTime == 19 && currentList[_loc2_].finishWorkTime == 5)
                  {
                     workTimeAreaList[_loc2_].workTime.textColor = 255;
                     workTimeAreaList[_loc2_].workTime.text = "Night";
                  }
                  if(currentList[_loc2_].startWorkTime == 9 && currentList[_loc2_].finishWorkTime == 5)
                  {
                     workTimeAreaList[_loc2_].workTime.textColor = 16711680;
                     workTimeAreaList[_loc2_].workTime.text = "All";
                  }
               }
            }
            _loc2_++;
         }
      }
      
      public function closeTheDetail(param1:MouseEvent) : void
      {
         world.main.GameInterface.deactiveAllDetailButton();
         world.main.GameInterface.hideDetail();
      }
      
      public function removePage(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,UpdateFrame);
         removeEventListener(Event.REMOVED_FROM_STAGE,removePage);
      }
      
      internal function frame1() : *
      {
         pageInfo.mouseEnabled = false;
         currentList = new Array();
         detailBoxList.push(detailBox0);
         detailBoxList.push(detailBox1);
         detailBoxList.push(detailBox2);
         detailBoxList.push(detailBox3);
         detailBoxList.push(detailBox4);
         detailBoxList.push(detailBox5);
         detailBoxList.push(detailBox6);
         detailBoxList.push(detailBox7);
         buttonList = new Array();
         buttonList.push(paramButton0);
         buttonList.push(paramButton1);
         buttonList.push(paramButton2);
         buttonList.push(paramButton3);
         buttonList.push(paramButton4);
         buttonList.push(paramButton5);
         buttonList.push(paramButton6);
         buttonList.push(paramButton7);
         workTimeAreaList = new Array();
         workTimeAreaList.push(workTimeArea0);
         workTimeAreaList.push(workTimeArea1);
         workTimeAreaList.push(workTimeArea2);
         workTimeAreaList.push(workTimeArea3);
         workTimeAreaList.push(workTimeArea4);
         workTimeAreaList.push(workTimeArea5);
         workTimeAreaList.push(workTimeArea6);
         workTimeAreaList.push(workTimeArea7);
         addEventListener(Event.ADDED_TO_STAGE,InitializePage);
         addEventListener(ParameterDetailEvent.CHANGE_CATEGORY,changeCategory);
         addEventListener(ParameterDetailEvent.CHANGE_PAGE,changePage);
         this.world.addEventListener(ShopGameEvent.HIRE_STAFF,checkPageAndCategory);
         this.world.addEventListener(ShopGameEvent.FIRE_STAFF,checkPageAndCategory);
         btnClose.addEventListener(MouseEvent.CLICK,closeTheDetail);
         i = 0;
         while(i < buttonList.length)
         {
            buttonList[i].addEventListener(MouseEvent.CLICK,parameterPromoteButtonOnClick);
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
         i = 0;
         while(i < workTimeAreaList.length)
         {
            workTimeAreaList[i].addEventListener(MouseEvent.CLICK,updateWorkTimeArea);
            _loc2_ = i + 1;
            i = _loc2_;
         }
      }
   }
}

