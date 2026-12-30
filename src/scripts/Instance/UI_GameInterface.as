package Instance
{
   import Instance.events.*;
   import Instance.modules.*;
   import Instance.ui.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import greensock.*;
   import greensock.easing.*;
   import greensock.plugins.*;
   
   public class UI_GameInterface extends MovieClip
   {
      
      public var facilitySector:UI_SectorButtonFacility;
      
      public var btnMailBox:UI_ButtonMailBox;
      
      public var speedButton2x:UI_ButtonSpeed2x;
      
      public var btnCancelBuild:SimpleButton;
      
      public var speedButton1x:UI_ButtonSpeed1x;
      
      public var btnDetailStaff:BtnParameterStaff;
      
      public var btnDetailVisitor:BtnParameterVisitor;
      
      public var saveNote:MovieClip;
      
      public var notice:MovieClip;
      
      public var flagSymbol:MovieClip;
      
      public var transferPanel:MovieClip;
      
      public var tipsPanel:MovieClip;
      
      public var btnQuestionMark:SimpleButton;
      
      public var btnPauseResume:UI_ButtonPauseResume;
      
      public var soundControl:MovieClip;
      
      public var missionMask:MovieClip;
      
      public var btnEntertainment:UI_ButtonEntertainment;
      
      public var btnStatistic:UI_ButtonStatistic;
      
      public var btnTransfer:SimpleButton;
      
      public var upgradeSector:UI_SectorButtonExtraUpgrade;
      
      public var miniMap:UI_Minimap;
      
      public var btnFacility:UI_ButtonFacility;
      
      public var btnLegend:SimpleButton;
      
      public var popularityMeter:TextField;
      
      public var playerName:TextField;
      
      public var btnDrag:UI_ButtonDrag;
      
      public var btnAchievement:SimpleButton;
      
      public var visitorDetail:UI_VisitorDetailInformation;
      
      public var btnShop:UI_ButtonShop;
      
      public var dayPassedText:TextField;
      
      public var btnMiniMap:SimpleButton;
      
      public var btnFood:UI_ButtonFood;
      
      public var legendBox:MovieClip;
      
      public var budgetPage:MovieClip;
      
      public var btnStaff:UI_ButtonEmployee;
      
      public var btnMenu:SimpleButton;
      
      public var btnGamesfree:SimpleButton;
      
      public var blackScreen:MovieClip;
      
      public var entertainmentSector:UI_SectorButtonEntertainment;
      
      public var boothDetail:UI_BoothDetailInformation;
      
      public var btnReverseBuild:SimpleButton;
      
      public var btnWorldMap:SimpleButton;
      
      public var foodSector:UI_SectorButtonFood;
      
      public var shopSector:UI_SectorButtonShop;
      
      public var rewardData:TextField;
      
      public var btnExtra:UI_ButtonExtra;
      
      public var gameClock:UI_Clock;
      
      public var workTimeSetting:MovieClip;
      
      public var staffDetail:UI_StaffDetailInformation;
      
      public var btnDetailBooth:BtnParameterBooth;
      
      public var cashLabel:TextField;
      
      public var currentCashShown:TextField;
      
      public var staffSector:UI_SectorButtonStaff;
      
      public var rewardMask:MovieClip;
      
      public var currentMission:TextField;
      
      public var btnSelect:UI_ButtonSelect;
      
      public var speedButton3x:UI_ButtonSpeed3x;
      
      internal const CCTV_X:* = 45;
      
      internal const CCTV_Y:* = 60;
      
      internal const CCTV_WIDTH:* = 240;
      
      internal const CCTV_HEIGHT:* = 150;
      
      internal const NOTIFICATION_X:* = 630;
      
      internal const NOTIFICATION_Y:* = 410;
      
      internal var _informationClip:MovieClip;
      
      internal var _toggleButtonList:Array = new Array();
      
      internal var speedButtonList:Array = new Array();
      
      internal var detailButtonList:Array = new Array();
      
      internal var detailShown:MovieClip;
      
      internal var visitorDetailPosition:Point;
      
      internal var staffDetailPosition:Point;
      
      internal var boothDetailPosition:Point;
      
      internal var miniMapPosition:Point;
      
      internal var sectorPosition:Number;
      
      internal var upgradePosition:Point;
      
      internal var budgetPosition:Point;
      
      internal var transferPanelPosition:Point;
      
      internal var legendBoxPosition:Point;
      
      internal var currentSector:MovieClip;
      
      internal var blackScreenContainer:MovieClip = new MovieClip();
      
      internal var menuContainer:MovieClip = new MovieClip();
      
      internal var cctvContainer:MovieClip = new MovieClip();
      
      internal var miniMapContainer:MovieClip = new MovieClip();
      
      internal var legendContainer:MovieClip = new MovieClip();
      
      internal var cctv:MovieClip;
      
      internal var cctvTime:Number;
      
      internal var theRoot:*;
      
      internal var notificationList:* = new Array();
      
      internal var _cash:Number;
      
      internal var blinkTextDelay:* = 0;
      
      public function UI_GameInterface()
      {
         var _loc2_:* = undefined;
         super();
         initToggleButton();
         initSpeedButton();
         initDetailButton();
         visitorDetail.visible = false;
         visitorDetailPosition = new Point(visitorDetail.x,visitorDetail.y);
         removeChild(visitorDetail);
         staffDetail.visible = false;
         staffDetailPosition = new Point(staffDetail.x,staffDetail.y);
         removeChild(staffDetail);
         boothDetail.visible = false;
         boothDetailPosition = new Point(boothDetail.x,boothDetail.y);
         removeChild(boothDetail);
         removeChild(shopSector);
         removeChild(foodSector);
         removeChild(entertainmentSector);
         removeChild(staffSector);
         removeChild(facilitySector);
         upgradePosition = new Point(upgradeSector.x,upgradeSector.y);
         removeChild(upgradeSector);
         budgetPosition = new Point(budgetPage.x,budgetPage.y);
         budgetPage.relation = this;
         removeChild(budgetPage);
         transferPanelPosition = new Point(transferPanel.x,transferPanel.y);
         removeChild(transferPanel);
         removeChild(notice);
         tipsPanel.relation = this;
         removeChild(tipsPanel);
         legendBoxPosition = new Point(legendBox.x,legendBox.y);
         removeChild(legendBox);
         cctv = null;
         cctvTime = 0;
         sectorPosition = 38;
         currentSector = null;
         playerName.mouseEnabled = false;
         removeChild(blackScreen);
         currentMission.mouseEnabled = false;
         currentMission.autoSize = TextFieldAutoSize.CENTER;
         rewardData.mouseEnabled = false;
         rewardData.autoSize = TextFieldAutoSize.RIGHT;
         miniMapPosition = new Point(miniMap.x,miniMap.y);
         removeChild(miniMap);
         addChildAt(blackScreenContainer,0);
         addChildAt(menuContainer,0);
         addChildAt(legendContainer,0);
         addChildAt(miniMapContainer,0);
         btnMiniMap.addEventListener(MouseEvent.CLICK,btnMiniMapOnClick);
         btnTransfer.addEventListener(MouseEvent.CLICK,btnTransferOnClick);
         btnLegend.addEventListener(MouseEvent.CLICK,btnLegendOnClick);
         btnTransfer.addEventListener(MouseEvent.MOUSE_OVER,btnTransferOnOver);
         btnMenu.addEventListener(MouseEvent.MOUSE_OVER,btnOnOver);
         btnAchievement.addEventListener(MouseEvent.MOUSE_OVER,btnOnOver);
         btnLegend.addEventListener(MouseEvent.MOUSE_OVER,btnOnOver);
         legendBox.btnClose.addEventListener(MouseEvent.CLICK,legendBoxBtnCloseOnClick);
         var _loc1_:* = 0;
         while(_loc1_ < numChildren)
         {
            _loc2_ = getChildAt(_loc1_);
            if(_loc2_ as SimpleButton)
            {
               _loc2_.tabEnabled = false;
            }
            _loc1_++;
         }
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         playerName.text = theRoot.playerName + "\'s MALL";
         dayPassedText.text = "Day " + theRoot.dayPass;
         btnGamesfree.addEventListener(MouseEvent.CLICK,theRoot.linkToGamesfree);
         stage.addEventListener(ShopGameEvent.SPEED_CHANGE,UpdateSpeed);
      }
      
      internal function UpdateSpeed(param1:ShopGameEvent) : void
      {
         if(param1.speed == 0)
         {
            blackScreenContainer.addChild(blackScreen);
         }
         else if(blackScreenContainer.getChildByName(blackScreen.name))
         {
            blackScreenContainer.removeChild(blackScreen);
         }
      }
      
      internal function initToggleButton() : void
      {
         _toggleButtonList.push(btnMailBox);
         _toggleButtonList.push(btnSelect);
         _toggleButtonList.push(btnDrag);
         _toggleButtonList.push(btnShop);
         _toggleButtonList.push(btnFood);
         _toggleButtonList.push(btnEntertainment);
         _toggleButtonList.push(btnStaff);
         _toggleButtonList.push(btnFacility);
         _toggleButtonList.push(btnExtra);
         _toggleButtonList.push(btnStatistic);
         btnSelect.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,btnSelectSetEnabled);
         btnSelect.addEventListener(ToggleButtonEvent.FORCE_ACTIVATE,btnSelectSetDisabled);
         var _loc1_:* = 0;
         while(_loc1_ < toggleButtonList.length)
         {
            toggleButtonList[_loc1_].addEventListener(ToggleButtonEvent.ACTIVATE,btnToggleOnActive);
            if(toggleButtonList[_loc1_] != btnSelect)
            {
               toggleButtonList[_loc1_].addEventListener(ToggleButtonEvent.DEACTIVATE,btnToggleOnDeactive);
            }
            if(toggleButtonList[_loc1_].somethingNew != null)
            {
               toggleButtonList[_loc1_].somethingNew.visible = false;
            }
            _loc1_++;
         }
         btnMailBox.addEventListener(ToggleButtonEvent.ACTIVATE,ShowActiveSector);
         btnMailBox.addEventListener(ToggleButtonEvent.DEACTIVATE,HideActiveSector);
         btnMailBox.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,HideActiveSector);
         btnShop.addEventListener(ToggleButtonEvent.ACTIVATE,ShowActiveSector);
         btnShop.addEventListener(ToggleButtonEvent.DEACTIVATE,HideActiveSector);
         btnShop.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,HideActiveSector);
         btnFood.addEventListener(ToggleButtonEvent.ACTIVATE,ShowActiveSector);
         btnFood.addEventListener(ToggleButtonEvent.DEACTIVATE,HideActiveSector);
         btnFood.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,HideActiveSector);
         btnEntertainment.addEventListener(ToggleButtonEvent.ACTIVATE,ShowActiveSector);
         btnEntertainment.addEventListener(ToggleButtonEvent.DEACTIVATE,HideActiveSector);
         btnEntertainment.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,HideActiveSector);
         btnStaff.addEventListener(ToggleButtonEvent.ACTIVATE,ShowActiveSector);
         btnStaff.addEventListener(ToggleButtonEvent.DEACTIVATE,HideActiveSector);
         btnStaff.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,HideActiveSector);
         btnFacility.addEventListener(ToggleButtonEvent.ACTIVATE,ShowActiveSector);
         btnFacility.addEventListener(ToggleButtonEvent.DEACTIVATE,HideActiveSector);
         btnFacility.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,HideActiveSector);
         btnExtra.addEventListener(ToggleButtonEvent.ACTIVATE,ShowActiveSector);
         btnExtra.addEventListener(ToggleButtonEvent.DEACTIVATE,HideActiveSector);
         btnExtra.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,HideActiveSector);
         btnStatistic.addEventListener(ToggleButtonEvent.ACTIVATE,ShowActiveSector);
         btnStatistic.addEventListener(ToggleButtonEvent.DEACTIVATE,HideActiveSector);
         btnStatistic.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,HideActiveSector);
         btnSelect.isActive = true;
         addEventListener(Event.ENTER_FRAME,checkNewThing);
      }
      
      internal function checkNewThing(param1:Event) : void
      {
         btnMailBox.somethingNew.visible = theRoot.newTips.length > 0;
      }
      
      internal function initSpeedButton() : void
      {
         speedButtonList.push(speedButton1x);
         speedButtonList.push(speedButton2x);
         speedButtonList.push(speedButton3x);
         speedButton1x.isActive = true;
         speedButton1x.disableButton();
         var _loc1_:* = 0;
         while(_loc1_ < speedButtonList.length)
         {
            speedButtonList[_loc1_].addEventListener(ToggleButtonEvent.ACTIVATE,speedBtnOnActive);
            speedButtonList[_loc1_].addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,speedBtnOnDeactive);
            _loc1_++;
         }
         btnPauseResume.addEventListener(ToggleButtonEvent.ACTIVATE,pauseButtonOnClick);
         btnPauseResume.addEventListener(ToggleButtonEvent.DEACTIVATE,resumeButtonOnClick);
         btnPauseResume.addEventListener(ToggleButtonEvent.FORCE_ACTIVATE,pauseButtonOnClick);
         btnPauseResume.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,resumeButtonOnClick);
      }
      
      internal function initDetailButton() : void
      {
         detailButtonList.push(btnDetailVisitor);
         detailButtonList.push(btnDetailStaff);
         detailButtonList.push(btnDetailBooth);
         var _loc1_:* = 0;
         while(_loc1_ < detailButtonList.length)
         {
            detailButtonList[_loc1_].addEventListener(ToggleButtonEvent.ACTIVATE,btnDetailOnActive);
            detailButtonList[_loc1_].addEventListener(ToggleButtonEvent.DEACTIVATE,btnDetailOnDeactive);
            _loc1_++;
         }
      }
      
      internal function btnSelectSetEnabled(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.enableButton();
      }
      
      internal function btnSelectSetDisabled(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.disableButton();
      }
      
      internal function btnToggleOnActive(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         deactiveAllToggleButton(_loc2_);
         if(_loc2_ == btnSelect)
         {
            _loc2_.disableButton();
         }
      }
      
      internal function btnToggleOnDeactive(param1:ToggleButtonEvent) : void
      {
         btnSelect.isActive = true;
      }
      
      public function deactiveAllToggleButton(param1:DisplayObject = null) : void
      {
         var _loc2_:* = 0;
         while(_loc2_ < toggleButtonList.length)
         {
            if(toggleButtonList[_loc2_] != param1)
            {
               if(toggleButtonList[_loc2_].isActive)
               {
                  toggleButtonList[_loc2_].isActive = false;
               }
            }
            _loc2_++;
         }
      }
      
      internal function btnTransferOnOver(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            notice.text = "Send cash to another country.";
         }
         else if(theRoot.numberCountryData() > 1)
         {
            notice.text = "Transfer available in " + theRoot.transferCountdown + " day" + (theRoot.transferCountdown > 1 ? "s." : ".");
         }
         else
         {
            notice.text = "Unlock another country to\naccess this.";
         }
         notice.x = _loc2_.x + _loc2_.width / 2;
         notice.y = _loc2_.y;
         addChild(notice);
         _loc2_.addEventListener(MouseEvent.MOUSE_OUT,outFromIcon);
      }
      
      internal function btnOnOver(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         notice.text = _loc2_ == btnMenu ? "Menu" : (_loc2_ == btnAchievement ? "Achievement" : (_loc2_ == btnLegend ? "Manual" : ""));
         notice.x = _loc2_.x + _loc2_.width / 2;
         notice.y = _loc2_.y;
         addChild(notice);
         _loc2_.addEventListener(MouseEvent.MOUSE_OUT,outFromIcon);
      }
      
      internal function outFromIcon(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(notice.parent != null)
         {
            notice.parent.removeChild(notice);
         }
         _loc2_.removeEventListener(MouseEvent.MOUSE_OUT,outFromIcon);
      }
      
      internal function speedBtnOnActive(param1:ToggleButtonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:* = param1.currentTarget;
         deactiveAllSpeedButton(_loc2_);
         _loc2_.disableButton();
         if(!btnPauseResume.isActive)
         {
            if(_loc2_ == speedButton1x)
            {
               _loc3_ = 1;
            }
            else if(_loc2_ == speedButton2x)
            {
               _loc3_ = 2;
            }
            else if(_loc2_ == speedButton3x)
            {
               _loc3_ = 3;
            }
            stage.dispatchEvent(new ShopGameEvent(ShopGameEvent.SPEED_CHANGE,null,null,_loc3_));
         }
      }
      
      internal function speedBtnOnDeactive(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.enableButton();
      }
      
      internal function pauseButtonOnClick(param1:ToggleButtonEvent) : void
      {
         stage.dispatchEvent(new ShopGameEvent(ShopGameEvent.SPEED_CHANGE,null,null,0));
      }
      
      internal function resumeButtonOnClick(param1:ToggleButtonEvent) : void
      {
         var _loc2_:int = 0;
         if(speedButton1x.isActive)
         {
            _loc2_ = 1;
         }
         else if(speedButton2x.isActive)
         {
            _loc2_ = 2;
         }
         else if(speedButton3x.isActive)
         {
            _loc2_ = 3;
         }
         stage.dispatchEvent(new ShopGameEvent(ShopGameEvent.SPEED_CHANGE,null,null,_loc2_));
      }
      
      public function deactiveAllSpeedButton(param1:DisplayObject = null) : void
      {
         var _loc2_:* = 0;
         while(_loc2_ < speedButtonList.length)
         {
            if(speedButtonList[_loc2_] != param1)
            {
               speedButtonList[_loc2_].isActive = false;
            }
            _loc2_++;
         }
      }
      
      internal function btnTransferOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            if(!transferPanel.onTween)
            {
               if(getChildByName(transferPanel.name) == null)
               {
                  transferPanel.x = transferPanelPosition.x;
                  transferPanel.y = transferPanelPosition.y;
                  transferPanel.scaleX = 1;
                  transferPanel.scaleY = 1;
                  transferPanel.alpha = 1;
                  addChild(transferPanel);
                  TweenLite.from(transferPanel,0.5,{
                     "x":btnTransfer.x + btnTransfer.width / 2,
                     "y":btnTransfer.y + btnTransfer.height / 2,
                     "scaleX":0,
                     "scaleY":0,
                     "alpha":0,
                     "onComplete":transferPanel.setOnTween,
                     "onCompleteParams":[false]
                  });
               }
               else
               {
                  transferPanel.setOnTween(true);
                  TweenLite.to(transferPanel,0.5,{
                     "x":btnTransfer.x + btnTransfer.width / 2,
                     "y":btnTransfer.y + btnTransfer.height / 2,
                     "scaleX":0,
                     "scaleY":0,
                     "alpha":0,
                     "onComplete":transferPanel.parent.removeChild,
                     "onCompleteParams":[transferPanel]
                  });
               }
            }
         }
      }
      
      internal function btnLegendOnClick(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            if(!legendBox.onTween)
            {
               if(legendContainer.getChildByName(legendBox.name))
               {
                  closeLegend();
               }
               else
               {
                  openLegend();
               }
            }
         }
      }
      
      internal function legendBoxBtnCloseOnClick(param1:Event) : void
      {
         closeLegend();
      }
      
      internal function openLegend() : void
      {
         legendBox.setOnTween(true);
         legendBox.x = legendBoxPosition.x;
         legendBox.y = legendBoxPosition.y;
         legendBox.scaleX = 1;
         legendBox.scaleY = 1;
         legendBox.alpha = 1;
         legendContainer.addChild(legendBox);
         TweenLite.from(legendBox,0.5,{
            "x":btnLegend.x + btnLegend.width / 2,
            "y":btnLegend.y + btnLegend.height / 2,
            "scaleX":0,
            "scaleY":0,
            "alpha":0,
            "onComplete":legendBox.setOnTween,
            "onCompleteParams":[false]
         });
      }
      
      internal function closeLegend() : void
      {
         legendBox.setOnTween(true);
         TweenLite.to(legendBox,0.5,{
            "x":btnLegend.x + btnLegend.width / 2,
            "y":btnLegend.y + btnLegend.height / 2,
            "scaleX":0,
            "scaleY":0,
            "alpha":0,
            "onComplete":legendBox.parent.removeChild,
            "onCompleteParams":[legendBox]
         });
      }
      
      public function closeTransfer() : void
      {
         if(getChildByName(transferPanel.name) != null)
         {
            transferPanel.setOnTween(true);
            TweenLite.to(transferPanel,0.5,{
               "x":btnTransfer.x + btnTransfer.width / 2,
               "y":btnTransfer.y + btnTransfer.height / 2,
               "scaleX":0,
               "scaleY":0,
               "alpha":0,
               "onComplete":transferPanel.parent.removeChild,
               "onCompleteParams":[transferPanel]
            });
         }
      }
      
      internal function btnMiniMapOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            if(miniMap.parent == null)
            {
               miniMap.x = miniMapPosition.x;
               miniMap.y = miniMapPosition.y;
               miniMap.scaleX = 1;
               miniMap.scaleY = 1;
               miniMapContainer.addChild(miniMap);
               TweenLite.from(miniMap,0.5,{
                  "x":_loc2_.x,
                  "y":_loc2_.y,
                  "scaleX":0,
                  "scaleY":0
               });
            }
            else
            {
               TweenLite.to(miniMap,0.5,{
                  "x":_loc2_.x,
                  "y":_loc2_.y,
                  "scaleX":0,
                  "scaleY":0,
                  "onComplete":miniMap.parent.removeChild,
                  "onCompleteParams":[miniMap]
               });
            }
         }
      }
      
      internal function btnDetailOnActive(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         beginShowDetail(_loc2_);
         deactiveAllDetailButton(_loc2_);
         if(currentSector != null)
         {
            hideSector(currentSector);
         }
         hideUpgradeSector();
         hideStatistic();
         hideMailBox();
         deactiveAllToggleButton();
         btnSelect.isActive = true;
      }
      
      internal function btnDetailOnDeactive(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         hideDetail();
      }
      
      public function deactiveAllDetailButton(param1:DisplayObject = null) : *
      {
         var _loc2_:* = 0;
         while(_loc2_ < detailButtonList.length)
         {
            if(detailButtonList[_loc2_] != param1)
            {
               detailButtonList[_loc2_].isActive = false;
            }
            _loc2_++;
         }
      }
      
      internal function beginShowDetail(param1:MovieClip) : *
      {
         if(detailShown != null)
         {
            hideDetail(param1);
         }
         else
         {
            showDetail(param1);
         }
      }
      
      internal function showDetail(param1:DisplayObject) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = param1;
         if(_loc2_ == btnDetailVisitor)
         {
            detailShown = visitorDetail;
            _loc3_ = new Point(visitorDetailPosition.x,visitorDetailPosition.y);
         }
         else if(_loc2_ == btnDetailStaff)
         {
            detailShown = staffDetail;
            _loc3_ = new Point(staffDetailPosition.x,staffDetailPosition.y);
         }
         else if(_loc2_ == btnDetailBooth)
         {
            detailShown = boothDetail;
            _loc3_ = new Point(boothDetailPosition.x,boothDetailPosition.y);
         }
         else
         {
            detailShown = null;
         }
         if(detailShown != null)
         {
            menuContainer.addChild(detailShown);
            _loc4_ = globalToLocal(_loc2_.localToGlobal(new Point(_loc2_.arrowPos.x,_loc2_.arrowPos.y)));
            detailShown.visible = true;
            detailShown.width = 5;
            detailShown.scaleY = 0;
            detailShown.x = _loc4_.x;
            detailShown.y = _loc4_.y;
            TweenLite.to(detailShown,0.25,{
               "y":_loc3_.y,
               "scaleY":1,
               "onComplete":expandAgain,
               "onCompleteParams":[detailShown,_loc3_.x]
            });
            detailShown.dispatchEvent(new ShopGameEvent(ShopGameEvent.DETAIL_SHOWN));
         }
      }
      
      internal function expandAgain(param1:DisplayObject, param2:Number) : void
      {
         TweenLite.to(param1,0.25,{
            "x":param2,
            "scaleX":1,
            "onComplete":detailIsShown,
            "onCompleteParams":[param1]
         });
      }
      
      internal function detailIsShown(param1:DisplayObject) : void
      {
         var _loc2_:* = param1;
      }
      
      public function hideDetail(param1:DisplayObject = null) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(detailShown != null)
         {
            _loc2_ = null;
            if(detailShown == visitorDetail)
            {
               _loc2_ = btnDetailVisitor;
            }
            if(detailShown == staffDetail)
            {
               _loc2_ = btnDetailStaff;
            }
            if(detailShown == boothDetail)
            {
               _loc2_ = btnDetailBooth;
            }
            _loc3_ = globalToLocal(_loc2_.localToGlobal(new Point(_loc2_.arrowPos.x,_loc2_.arrowPos.y)));
            TweenLite.to(detailShown,0.25,{
               "x":_loc3_.x,
               "width":5,
               "onComplete":hideAgain,
               "onCompleteParams":[detailShown,_loc3_.y,param1]
            });
         }
      }
      
      internal function hideAgain(param1:DisplayObject, param2:Number, param3:DisplayObject = null) : void
      {
         TweenLite.to(param1,0.25,{
            "y":param2,
            "scaleY":0,
            "onComplete":hideObject,
            "onCompleteParams":[param1,param3]
         });
      }
      
      internal function hideObject(param1:DisplayObject, param2:DisplayObject = null) : void
      {
         if(param1 != null)
         {
            param1.visible = false;
         }
         if(detailShown != null)
         {
            if(detailShown.parent != null)
            {
               detailShown.parent.removeChild(detailShown);
            }
            detailShown = null;
         }
         if(param2 != null)
         {
            showDetail(param2);
         }
      }
      
      internal function ShowActiveSector(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_ == btnShop)
         {
            showSector(shopSector);
         }
         else if(_loc2_ == btnFood)
         {
            showSector(foodSector);
         }
         else if(_loc2_ == btnEntertainment)
         {
            showSector(entertainmentSector);
         }
         else if(_loc2_ == btnStaff)
         {
            showSector(staffSector);
         }
         else if(_loc2_ == btnFacility)
         {
            showSector(facilitySector);
         }
         else if(_loc2_ == btnExtra)
         {
            showUpgradeSector();
         }
         else if(_loc2_ == btnStatistic)
         {
            showStatistic();
         }
         else if(_loc2_ == btnMailBox)
         {
            showMailBox();
         }
         hideDetail();
         deactiveAllDetailButton();
      }
      
      internal function HideActiveSector(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_ == btnShop)
         {
            hideSector(shopSector);
         }
         else if(_loc2_ == btnFood)
         {
            hideSector(foodSector);
         }
         else if(_loc2_ == btnEntertainment)
         {
            hideSector(entertainmentSector);
         }
         else if(_loc2_ == btnStaff)
         {
            hideSector(staffSector);
         }
         else if(_loc2_ == btnFacility)
         {
            hideSector(facilitySector);
         }
         else if(_loc2_ == btnExtra)
         {
            hideUpgradeSector();
         }
         else if(_loc2_ == btnStatistic)
         {
            hideStatistic();
         }
         else if(_loc2_ == btnMailBox)
         {
            hideMailBox();
         }
      }
      
      internal function showSector(param1:DisplayObject) : void
      {
         addChildAt(param1,0);
         currentSector = param1 as MovieClip;
         currentSector.addEventListener(SectorPanelEvent.SECTOR_ITEM_ACTIVE,SectorPanelOnActive);
         var _loc2_:* = currentSector.globalToLocal(new Point(stage.mouseX,stage.mouseY));
         if(_loc2_.x <= currentSector.width && _loc2_.y >= 0 && _loc2_.y <= currentSector.height)
         {
            currentSector.x = sectorPosition;
            stage.addEventListener(MouseEvent.MOUSE_MOVE,unrevealSector);
         }
         else
         {
            currentSector.x = sectorPosition - currentSector.width + 20;
            stage.addEventListener(MouseEvent.MOUSE_MOVE,revealSector);
         }
         var _loc3_:* = currentSector.x - param1.width;
         TweenLite.from(currentSector,0.5,{"x":_loc3_});
         currentSector.dispatchEvent(new SectorPanelEvent(SectorPanelEvent.SECTOR_PANEL_ON_SHOW));
      }
      
      internal function showUpgradeSector() : void
      {
         upgradeSector.x = upgradePosition.x;
         upgradeSector.y = upgradePosition.y;
         upgradeSector.scaleX = 1;
         upgradeSector.scaleY = 1;
         upgradeSector.alpha = 1;
         menuContainer.addChild(upgradeSector);
         TweenLite.from(upgradeSector,0.5,{
            "x":btnExtra.x + btnExtra.width / 2,
            "y":btnExtra.y + btnExtra.height / 2,
            "scaleX":0,
            "scaleY":0,
            "alpha":0
         });
      }
      
      internal function hideUpgradeSector() : void
      {
         if(menuContainer.getChildByName(upgradeSector.name))
         {
            TweenLite.to(upgradeSector,0.5,{
               "x":btnExtra.x + btnExtra.width / 2,
               "y":btnExtra.y + btnExtra.height / 2,
               "scaleX":0,
               "scaleY":0,
               "alpha":0,
               "onComplete":menuContainer.removeChild,
               "onCompleteParams":[upgradeSector]
            });
         }
      }
      
      public function showStatistic(param1:Boolean = false) : void
      {
         if(menuContainer.getChildByName(budgetPage.name) == null)
         {
            budgetPage.x = budgetPosition.x;
            budgetPage.y = budgetPosition.y;
            budgetPage.scaleX = 1;
            budgetPage.scaleY = 1;
            budgetPage.alpha = 1;
            if(param1)
            {
               menuContainer.addChild(budgetPage);
               TweenLite.from(budgetPage,1,{
                  "x":stage.stageWidth / 2,
                  "y":stage.stageWidth / 2,
                  "scaleX":0,
                  "scaleY":0,
                  "alpha":0
               });
               budgetPage.timerToClose = 10 * 24;
               budgetPage.addEventListener(Event.ENTER_FRAME,budgetAutoClose);
               budgetPage.addEventListener(Event.REMOVED_FROM_STAGE,budgetIsClosed);
            }
            else
            {
               menuContainer.addChild(budgetPage);
               TweenLite.from(budgetPage,0.5,{
                  "x":btnStatistic.x + btnStatistic.width / 2,
                  "y":btnStatistic.y + btnStatistic.height / 2,
                  "scaleX":0,
                  "scaleY":0,
                  "alpha":0
               });
               budgetPage.timerToClose = -1;
            }
         }
         else
         {
            TweenLite.to(budgetPage,0.5,{
               "x":budgetPosition.x,
               "y":budgetPosition.y,
               "scaleX":1,
               "scaleY":1,
               "alpha":1
            });
            budgetPage.timerToClose = -1;
         }
      }
      
      public function hideStatistic(param1:Boolean = false) : void
      {
         if(menuContainer.getChildByName(budgetPage.name))
         {
            if(param1)
            {
               TweenLite.to(budgetPage,1,{
                  "x":stage.stageWidth / 2,
                  "y":stage.stageWidth / 2,
                  "scaleX":0,
                  "scaleY":0,
                  "alpha":0,
                  "onComplete":menuContainer.removeChild,
                  "onCompleteParams":[budgetPage]
               });
            }
            else
            {
               TweenLite.to(budgetPage,0.5,{
                  "x":btnStatistic.x + btnStatistic.width / 2,
                  "y":btnStatistic.y + btnStatistic.height / 2,
                  "scaleX":0,
                  "scaleY":0,
                  "alpha":0,
                  "onComplete":menuContainer.removeChild,
                  "onCompleteParams":[budgetPage]
               });
            }
         }
      }
      
      internal function showMailBox() : void
      {
         tipsPanel.scaleX = 1;
         tipsPanel.scaleY = 1;
         tipsPanel.alpha = 1;
         menuContainer.addChild(tipsPanel);
         TweenLite.from(tipsPanel,0.5,{
            "scaleX":0,
            "scaleY":0,
            "alpha":0
         });
      }
      
      internal function hideMailBox() : void
      {
         if(menuContainer.getChildByName(tipsPanel.name))
         {
            TweenLite.to(tipsPanel,0.5,{
               "scaleX":0,
               "scaleY":0,
               "alpha":0,
               "onComplete":menuContainer.removeChild,
               "onCompleteParams":[tipsPanel]
            });
         }
      }
      
      internal function budgetAutoClose(param1:Event) : void
      {
         if(budgetPage.timerToClose > 0)
         {
            --budgetPage.timerToClose;
         }
         else if(budgetPage.timerToClose == 0)
         {
            budgetPage.removeEventListener(Event.ENTER_FRAME,budgetAutoClose);
            hideStatistic(true);
         }
      }
      
      internal function budgetIsClosed(param1:Event) : void
      {
         budgetPage.timerToClose = -1;
         budgetPage.removeEventListener(Event.ENTER_FRAME,budgetAutoClose);
         budgetPage.removeEventListener(Event.REMOVED_FROM_STAGE,budgetIsClosed);
      }
      
      public function getCurrentDetail() : MovieClip
      {
         return detailShown;
      }
      
      internal function SectorPanelOnActive(param1:SectorPanelEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.removeEventListener(SectorPanelEvent.SECTOR_ITEM_ACTIVE,SectorPanelOnActive);
      }
      
      internal function revealSector(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         if(blackScreenContainer.numChildren <= 0)
         {
            _loc2_ = currentSector.globalToLocal(new Point(stage.mouseX,stage.mouseY));
            if(_loc2_.x <= currentSector.width && _loc2_.y >= 0 && _loc2_.y <= currentSector.height)
            {
               TweenLite.to(currentSector,0.5,{"x":sectorPosition});
               stage.removeEventListener(MouseEvent.MOUSE_MOVE,revealSector);
               stage.addEventListener(MouseEvent.MOUSE_MOVE,unrevealSector);
            }
         }
      }
      
      internal function unrevealSector(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(blackScreenContainer.numChildren <= 0)
         {
            _loc2_ = currentSector.globalToLocal(new Point(stage.mouseX,stage.mouseY));
            if(_loc2_.x > currentSector.width || _loc2_.y < 0 || _loc2_.y > currentSector.height)
            {
               _loc3_ = sectorPosition - currentSector.width + 20;
               TweenLite.to(currentSector,0.5,{"x":_loc3_});
               stage.addEventListener(MouseEvent.MOUSE_MOVE,revealSector);
               stage.removeEventListener(MouseEvent.MOUSE_MOVE,unrevealSector);
            }
         }
      }
      
      internal function hideSector(param1:DisplayObject) : void
      {
         var _loc2_:* = param1;
         if(_loc2_ as SectorPanel)
         {
            _loc2_.closeSector();
            _loc2_.removeEventListener(SectorPanelEvent.SECTOR_ITEM_ACTIVE,SectorPanelOnActive);
            stage.removeEventListener(MouseEvent.MOUSE_MOVE,revealSector);
            stage.removeEventListener(MouseEvent.MOUSE_MOVE,unrevealSector);
            currentSector = null;
         }
         var _loc3_:* = sectorPosition - param1.width;
         TweenLite.to(param1,0.5,{
            "x":_loc3_,
            "onComplete":removeObject,
            "onCompleteParams":[param1]
         });
      }
      
      internal function removeObject(param1:DisplayObject) : void
      {
         if(param1 != null && param1.parent != null)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      internal function set informationClip(param1:MovieClip) : void
      {
         _informationClip = param1;
      }
      
      internal function get informationClip() : MovieClip
      {
         return _informationClip;
      }
      
      public function activeCCTV(param1:DisplayObject, param2:DisplayObject) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         if(theRoot.cameraShown)
         {
            _loc3_ = param2.x - (param2.width + 50) / 2;
            _loc4_ = param2.y - CCTV_HEIGHT + 20;
            if(cctv == null)
            {
               _loc5_ = new UI_CCTV();
               _loc5_.captureBitmap(param1,_loc3_,_loc4_,param2.width + 50,param2.height);
               _loc5_.x = CCTV_X;
               _loc5_.y = CCTV_Y;
               _loc5_.maskOn(_loc5_.screen);
               addChild(_loc5_);
               cctv = _loc5_;
               cctv.btnTurnOff.addEventListener(MouseEvent.CLICK,turnOffCCTV);
               addEventListener(Event.ENTER_FRAME,CCTVPlayTime);
            }
            else
            {
               cctv.captureBitmap(param1,_loc3_,_loc4_,param2.width + 50,param2.height);
               cctv.x = CCTV_X;
               cctv.y = CCTV_Y;
               cctv.maskOn(cctv.screen);
            }
            cctvTime = 5 * 24;
         }
      }
      
      public function activeCCTVOnPoint(param1:DisplayObject, param2:Point, param3:Number = 240, param4:Number = 150) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         if(theRoot.cameraShown)
         {
            _loc5_ = param2.x - param3 / 2;
            _loc6_ = param2.y - param4;
            if(cctv == null)
            {
               _loc7_ = new UI_CCTV();
               _loc7_.captureBitmap(param1,_loc5_,_loc6_,param3,param4);
               _loc7_.x = CCTV_X;
               _loc7_.y = CCTV_Y;
               _loc7_.maskOn(_loc7_.screen);
               addChild(_loc7_);
               cctv = _loc7_;
               cctv.btnTurnOff.addEventListener(MouseEvent.CLICK,turnOffCCTV);
               addEventListener(Event.ENTER_FRAME,CCTVPlayTime);
            }
            else
            {
               cctv.captureBitmap(param1,_loc5_,_loc6_,param3,param4);
               cctv.x = CCTV_X;
               cctv.y = CCTV_Y;
               cctv.maskOn(cctv.screen);
            }
            cctvTime = 5 * 24;
         }
      }
      
      internal function turnOffCCTV(param1:MouseEvent) : void
      {
         if(cctv != null)
         {
            cctv.turnOff();
            cctv = null;
            removeEventListener(Event.ENTER_FRAME,CCTVPlayTime);
         }
      }
      
      internal function CCTVPlayTime(param1:Event) : void
      {
         if(cctvTime-- <= 0)
         {
            if(cctv != null)
            {
               cctv.turnOff();
               cctv = null;
            }
            removeEventListener(Event.ENTER_FRAME,CCTVPlayTime);
         }
      }
      
      public function disableAllButton(param1:Array = null) : void
      {
         var _loc2_:* = toggleButtonList.concat(speedButtonList.concat(detailButtonList));
         if(param1 == null)
         {
            param1 = [];
         }
         _loc2_.push(btnPauseResume);
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(param1.indexOf(_loc2_[_loc3_]) < 0)
            {
               if(_loc2_[_loc3_] as ToggleButton)
               {
                  _loc2_[_loc3_].disableButton();
               }
            }
            _loc3_++;
         }
      }
      
      public function enableAllButton() : void
      {
         var _loc1_:* = toggleButtonList.concat(speedButtonList.concat(detailButtonList));
         _loc1_.push(btnPauseResume);
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(_loc1_[_loc2_] as ToggleButton)
            {
               _loc1_[_loc2_].enableButton();
            }
            _loc2_++;
         }
      }
      
      public function set cash(param1:Number) : void
      {
         _cash = param1;
         if(_cash >= 0)
         {
            cashLabel.textColor = 2061316;
            currentCashShown.textColor = 2061316;
         }
         else
         {
            cashLabel.textColor = 16711680;
            currentCashShown.textColor = 16711680;
         }
         this.currentCashShown.text = Utility.numberToMoney(_cash) + ".-";
      }
      
      public function get cash() : Number
      {
         return _cash;
      }
      
      public function setCashTo(param1:Number) : void
      {
         TweenPlugin.activate([RoundPropsPlugin]);
         TweenMax.to(this,1.5,{
            "cash":param1,
            "roundProps":["cash"]
         });
      }
      
      public function addNotification(param1:String) : void
      {
         var _loc2_:* = new UI_Notification();
         _loc2_.notice.notificationText.text = param1;
         _loc2_.x = NOTIFICATION_X;
         _loc2_.y = NOTIFICATION_Y + _loc2_.height;
         addChildAt(_loc2_,0);
         _loc2_.addEventListener(Event.REMOVED_FROM_STAGE,notificationRemoved);
         notificationList.unshift(_loc2_);
         TweenLite.to(_loc2_,0.5,{
            "y":NOTIFICATION_Y,
            "onUpdate":correctNotificationPosition
         });
      }
      
      internal function correctNotificationPosition() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc1_:* = 1;
         while(_loc1_ < notificationList.length)
         {
            _loc2_ = notificationList[_loc1_];
            _loc3_ = notificationList[_loc1_ - 1];
            _loc2_.y = _loc3_.y - _loc3_.height;
            _loc1_++;
         }
      }
      
      internal function notificationRemoved(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = notificationList.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            notificationList.splice(_loc3_,1);
         }
      }
      
      public function blinkCashText() : void
      {
         blinkTextDelay = 30;
         addEventListener(Event.ENTER_FRAME,blinkText);
      }
      
      internal function blinkText(param1:Event) : void
      {
         if(blinkTextDelay > 0)
         {
            if(blinkTextDelay % 3 == 0)
            {
               if(currentCashShown.textColor == 2061316)
               {
                  currentCashShown.textColor = 16711680;
               }
               else if(currentCashShown.textColor == 16711680)
               {
                  currentCashShown.textColor = 255;
               }
               else
               {
                  currentCashShown.textColor = 2061316;
               }
            }
            var _loc3_:Number = blinkTextDelay - 1;
            blinkTextDelay = _loc3_;
         }
         else
         {
            if(_cash >= 0)
            {
               currentCashShown.textColor = 2061316;
            }
            else
            {
               currentCashShown.textColor = 16711680;
            }
            removeEventListener(Event.ENTER_FRAME,blinkText);
         }
         cashLabel.textColor = currentCashShown.textColor;
      }
      
      public function setCurrentMission(param1:Object) : void
      {
         currentMission.text = param1.note;
         currentMission.x = missionMask.x - currentMission.textWidth / 2;
         rewardData.text = param1.reward as Number ? "$" + Utility.numberToMoney(param1.reward) : param1.reward;
         rewardData.y = missionMask.y - rewardData.textHeight / 2;
         TweenLite.from(currentMission,0.8,{
            "x":missionMask.x - missionMask.width / 2 - currentMission.width,
            "onComplete":missionSetComplete
         });
         TweenLite.from(rewardData,0.8,{
            "y":rewardMask.y - rewardMask.height / 2 - rewardData.height,
            "ease":Linear.easeNone
         });
      }
      
      public function setTextMission(param1:String, param2:String = "-") : void
      {
         currentMission.text = param1;
         currentMission.x = missionMask.x - currentMission.textWidth / 2;
         rewardData.text = param2;
         rewardData.y = missionMask.y - rewardData.textHeight / 2;
         TweenLite.from(currentMission,0.8,{"x":missionMask.x - missionMask.width / 2 - currentMission.width});
         TweenLite.from(rewardData,0.8,{
            "y":rewardMask.y - rewardMask.height / 2 - rewardData.height,
            "ease":Linear.easeNone
         });
      }
      
      public function setCountOf(param1:Object, param2:int = 0) : void
      {
         currentMission.text = param1.note + " (" + param2 + ")";
         currentMission.x = missionMask.x - currentMission.textWidth / 2;
      }
      
      public function setExtraTextOf(param1:Object, param2:String = "") : void
      {
         currentMission.text = param1.note + "" + param2 + "";
         currentMission.x = missionMask.x - currentMission.textWidth / 2;
      }
      
      public function clearCurrentMission() : void
      {
         var _loc1_:* = new UImissionsuccess();
         _loc1_.mouseChildren = false;
         _loc1_.mouseEnabled = false;
         _loc1_.x = missionMask.x - currentMission.textWidth / 2 - 10;
         _loc1_.y = missionMask.y;
         addChild(_loc1_);
         _loc1_.addEventListener(ShopGameEvent.MISSION_CLEAR,missionLeave);
      }
      
      public function get toggleButtonList() : Array
      {
         return _toggleButtonList;
      }
      
      internal function missionLeave(param1:ShopGameEvent) : void
      {
         TweenLite.to(currentMission,0.8,{
            "x":missionMask.x + missionMask.width / 2 + currentMission.width,
            "ease":Quad.easeIn,
            "onComplete":changeMission
         });
         TweenLite.to(rewardData,0.8,{
            "y":rewardMask.x - rewardMask.width / 2 - currentMission.width,
            "ease":Linear.easeNone
         });
      }
      
      internal function changeMission() : void
      {
         dispatchEvent(new ShopGameEvent(ShopGameEvent.MISSION_CHANGE));
      }
      
      internal function missionSetComplete() : void
      {
         dispatchEvent(new ShopGameEvent(ShopGameEvent.NEW_MISSION_SET));
      }
   }
}

