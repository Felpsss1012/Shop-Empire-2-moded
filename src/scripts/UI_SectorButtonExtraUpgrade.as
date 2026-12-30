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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3162")]
   public dynamic class UI_SectorButtonExtraUpgrade extends UI_ParameterDetail
   {
      
      public var currentList:Array;
      
      public var i:*;
      
      public var currentPage:*;
      
      public function UI_SectorButtonExtraUpgrade()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function InitializePage(param1:Event) : void
      {
         readCategory();
         world.addEventListener(ShopGameEvent.CASH_UPDATE,checkCurrentCash);
         addEventListener(Event.REMOVED_FROM_STAGE,removePage);
      }
      
      public function readCategory() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:Array = new Array();
         _loc1_ = world.extraUpgradeList.concat();
         this.maxPage = Math.max(Math.ceil(_loc1_.length / detailBoxList.length),1);
         if(this.page >= this.maxPage)
         {
            this.page = this.maxPage - 1;
         }
         currentList = [];
         i = 0;
         while(i < detailBoxList.length)
         {
            _loc2_ = i + this.page * detailBoxList.length;
            if(_loc2_ in _loc1_)
            {
               detailBoxList[i].upgradeTitle.text = _loc1_[_loc2_].header.toUpperCase();
               detailBoxList[i].upgradeDescription.text = _loc1_[_loc2_].description;
               detailBoxList[i].upgradeSymbol.gotoAndStop(_loc1_[_loc2_].header);
               if(world.upgradePurchaseList.indexOf(_loc1_[_loc2_]) < 0)
               {
                  if(checkConditionList(_loc1_[_loc2_]))
                  {
                     _loc4_ = world.main;
                     _loc5_ = _loc1_[_loc2_].price;
                     _loc6_ = _loc4_.getRunningMission();
                     if(_loc6_ != null && _loc6_.note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase() && _loc1_[_loc2_].header == "Basement Lv 1")
                     {
                        detailBoxList[i].purchaseValue.text = "Free";
                        _loc5_ = 0;
                     }
                     else
                     {
                        detailBoxList[i].purchaseValue.text = "$ " + Utility.numberToMoney(_loc1_[_loc2_].price) + ",-";
                     }
                     if(world.cash >= _loc5_)
                     {
                        detailBoxList[i].purchaseValue.textColor = 65074;
                        detailBoxList[i].upgradeSymbol.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
                     }
                     else
                     {
                        detailBoxList[i].purchaseValue.textColor = 16711680;
                        detailBoxList[i].upgradeSymbol.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
                     }
                     detailBoxList[i].btnPurchase.enabled = true;
                     detailBoxList[i].btnPurchase.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
                  }
                  else
                  {
                     detailBoxList[i].purchaseValue.text = _loc1_[_loc2_].requirmentInfo ? _loc1_[_loc2_].requirmentInfo : "Need more requirment";
                     detailBoxList[i].purchaseValue.textColor = 255;
                     detailBoxList[i].upgradeSymbol.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
                     detailBoxList[i].btnPurchase.enabled = false;
                     detailBoxList[i].btnPurchase.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
                  }
               }
               else
               {
                  detailBoxList[i].upgradeSymbol.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
                  detailBoxList[i].purchaseValue.text = "Purchased";
                  detailBoxList[i].purchaseValue.textColor = 14652679;
                  detailBoxList[i].btnPurchase.enabled = false;
                  detailBoxList[i].btnPurchase.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
               }
               _loc3_ = detailBoxList[i].purchaseValue.getTextFormat();
               _loc3_.size = checkConditionList(_loc1_[_loc2_]) ? 15 : 10;
               detailBoxList[i].purchaseValue.setTextFormat(_loc3_);
               detailBoxList[i].visible = true;
               currentList.push(_loc1_[_loc2_]);
            }
            else
            {
               detailBoxList[i].visible = false;
            }
            var _loc8_:Number = i + 1;
            i = _loc8_;
         }
         pageInfo.text = this.page + 1 + "/" + this.maxPage;
         nextPageButton.visible = this.maxPage > 1;
         prevPageButton.visible = this.maxPage > 1;
      }
      
      public function checkConditionList(param1:Object) : Boolean
      {
         var _loc2_:* = true;
         if(UpgradeList.UPGRADE_AVAILABLE.indexOf(param1) == 4)
         {
            _loc2_ = world.checkUpgradeIndex(3);
         }
         if(UpgradeList.UPGRADE_AVAILABLE.indexOf(param1) == 5)
         {
            _loc2_ = world.checkUpgradeIndex(4);
         }
         return _loc2_;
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
      
      public function detailBoxOnClick(param1:MouseEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = param1.target;
         if(_loc3_ == _loc2_.btnPurchase && Boolean(_loc3_.enabled))
         {
            _loc4_ = detailBoxList.indexOf(_loc2_);
            if(_loc4_ in currentList)
            {
               _loc5_ = currentList[_loc4_].price;
               _loc6_ = world.main;
               _loc7_ = _loc6_.getRunningMission();
               if(_loc7_ != null && _loc7_.note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase() && currentList[_loc4_].header == "Basement Lv 1")
               {
                  _loc5_ = 0;
               }
               if(world.cash >= _loc5_)
               {
                  _loc6_.addCash(-_loc5_);
                  world.extraReport += _loc5_;
                  world.addExtraUpgrade(currentList[_loc4_]);
                  readCategory();
                  closePage(param1);
               }
               else
               {
                  world.showNotification(Notice.NOT_ENOUGH_CASH);
               }
            }
         }
      }
      
      public function checkCurrentCash(param1:ShopGameEvent) : void
      {
         var _loc2_:* = 0;
         while(_loc2_ < currentList.length)
         {
            if(world.upgradePurchaseList.indexOf(currentList[_loc2_]) < 0)
            {
               if(checkConditionList(currentList[_loc2_]))
               {
                  if(world.cash < currentList[_loc2_].price)
                  {
                     detailBoxList[_loc2_].purchaseValue.textColor = 16711680;
                     detailBoxList[_loc2_].upgradeSymbol.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
                  }
                  else
                  {
                     detailBoxList[_loc2_].purchaseValue.textColor = 65074;
                     detailBoxList[_loc2_].upgradeSymbol.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
                  }
               }
            }
            _loc2_++;
         }
      }
      
      public function removePage(param1:Event) : void
      {
         world.removeEventListener(ShopGameEvent.CASH_UPDATE,checkCurrentCash);
         removeEventListener(Event.REMOVED_FROM_STAGE,removePage);
      }
      
      public function closePage(param1:MouseEvent) : void
      {
         var _loc2_:* = world.main;
         _loc2_.GameInterface.btnExtra.isActive = false;
         _loc2_.GameInterface.btnSelect.isActive = true;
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
         currentPage = 0;
         addEventListener(ParameterDetailEvent.CHANGE_PAGE,changePage);
         addEventListener(Event.ADDED_TO_STAGE,InitializePage);
         btnClose.addEventListener(MouseEvent.CLICK,closePage);
      }
   }
}

