package
{
   import Instance.UI_ParameterDetail;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3011")]
   public dynamic class UI_BoothDetailInformation extends UI_ParameterDetail
   {
      
      public var currentList:Array;
      
      public var i:*;
      
      public function UI_BoothDetailInformation()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function InitializePage(param1:Event) : void
      {
         hallDetail.updateDetail(world.hall);
         readCategory();
         addEventListener(Event.ENTER_FRAME,UpdateFrame);
         addEventListener(Event.REMOVED_FROM_STAGE,removePage);
      }
      
      public function changeCategory(param1:ParameterDetailEvent) : void
      {
         if(this.category != param1.param)
         {
            saveCurrentName();
            this.category = param1.param;
            this.page = 0;
            readCategory();
         }
      }
      
      public function changePage(param1:ParameterDetailEvent) : void
      {
         saveCurrentName();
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
      
      public function closeTheDetail(param1:MouseEvent) : void
      {
         world.main.GameInterface.deactiveAllDetailButton();
         world.main.GameInterface.hideDetail();
      }
      
      public function checkHallCondition(param1:ShopGameEvent) : void
      {
         hallDetail.updateDetail(world.hall);
      }
      
      public function readCategory() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc13_:* = undefined;
         var _loc14_:* = undefined;
         var _loc15_:* = undefined;
         var _loc16_:* = undefined;
         var _loc1_:Array = new Array();
         if(this.category != 3)
         {
            if(this.category != 4)
            {
               _loc2_ = 0;
               while(_loc2_ < world.boothList.length)
               {
                  _loc3_ = world.boothList[_loc2_];
                  if(this.category == 0)
                  {
                     if(BoothList.GENERAL_STORE_LIST.indexOf(Utility.getClass(_loc3_)) >= 0)
                     {
                        _loc1_.push(_loc3_);
                     }
                  }
                  else if(this.category == 1)
                  {
                     if(BoothList.FOOD_CENTER_LIST.indexOf(Utility.getClass(_loc3_)) >= 0)
                     {
                        _loc1_.push(_loc3_);
                     }
                  }
                  else if(this.category == 2)
                  {
                     if(BoothList.ENTERTAINMENT_LIST.indexOf(Utility.getClass(_loc3_)) >= 0)
                     {
                        _loc1_.push(_loc3_);
                     }
                  }
                  _loc2_++;
               }
            }
            else
            {
               hallDetail.updateDetail(world.hall);
            }
         }
         else
         {
            _loc1_ = world.facilityList.concat();
         }
         pageInfo.visible = this.category != 4;
         hallDetail.visible = this.category == 4;
         arrowPos.visible = this.category != 4;
         btnClose.visible = this.category != 4;
         this.maxPage = Math.max(Math.ceil(_loc1_.length / detailBoxList.length),1);
         if(this.page >= this.maxPage)
         {
            this.page = this.maxPage - 1;
         }
         currentList = [];
         _loc2_ = 0;
         while(_loc2_ < detailBoxList.length)
         {
            _loc4_ = _loc2_ + this.page * detailBoxList.length;
            _loc5_ = detailBoxList[_loc2_].getChildByName("boothIcon");
            if(_loc5_ != null)
            {
               _loc5_.parent.removeChild(_loc5_);
            }
            if(_loc4_ in _loc1_)
            {
               _loc6_ = RelationList.BOOTH_CLASS_LIST.indexOf(Utility.getClass(_loc1_[_loc4_]));
               _loc7_ = new RelationList.BTN_CLASS_LIST[_loc6_]();
               _loc7_.x = detailBoxList[_loc2_].boothIconPosition.x;
               _loc7_.y = detailBoxList[_loc2_].boothIconPosition.y;
               _loc7_.isActive = true;
               _loc7_.disableButton();
               _loc7_.buttonMode = true;
               _loc7_.name = "boothIcon";
               _loc8_ = detailBoxList[_loc2_].getChildIndex(detailBoxList[_loc2_].boothIconPosition);
               detailBoxList[_loc2_].addChildAt(_loc7_,_loc8_ + 1);
               detailBoxList[_loc2_].boothType.text = BoothList.compareShowNameByType(Utility.getClass(_loc1_[_loc4_]));
               if(BoothList.BOOTH_AVAILABLE.indexOf(Utility.getClass(_loc1_[_loc4_])) < 0)
               {
                  detailBoxList[_loc2_].boothName.visible = false;
               }
               else
               {
                  detailBoxList[_loc2_].boothName.visible = true;
                  detailBoxList[_loc2_].boothName.text = _loc1_[_loc4_].boothName;
               }
               if(!(_loc1_[_loc4_] is FacilityElevator || _loc1_[_loc4_] is FacilityEscalator))
               {
                  if(_loc1_[_loc4_].onFloor == null)
                  {
                     detailBoxList[_loc2_].boothFloor.text = "Ground";
                  }
                  else
                  {
                     _loc10_ = _loc1_[_loc4_].world;
                     _loc11_ = _loc10_.floorList.indexOf(_loc1_[_loc4_].onFloor) + 1;
                     if(_loc11_ > 0)
                     {
                        detailBoxList[_loc2_].boothFloor.text = Utility.numberToOrdinal(_loc11_) + " Floor";
                     }
                     else
                     {
                        _loc12_ = _loc10_.basementList.indexOf(_loc1_[_loc4_].onFloor) + 1;
                        detailBoxList[_loc2_].boothFloor.text = "Base " + _loc12_;
                     }
                  }
               }
               else
               {
                  _loc13_ = 0;
                  _loc14_ = 0;
                  if(_loc1_[_loc4_] is FacilityElevator)
                  {
                     _loc13_ = _loc1_[_loc4_].getRoomFloorIndex(0);
                     _loc14_ = _loc1_[_loc4_].getRoomFloorIndex(_loc1_[_loc4_].roomList.length - 1);
                  }
                  else if(_loc1_[_loc4_] is FacilityEscalator)
                  {
                     _loc13_ = _loc1_[_loc4_].getBottomIndex();
                     _loc14_ = _loc1_[_loc4_].getTopIndex();
                  }
                  _loc15_ = _loc13_ == 0 ? "Ground" : (_loc13_ > 0 ? Utility.numberToOrdinal(_loc13_) + " Floor" : "Base " + Math.abs(_loc13_));
                  _loc16_ = _loc14_ == 0 ? "Ground" : (_loc14_ > 0 ? Utility.numberToOrdinal(_loc14_) + " Floor" : "Base " + Math.abs(_loc14_));
                  detailBoxList[_loc2_].boothFloor.text = _loc15_ + " to " + _loc16_;
               }
               detailBoxList[_loc2_].btnUpgrade.enabled = _loc1_[_loc4_].upgradeAble;
               if(detailBoxList[_loc2_].btnUpgrade.enabled)
               {
                  detailBoxList[_loc2_].btnUpgrade.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
               }
               else
               {
                  detailBoxList[_loc2_].btnUpgrade.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
               }
               _loc9_ = -1;
               if(_loc1_[_loc4_].boothLevel < _loc1_[_loc4_].MAX_LEVEL && Boolean(_loc1_[_loc4_].upgradeAble))
               {
                  _loc9_ = BoothList.getUpgradeCost(Utility.getClass(_loc1_[_loc4_]),_loc1_[_loc4_].boothLevel - 1);
                  if(_loc1_[_loc4_] is FacilityElevator)
                  {
                     _loc9_ += Math.max(_loc1_[_loc4_].roomList.length - 2,0) * (BoothList.getExpandCost(_loc1_[_loc4_].boothLevel) - BoothList.getExpandCost(_loc1_[_loc4_].boothLevel - 1));
                  }
               }
               detailBoxList[_loc2_].upgradeCost.text = _loc1_[_loc4_].boothLevel < _loc1_[_loc4_].MAX_LEVEL && Boolean(_loc1_[_loc4_].upgradeAble) ? "$" + Utility.numberToMoney(_loc9_) : "-";
               detailBoxList[_loc2_].visible = true;
               currentList.push(_loc1_[_loc4_]);
            }
            else
            {
               detailBoxList[_loc2_].visible = false;
            }
            detailBoxList[_loc2_].exitChangeNameMode();
            _loc2_++;
         }
         pageInfo.text = this.page + 1 + "/" + this.maxPage;
         nextPageButton.visible = this.maxPage > 1;
         prevPageButton.visible = this.maxPage > 1;
      }
      
      public function saveCurrentName() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < currentList.length)
         {
            if(detailBoxList[_loc1_].visible)
            {
               if(detailBoxList[_loc1_].boothName.type == TextFieldType.INPUT)
               {
                  currentList[_loc1_].boothName = detailBoxList[_loc1_].boothName.text;
               }
            }
            _loc1_++;
         }
         this.world.canScroll = true;
      }
      
      public function detailBoxOnClick(param1:MouseEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = param1.target;
         var _loc3_:* = detailBoxList.indexOf(param1.currentTarget);
         if(_loc2_ != param1.currentTarget)
         {
            _loc4_ = _loc2_ is SimpleButton && _loc2_.enabled || !(_loc2_ is SimpleButton);
            if(_loc4_)
            {
               if(_loc2_.name == "boothIcon")
               {
                  if(_loc3_ in currentList)
                  {
                     currentList[_loc3_].dispatchEvent(new BoothEvent(BoothEvent.BOOTH_CLICK));
                  }
               }
               else if(_loc2_.name == "btnUpgrade")
               {
                  if(_loc3_ in currentList)
                  {
                     _loc5_ = BoothList.getUpgradeCost(Utility.getClass(currentList[_loc3_]),currentList[_loc3_].boothLevel - 1);
                     if(currentList[_loc3_] is FacilityElevator)
                     {
                        _loc5_ += Math.max(currentList[_loc3_].roomList.length - 2,0) * (BoothList.getExpandCost(currentList[_loc3_].boothLevel) - BoothList.getExpandCost(currentList[_loc3_].boothLevel - 1));
                     }
                     if(world.cash >= _loc5_)
                     {
                        currentList[_loc3_].upgradeBooth();
                        world.addCash(-_loc5_);
                        world.upgradeReport += _loc5_;
                     }
                     else
                     {
                        world.showNotification(Notice.NOT_ENOUGH_CASH);
                     }
                  }
               }
               else if(_loc2_.name == "btnDestroy")
               {
                  if(_loc3_ in currentList)
                  {
                     currentList[_loc3_].destroy();
                  }
               }
               else if(_loc2_.name == "boothName")
               {
                  _loc6_ = 0;
                  while(_loc6_ < detailBoxList.length)
                  {
                     if(_loc6_ == _loc3_)
                     {
                        detailBoxList[_loc6_].enterChangeNameMode(currentList[_loc3_]);
                     }
                     else
                     {
                        detailBoxList[_loc6_].exitChangeNameMode();
                     }
                     _loc6_++;
                  }
                  this.world.canScroll = false;
               }
            }
         }
      }
      
      public function UpdateFrame(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = 0;
         while(_loc2_ < currentList.length)
         {
            if(detailBoxList[_loc2_].visible)
            {
               _loc3_ = 0;
               while(_loc3_ < detailBoxList[_loc2_].starSymbol.length)
               {
                  detailBoxList[_loc2_].starSymbol[_loc3_].visible = currentList[_loc2_].upgradeAble;
                  if(currentList[_loc2_].upgradeAble)
                  {
                     if(_loc3_ < currentList[_loc2_].boothLevel)
                     {
                        detailBoxList[_loc2_].starSymbol[_loc3_].gotoAndStop("Active");
                     }
                     else
                     {
                        detailBoxList[_loc2_].starSymbol[_loc3_].gotoAndStop("Inactive");
                     }
                  }
                  else
                  {
                     detailBoxList[_loc2_].starSymbol[_loc3_].gotoAndStop("Inactive");
                  }
                  _loc3_++;
               }
               _loc4_ = -1;
               if(currentList[_loc2_].boothLevel < currentList[_loc2_].MAX_LEVEL && Boolean(currentList[_loc2_].upgradeAble))
               {
                  _loc4_ = BoothList.getUpgradeCost(Utility.getClass(currentList[_loc2_]),currentList[_loc2_].boothLevel - 1);
                  if(currentList[_loc2_] is FacilityElevator)
                  {
                     _loc4_ += Math.max(currentList[_loc2_].roomList.length - 2,0) * (BoothList.getExpandCost(currentList[_loc2_].boothLevel) - BoothList.getExpandCost(currentList[_loc2_].boothLevel - 1));
                  }
               }
               detailBoxList[_loc2_].upgradeCost.text = currentList[_loc2_].boothLevel < currentList[_loc2_].MAX_LEVEL ? "$" + Utility.numberToMoney(_loc4_) : "-";
               _loc5_ = detailBoxList[_loc2_].getChildByName("boothIcon");
               if(_loc5_ != null)
               {
                  _loc5_.transform.colorTransform = currentList[_loc2_].transform.colorTransform;
               }
            }
            _loc2_++;
         }
      }
      
      public function removePage(param1:Event) : void
      {
         saveCurrentName();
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
         i = 0;
         while(i < detailBoxList.length)
         {
            detailBoxList[i].addEventListener(MouseEvent.CLICK,detailBoxOnClick);
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
         addEventListener(Event.ADDED_TO_STAGE,InitializePage);
         addEventListener(ParameterDetailEvent.CHANGE_CATEGORY,changeCategory);
         addEventListener(ParameterDetailEvent.CHANGE_PAGE,changePage);
         this.world.addEventListener(ShopGameEvent.BOOTH_CREATED,checkPageAndCategory);
         this.world.addEventListener(ShopGameEvent.BOOTH_DESTROYED,checkPageAndCategory);
         if(this.world.hall != null)
         {
            hallDetail.previewHall.image.gotoAndStop(this.world.hall.boothLevel);
         }
         else
         {
            hallDetail.previewHall.image.gotoAndStop(1);
         }
         world.addEventListener(ShopGameEvent.HALL_ON_UPDATE,checkHallCondition);
         hallDetail.btnClose.addEventListener(MouseEvent.CLICK,closeTheDetail);
         btnClose.addEventListener(MouseEvent.CLICK,closeTheDetail);
      }
   }
}

