package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import Instance.ui.*;
   import fl.motion.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import greensock.TweenLite;
   import greensock.easing.*;
   
   public class MainGameplay extends MovieClip
   {
      
      public var GameInterface:UI_GameInterface;
      
      public var screenArea:MovieClip;
      
      public var tutorialPart:MovieClip;
      
      public var noticeArea:MovieClip;
      
      internal const DAY_SKY_COLOR:* = 9884669;
      
      internal const NIGHT_SKY_COLOR:* = 1975592;
      
      internal const NOTIFICATION_X:* = 630;
      
      internal const NOTIFICATION_Y:* = 410;
      
      internal var _country:String;
      
      internal var gameplay:MovieClip;
      
      internal var gameHour:int;
      
      internal var gameMinute:int;
      
      internal var gameCounter:int;
      
      internal var interfaceOnOver:Boolean;
      
      internal var lastCoordinate:Point;
      
      internal var bgContainer:MovieClip;
      
      internal var _backContainer:MovieClip;
      
      internal var _landmark:MovieClip;
      
      internal var _skyColor:uint;
      
      internal var noticeContainer:MovieClip;
      
      internal var buildContainer:MovieClip;
      
      internal var mouseContainer:MovieClip;
      
      internal var mouseCursor:MovieClip;
      
      internal var buttonContainer:MovieClip;
      
      internal var tutorialContainer:MovieClip;
      
      internal var menuContainer:MovieClip;
      
      internal var helpContainer:MovieClip;
      
      internal var holdShift:Boolean;
      
      internal var skipConfirm:Boolean;
      
      internal var infoPos:Point;
      
      internal var infoClip:MovieClip;
      
      internal var confirmWhenHire:Boolean;
      
      internal var btnCancel:*;
      
      internal var btnReverse:*;
      
      internal var saveNote:*;
      
      internal var workTimeSetting:*;
      
      internal var saveNotePosition:Point;
      
      internal var menuInGame:MovieClip;
      
      internal var menuPos:Point;
      
      internal var confirmationOnExit:MovieClip;
      
      internal var notice:MovieClip;
      
      internal var help:MovieClip;
      
      internal var _boothAvailable:Array = new Array();
      
      internal var notificationList:* = new Array();
      
      internal var tutorialDelay:int;
      
      internal var tutorArrow:Array = new Array();
      
      internal var tutorText:MovieClip;
      
      internal var tutorTextDelay:int;
      
      internal var tutorialTemp:int;
      
      internal var tutorialTempArray:Array;
      
      internal var tutorTarget:Object;
      
      internal var tutorType:String;
      
      internal var tutorNextTarget:Array = new Array();
      
      internal var tutorNextType:Array = new Array();
      
      internal var tutorReq:Object;
      
      internal var tutorFulfilledType:String;
      
      internal var _runningMission:Object;
      
      internal var _missionIsSuccess:Boolean;
      
      internal var _environtment:Number;
      
      internal var theRoot:*;
      
      internal var descriptionText:* = "";
      
      internal var visitorText:* = "";
      
      internal var incomeText:* = "";
      
      internal var expenditureText:* = "";
      
      internal var profitText:* = "";
      
      internal var totalProfit:* = 0;
      
      public function MainGameplay()
      {
         super();
         var _loc1_:* = root;
         theRoot = _loc1_.mainProgram;
         TweenLite.from(this,0.8,{"tint":16777215});
         gameHour = DefaultSetting.HOUR_OPEN;
         gameMinute = 0;
         gameCounter = 0;
         var _loc2_:* = new Gameplay();
         _loc2_.main = this;
         stage.addEventListener(ShopGameEvent.UPDATE,UpdateGame);
         stage.addEventListener(ShopGameEvent.SPEED_CHANGE,UpdateSpeed);
         gameplay = _loc2_;
         gameplay.x = screenArea.width / 2;
         gameplay.y = gameplay.bottomPosition;
         gameplay.gameHour = gameHour;
         gameplay.gameMinute = gameMinute;
         if(theRoot.cityUnlocked.length <= 1)
         {
            gameplay.cash = 55000;
         }
         gameplay.addEventListener(ShopGameEvent.POSITION_CHANGE,FixPosition);
         gameplay.addEventListener(ShopGameEvent.CASH_UPDATE,updateCash);
         gameplay.addEventListener(ShopGameEvent.HALL_ON_UPDATE,checkHallCondition);
         _backContainer = new MovieClip();
         addChildAt(_backContainer,0);
         _landmark = new GameLandmark();
         _landmark.stop();
         addChildAt(_landmark,0);
         bgContainer = new MovieClip();
         addChildAt(bgContainer,0);
         addEventListener(ShopGameEvent.DETAIL_SHOWN,detailShown);
         GameInterface.btnWorldMap.addEventListener(MouseEvent.CLICK,btnWorldMapOnClick);
         GameInterface.btnDrag.addEventListener(ToggleButtonEvent.ACTIVATE,btnDragOnActive);
         GameInterface.btnMenu.addEventListener(MouseEvent.CLICK,btnMenuOnClick);
         GameInterface.btnAchievement.addEventListener(MouseEvent.CLICK,btnAchievementOnClick);
         GameInterface.btnQuestionMark.addEventListener(MouseEvent.CLICK,btnQuestionMarkOnClick);
         GameInterface.addEventListener(SectorPanelEvent.SECTOR_ITEM_DEACTIVE,cancelSectorItemCommand);
         GameInterface.addEventListener(SectorPanelEvent.SECTOR_ITEM_ACTIVE,getSectorItemCommand);
         GameInterface.addEventListener(MouseEvent.MOUSE_OVER,showMessageNotice);
         GameInterface.cash = gameplay.cash;
         addEventListener(BoothEvent.BOOTH_CLICK,BoothMenuAppear);
         addEventListener(BoothEvent.BEGIN_UPGRADE,BoothOnUpgrade);
         addEventListener(VisitorEvent.VISITOR_CLICK,VisitorMenuAppear);
         addEventListener(VisitorEvent.BEGIN_PROMOTE,VisitorOnPromote);
         buildContainer = new MovieClip();
         buildContainer.mouseEnabled = false;
         buildContainer.mouseChildren = false;
         holdShift = false;
         addChild(buildContainer);
         buttonContainer = new MovieClip();
         addChild(buttonContainer);
         menuContainer = new MovieClip();
         addChild(menuContainer);
         noticeContainer = new MovieClip();
         addChild(noticeContainer);
         addChild(noticeArea);
         noticeContainer.mask = noticeArea;
         tutorialContainer = new MovieClip();
         addChild(tutorialContainer);
         helpContainer = new MovieClip();
         helpContainer.mouseEnabled = false;
         addChild(helpContainer);
         mouseContainer = new MovieClip();
         mouseContainer.mouseEnabled = false;
         mouseContainer.mouseChildren = false;
         holdShift = false;
         addChild(mouseContainer);
         menuInGame = new UI_MenuInGame();
         confirmationOnExit = new UI_ConfirmationOnExit();
         btnCancel = GameInterface.btnCancelBuild;
         btnReverse = GameInterface.btnReverseBuild;
         workTimeSetting = GameInterface.workTimeSetting;
         saveNote = GameInterface.saveNote;
         saveNotePosition = new Point(saveNote.x,saveNote.y);
         help = new dll_helppage();
         help.mouseEnabled = false;
         GameInterface.removeChild(btnCancel);
         GameInterface.removeChild(btnReverse);
         GameInterface.removeChild(workTimeSetting);
         GameInterface.removeChild(saveNote);
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
         addEventListener(BoothEvent.ALARM_TRIGGERED,AlarmOnTriggered);
         addEventListener(BoothEvent.CREATED,BoothCreated);
         addEventListener(BoothEvent.DESTROYED,BoothDestroyed);
         addEventListener(ShopGameEvent.ALARM_STOPPED,AlarmOnStopped);
         addEventListener(ShopGameEvent.HIRE_STAFF,checkCurrentStaff);
         addEventListener(ShopGameEvent.FIRE_STAFF,checkCurrentStaff);
         addEventListener(ShopGameEvent.VISITOR_ARRIVE,checkCurrentVisitor);
         addEventListener(ShopGameEvent.VISITOR_LEAVE,checkCurrentVisitor);
         addEventListener(ShopGameEvent.BOOTH_CREATED,checkCurrentBooth);
         addEventListener(ShopGameEvent.BOOTH_DESTROYED,checkCurrentBooth);
         addEventListener(ShopGameEvent.CANCEL_BUILD,cancelBuildProgress);
         addEventListener(MouseEvent.CLICK,btnOnClick);
         menuInGame.addEventListener(Event.ADDED_TO_STAGE,menuInGameAppear);
         menuInGame.addEventListener(Event.REMOVED_FROM_STAGE,menuInGameDisappear);
         confirmationOnExit.addEventListener(Event.ADDED_TO_STAGE,confirmationAppear);
         confirmationOnExit.addEventListener(Event.REMOVED_FROM_STAGE,confirmationDisappear);
         infoPos = new Point(screenArea.width / 2,screenArea.height / 2 - 112);
         infoClip = null;
         screenArea.visible = false;
         confirmWhenHire = true;
         skipConfirm = false;
         drawSky();
         tutorialDelay = 3;
         tutorTextDelay = 0;
         _runningMission = null;
         _missionIsSuccess = false;
         setBoothAvailable();
         environtment = 1;
         tutorialPart.parent.removeChild(tutorialPart);
         addEventListener(Event.REMOVED_FROM_STAGE,removedFromStage);
      }
      
      internal function btnOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.target;
         if(_loc2_ as SimpleButton)
         {
            if(_loc2_.enabled)
            {
               theRoot.playSound(SFXButtonClicked);
            }
            else
            {
               theRoot.playSound(SFXUnableClick);
            }
         }
         else if(_loc2_ as ToggleButton)
         {
            if(_loc2_.buttonMode)
            {
               theRoot.playSound(SFXButtonClicked);
            }
            else
            {
               theRoot.playSound(SFXUnableClick);
            }
         }
      }
      
      internal function removedFromStage(param1:Event) : void
      {
         GameInterface.btnWorldMap.removeEventListener(MouseEvent.CLICK,btnWorldMapOnClick);
         GameInterface.btnDrag.removeEventListener(ToggleButtonEvent.ACTIVATE,btnDragOnActive);
         GameInterface.btnMenu.removeEventListener(MouseEvent.CLICK,btnMenuOnClick);
         GameInterface.btnAchievement.removeEventListener(MouseEvent.CLICK,btnAchievementOnClick);
         GameInterface.btnQuestionMark.removeEventListener(MouseEvent.CLICK,btnQuestionMarkOnClick);
         GameInterface.removeEventListener(SectorPanelEvent.SECTOR_ITEM_DEACTIVE,cancelSectorItemCommand);
         GameInterface.removeEventListener(SectorPanelEvent.SECTOR_ITEM_ACTIVE,getSectorItemCommand);
         GameInterface.removeEventListener(MouseEvent.MOUSE_OVER,showMessageNotice);
         stage.removeEventListener(ShopGameEvent.UPDATE,UpdateGame);
         stage.removeEventListener(ShopGameEvent.SPEED_CHANGE,UpdateSpeed);
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         removeEventListener(BoothEvent.ALARM_TRIGGERED,AlarmOnTriggered);
         removeEventListener(ShopGameEvent.ALARM_STOPPED,AlarmOnStopped);
         removeEventListener(ShopGameEvent.HIRE_STAFF,checkCurrentStaff);
         removeEventListener(ShopGameEvent.FIRE_STAFF,checkCurrentStaff);
         removeEventListener(ShopGameEvent.VISITOR_ARRIVE,checkCurrentVisitor);
         removeEventListener(ShopGameEvent.VISITOR_LEAVE,checkCurrentVisitor);
         removeEventListener(ShopGameEvent.BOOTH_CREATED,checkCurrentBooth);
         removeEventListener(ShopGameEvent.BOOTH_DESTROYED,checkCurrentBooth);
         removeEventListener(ShopGameEvent.CANCEL_BUILD,cancelBuildProgress);
         removeEventListener(BoothEvent.BEFORE_FLASHING_UPGRADE,addUpgradeCounter);
         removeEventListener(ShopGameEvent.NEW_MISSION_SET,checkCurrentMission);
         removeEventListener(ShopGameEvent.MISSION_CHANGE,changeCurrentMission);
         menuInGame.removeEventListener(Event.ADDED_TO_STAGE,menuInGameAppear);
         menuInGame.removeEventListener(Event.REMOVED_FROM_STAGE,menuInGameDisappear);
         confirmationOnExit.removeEventListener(Event.ADDED_TO_STAGE,confirmationAppear);
         confirmationOnExit.removeEventListener(Event.REMOVED_FROM_STAGE,confirmationDisappear);
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,showDragCursor);
         stage.removeEventListener(MouseEvent.MOUSE_DOWN,MouseDownEvent);
         stage.removeEventListener(KeyboardEvent.KEY_UP,KeyboardOnKeyUp);
         removeEventListener(Event.REMOVED_FROM_STAGE,removedFromStage);
         if(mouseCursor != null && mouseCursor.parent != null)
         {
            mouseCursor.parent.removeChild(mouseCursor);
            mouseCursor = null;
         }
         var _loc2_:* = getChildByName("Ending");
         if(_loc2_ != null)
         {
            TweenLite.killTweensOf(_loc2_);
         }
         theRoot.removeEventListener(TutorialEvent.TUTORIAL_END,finishTutorial);
         theRoot.upgradeTime = 0;
         Mouse.show();
      }
      
      internal function addUpgradeCounter(param1:BoothEvent) : void
      {
         ++theRoot.upgradeTime;
      }
      
      internal function showMessageNotice(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = param1.target;
         if(_loc2_.parent == GameInterface.currentSector)
         {
            if(_loc2_ as ToggleButton)
            {
               _loc3_ = RelationList.BTN_CLASS_LIST.indexOf(Utility.getClass(_loc2_));
               if(_loc3_ >= 0)
               {
                  _loc4_ = new TutorBar();
                  _loc4_.alignment = TextFormatAlign.LEFT;
                  _loc4_.readAsHtml = true;
                  _loc4_.text = "<font color=\'#fded39\'>Build " + (RelationList.BOOTH_CLASS_LIST[_loc3_] == Hall ? "Hall" : BoothList.compareShowNameByType(RelationList.BOOTH_CLASS_LIST[_loc3_])) + "</font>" + " (<font color = \'#df9507\'>$ " + Utility.numberToMoney(BoothList.comparePriceByType(RelationList.BOOTH_CLASS_LIST[_loc3_])) + "</font>)" + "\n" + RelationList.getNoteByType(RelationList.BOOTH_CLASS_LIST[_loc3_]) + (RelationList.BOOTH_CLASS_LIST[_loc3_] == Hall ? (gameplay.hall == null ? "\nLimit one" : "\nAlready build") : "") + (RelationList.BOOTH_CLASS_LIST[_loc3_] == FacilitySubway ? (gameplay.subwayList.length < 2 ? "" : "\nBuild reach limit") : "");
                  _loc4_.mouseRelative = TutorialText.SIDE;
                  notice = _loc4_;
                  mouseContainer.addChild(_loc4_);
                  _loc2_.addEventListener(MouseEvent.MOUSE_OUT,outFromIcon);
               }
               else
               {
                  _loc5_ = RelationList.HIRE_BUTTON_LIST.indexOf(Utility.getClass(_loc2_));
                  if(_loc5_ >= 0)
                  {
                     _loc4_ = new TutorBar();
                     _loc4_.alignment = TextFormatAlign.JUSTIFY;
                     _loc4_.readAsHtml = true;
                     _loc4_.text = "<font color=\'#1ac0e4\'>Hire " + RelationList.HIRE_SHOW_NAME[_loc5_] + "</font>" + " (<font color = \'#df9507\'>$ " + Utility.numberToMoney(VisitorList.STAFF_PRICE[_loc5_]) + "</font>)" + "\n" + RelationList.getNoteByType(RelationList.HIRE_BUTTON_LIST[_loc5_]) + "\n<font color = \'#df9507\'>Wage: $ " + Utility.numberToMoney(VisitorList.compareWageByType(VisitorList.STAFF_AVAILABLE[_loc5_])) + " per day.</font>";
                     _loc4_.mouseRelative = TutorialText.SIDE;
                     notice = _loc4_;
                     mouseContainer.addChild(_loc4_);
                     _loc2_.addEventListener(MouseEvent.MOUSE_OUT,outFromIcon);
                  }
               }
            }
            else if(_loc2_.name.substr(0,"lockedSymbol".length) == "lockedSymbol")
            {
               if(_loc2_.related != null)
               {
                  _loc4_ = new TutorBarSingle();
                  _loc4_.alignment = TextFormatAlign.JUSTIFY;
                  _loc4_.readAsHtml = true;
                  _loc4_.text = "" + RelationList.getLockedNoteByType(Utility.getClass(_loc2_.related)) + "";
                  _loc4_.mouseRelative = TutorialText.SIDE;
                  notice = _loc4_;
                  mouseContainer.addChild(_loc4_);
                  _loc2_.addEventListener(MouseEvent.MOUSE_OUT,outFromIcon);
               }
            }
         }
         else if(Boolean(_loc2_ as ToggleButton) && GameInterface.toggleButtonList.indexOf(_loc2_) >= 0)
         {
            _loc3_ = RelationList.TOGGLE_BUTTON_LIST.indexOf(Utility.getClass(_loc2_));
            _loc4_ = new TutorBarSingle();
            _loc4_.alignment = TextFormatAlign.LEFT;
            _loc4_.readAsHtml = false;
            _loc4_.text = RelationList.TOGGLE_BUTTON_NOTE[_loc3_];
            _loc4_.mouseRelative = TutorialText.SIDE;
            notice = _loc4_;
            mouseContainer.addChild(_loc4_);
            _loc2_.addEventListener(MouseEvent.MOUSE_OUT,outFromIcon);
         }
      }
      
      internal function outFromIcon(param1:MouseEvent) : *
      {
         if(notice != null)
         {
            if(notice.parent != null)
            {
               notice.parent.removeChild(notice);
               notice = null;
               param1.target.removeEventListener(MouseEvent.MOUSE_OUT,outFromIcon);
            }
         }
      }
      
      internal function updateCash(param1:ShopGameEvent) : void
      {
         GameInterface.setCashTo(gameplay.cash);
      }
      
      internal function checkHallCondition(param1:ShopGameEvent) : void
      {
         if(gameplay.hall != null)
         {
            GameInterface.entertainmentSector.btnHall.disableButton();
            GameInterface.entertainmentSector.btnHall.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
         else
         {
            GameInterface.entertainmentSector.btnHall.enableButton();
            GameInterface.entertainmentSector.btnHall.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
      }
      
      internal function btnMenuOnClick(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = _loc2_.parent.localToGlobal(new Point(_loc2_.x + _loc2_.width / 2,_loc2_.y));
            if(menuContainer.getChildByName(menuInGame.name))
            {
               TweenLite.to(menuInGame,0.5,{
                  "x":_loc3_.x,
                  "y":_loc3_.y,
                  "alpha":0,
                  "scaleX":0,
                  "scaleY":0,
                  "onComplete":menuContainer.removeChild,
                  "onCompleteParams":[menuInGame]
               });
            }
            else
            {
               menuInGame.x = menuPos.x;
               menuInGame.y = menuPos.y;
               menuInGame.scaleX = 1;
               menuInGame.scaleY = 1;
               menuInGame.alpha = 1;
               menuContainer.addChild(menuInGame);
               TweenLite.from(menuInGame,0.5,{
                  "x":_loc3_.x,
                  "y":_loc3_.y,
                  "scaleX":0,
                  "scaleY":0,
                  "alpha":0
               });
            }
         }
      }
      
      internal function btnAchievementOnClick(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = new UI_AchievementPage();
            _loc3_.x = theRoot.globalMask.width / 2;
            _loc3_.y = theRoot.globalMask.height / 2;
            _loc3_.addEventListener(MouseEvent.CLICK,closeAchievement);
            addChild(_loc3_);
         }
      }
      
      internal function btnQuestionMarkOnClick(param1:MouseEvent) : void
      {
         if(helpContainer.getChildByName(help.name))
         {
            helpContainer.removeChild(help);
         }
         else
         {
            helpContainer.addChild(help);
         }
      }
      
      internal function closeAchievement(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = param1.currentTarget;
         if(_loc2_ == _loc3_.btnClose)
         {
            if(_loc2_.enabled)
            {
               _loc3_.removeEventListener(MouseEvent.CLICK,closeAchievement);
               TweenLite.to(_loc3_,0.5,{
                  "alpha":0,
                  "scaleX":0,
                  "scaleY":0,
                  "onComplete":_loc3_.parent.removeChild,
                  "onCompleteParams":[_loc3_]
               });
            }
         }
      }
      
      internal function menuInGameAppear(param1:Event) : void
      {
         GameInterface.disableAllButton();
         menuInGame.btnResume.addEventListener(MouseEvent.CLICK,resumeGame);
         menuInGame.btnClose.addEventListener(MouseEvent.CLICK,resumeGame);
         menuInGame.btnOption.addEventListener(MouseEvent.CLICK,enterOption);
         menuInGame.btnSave.addEventListener(MouseEvent.CLICK,enterSaveGame);
         menuInGame.btnExit.addEventListener(MouseEvent.CLICK,btnExitOnClick);
         GameInterface.btnPauseResume.isActive = true;
      }
      
      internal function resumeGame(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = GameInterface.btnMenu;
            _loc4_ = _loc3_.parent.localToGlobal(new Point(_loc3_.x + _loc3_.width / 2,_loc3_.y));
            TweenLite.to(menuInGame,0.5,{
               "x":_loc4_.x,
               "y":_loc4_.y,
               "alpha":0,
               "scaleX":0,
               "scaleY":0,
               "onComplete":menuContainer.removeChild,
               "onCompleteParams":[menuInGame]
            });
         }
      }
      
      internal function enterOption(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = new UI_OptionInGame();
            _loc3_.x = screenArea.width / 2;
            _loc3_.y = screenArea.height / 2;
            _loc3_.addEventListener(Event.REMOVED_FROM_STAGE,optionRemoved);
            menuContainer.addChild(_loc3_);
            TweenLite.from(_loc3_,0.5,{
               "scaleX":0,
               "scaleY":0,
               "alpha":0
            });
            GameInterface.btnMenu.enabled = false;
         }
      }
      
      internal function enterSaveGame(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = new UISaveGame();
            _loc3_.x = screenArea.width / 2;
            _loc3_.y = screenArea.height / 2;
            _loc3_.addEventListener(Event.REMOVED_FROM_STAGE,saveRemoved);
            menuContainer.addChild(_loc3_);
            TweenLite.from(_loc3_,0.5,{
               "scaleX":0,
               "scaleY":0,
               "alpha":0
            });
            GameInterface.btnMenu.enabled = false;
         }
      }
      
      internal function optionRemoved(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.removeEventListener(Event.REMOVED_FROM_STAGE,optionRemoved);
         GameInterface.btnMenu.enabled = true;
         GameInterface.soundControl.setMusicVolume(theRoot.bgmVolume);
         GameInterface.soundControl.setSFXVolume(theRoot.sfxVolume);
      }
      
      internal function saveRemoved(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.removeEventListener(Event.REMOVED_FROM_STAGE,optionRemoved);
         GameInterface.btnMenu.enabled = true;
      }
      
      internal function btnExitOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            confirmationOnExit.alpha = 1;
            confirmationOnExit.scaleX = 1;
            confirmationOnExit.scaleY = 1;
            menuContainer.addChild(confirmationOnExit);
            TweenLite.from(confirmationOnExit,0.5,{
               "scaleX":0,
               "scaleY":0,
               "ease":Elastic.easeInOut
            });
         }
      }
      
      internal function confirmationAppear(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(param1.currentTarget == confirmationOnExit)
         {
            _loc2_ = 0;
            while(_loc2_ < GameInterface.numChildren)
            {
               _loc3_ = GameInterface.getChildAt(_loc2_);
               if(_loc3_ as SimpleButton)
               {
                  _loc3_.enabled = false;
               }
               _loc2_++;
            }
            if(menuContainer.getChildByName(menuInGame.name))
            {
               _loc2_ = 0;
               while(_loc2_ < menuInGame.numChildren)
               {
                  _loc3_ = menuInGame.getChildAt(_loc2_);
                  if(_loc3_ as SimpleButton)
                  {
                     _loc3_.enabled = false;
                  }
                  _loc2_++;
               }
            }
            confirmationOnExit.addEventListener(MouseEvent.CLICK,decideExit);
         }
      }
      
      internal function decideExit(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.target;
         if(_loc2_ as SimpleButton)
         {
            if(_loc2_.enabled)
            {
               if(_loc2_ == confirmationOnExit.btnYes)
               {
                  _environtment = theRoot.bgmEnvirontment;
                  TweenLite.killTweensOf(theRoot);
                  TweenLite.to(this,0.8,{
                     "tint":16777215,
                     "environtment":0,
                     "onComplete":ReturnToMainMenu
                  });
                  confirmationOnExit.btnYes.enabled = false;
                  confirmationOnExit.btnNo.enabled = false;
               }
               else if(_loc2_ == confirmationOnExit.btnNo)
               {
                  TweenLite.to(confirmationOnExit,0.5,{
                     "alpha":0,
                     "scaleX":0,
                     "scaleY":0,
                     "onComplete":menuContainer.removeChild,
                     "onCompleteParams":[confirmationOnExit]
                  });
               }
            }
         }
      }
      
      internal function confirmationDisappear(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = 0;
         while(_loc2_ < GameInterface.numChildren)
         {
            _loc3_ = GameInterface.getChildAt(_loc2_);
            if(_loc3_ as SimpleButton)
            {
               _loc3_.enabled = true;
            }
            _loc2_++;
         }
         if(menuContainer.getChildByName(menuInGame.name))
         {
            _loc2_ = 0;
            while(_loc2_ < menuInGame.numChildren)
            {
               _loc3_ = menuInGame.getChildAt(_loc2_);
               if(_loc3_ as SimpleButton)
               {
                  _loc3_.enabled = true;
               }
               _loc2_++;
            }
         }
      }
      
      internal function VisitorOnPromote(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.target;
         theRoot.playSound(SFXPromote);
      }
      
      internal function BoothOnUpgrade(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.target;
         theRoot.playSound(SFXPromote);
      }
      
      internal function menuInGameDisappear(param1:Event) : void
      {
         GameInterface.enableAllButton();
         GameInterface.btnPauseResume.isActive = false;
         menuInGame.btnResume.removeEventListener(MouseEvent.CLICK,resumeGame);
         menuInGame.btnClose.removeEventListener(MouseEvent.CLICK,resumeGame);
         menuInGame.btnOption.removeEventListener(MouseEvent.CLICK,enterOption);
         menuInGame.btnSave.removeEventListener(MouseEvent.CLICK,enterSaveGame);
         menuInGame.btnExit.removeEventListener(MouseEvent.CLICK,btnExitOnClick);
      }
      
      internal function Initialize(param1:Event) : void
      {
         if(theRoot.lastGameplay != null)
         {
            gameplay.removeEventListener(ShopGameEvent.POSITION_CHANGE,FixPosition);
            gameplay.removeEventListener(ShopGameEvent.CASH_UPDATE,updateCash);
            gameplay.removeEventListener(ShopGameEvent.HALL_ON_UPDATE,checkHallCondition);
            gameplay = theRoot.lastGameplay;
            gameplay.main = this;
            gameHour = gameplay.gameHour;
            gameMinute = gameplay.gameMinute;
            gameplay.addEventListener(ShopGameEvent.POSITION_CHANGE,FixPosition);
            gameplay.addEventListener(ShopGameEvent.CASH_UPDATE,updateCash);
            gameplay.addEventListener(ShopGameEvent.HALL_ON_UPDATE,checkHallCondition);
            gameplay.x = screenArea.width / 2;
            gameplay.y = gameplay.bottomPosition;
         }
         theRoot.currentGameplay = gameplay;
         addEventListener(Event.ENTER_FRAME,firstInit);
         theRoot.addEventListener(TutorialEvent.TUTORIAL_END,finishTutorial);
         addEventListener(ShopGameEvent.NEW_MISSION_SET,checkCurrentMission);
         addEventListener(ShopGameEvent.MISSION_CHANGE,changeCurrentMission);
         addEventListener(BoothEvent.BEFORE_FLASHING_UPGRADE,addUpgradeCounter);
         initInterface();
         drawSky();
         menuPos = new Point(screenArea.width / 2,100);
         confirmationOnExit.x = screenArea.width / 2;
         confirmationOnExit.y = screenArea.height / 2;
         stage.addEventListener(MouseEvent.MOUSE_DOWN,MouseDownEvent);
         stage.addEventListener(KeyboardEvent.KEY_UP,KeyboardOnKeyUp);
         initTutorial();
         theRoot.bgm = null;
         GameInterface.soundControl.setMusicVolume(theRoot.bgmVolume);
         GameInterface.soundControl.setSFXVolume(theRoot.sfxVolume);
      }
      
      internal function initTutorial() : void
      {
         theRoot.tutorialActive = "";
         GameInterface.addEventListener(ToggleButtonEvent.ACTIVATE,checkHasTutorial);
         GameInterface.miniMap.addEventListener(Event.ADDED_TO_STAGE,checkHasTutorial);
         addEventListener(VisitorEvent.END_PROMOTE,checkHasTutorial);
         addEventListener(BoothEvent.END_UPGRADE,checkHasTutorial);
      }
      
      internal function checkHasTutorial(param1:Event) : void
      {
         var _loc2_:* = param1.target;
         if(Boolean(_loc2_ as ToggleButton) && param1.type == ToggleButtonEvent.ACTIVATE)
         {
            if(_loc2_ == GameInterface.btnShop)
            {
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BUILD_BOOTH) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_BUILD_BOOTH);
               }
            }
            else if(_loc2_ == GameInterface.btnFood)
            {
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BUILD_FOOD_CENTER) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_BUILD_FOOD_CENTER);
               }
            }
            else if(_loc2_ == GameInterface.btnEntertainment)
            {
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BUILD_ENTERTAINMENT) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_BUILD_ENTERTAINMENT);
               }
            }
            else if(_loc2_ == GameInterface.btnStaff)
            {
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_HIRE_STAFF) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_HIRE_STAFF);
               }
            }
            else if(_loc2_ == GameInterface.btnFacility)
            {
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_FACILITY) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_FACILITY);
               }
               else if(runningMission != null)
               {
                  if(runningMission.note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase())
                  {
                     if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BUILD_PARKING_LOT) < 0)
                     {
                        setNewTutor(Tutorial.TUTOR_BUILD_PARKING_LOT);
                     }
                  }
               }
            }
            else if(_loc2_ == GameInterface.btnExtra)
            {
               if(runningMission != null)
               {
                  if(runningMission.note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase())
                  {
                     if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_PURCHASE_BASEMENT) < 0)
                     {
                        setNewTutor(Tutorial.TUTOR_PURCHASE_BASEMENT);
                     }
                  }
               }
            }
            else if(_loc2_ == GameInterface.btnMiniMap)
            {
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_MINI_MAP) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_MINI_MAP);
               }
            }
         }
         else if(param1.type == Event.ADDED_TO_STAGE)
         {
            if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_MINI_MAP) < 0)
            {
               if(param1.currentTarget == GameInterface.miniMap)
               {
                  setNewTutor(Tutorial.TUTOR_MINI_MAP);
               }
            }
         }
         else if(param1.type == VisitorEvent.END_PROMOTE)
         {
            if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_PROMOTE_STAFF_WARNING) < 0)
            {
               setNewTutor(Tutorial.TUTOR_PROMOTE_STAFF_WARNING);
            }
         }
         else if(param1.type == BoothEvent.END_UPGRADE)
         {
            if(!theRoot.tipsIsExist("upgradeBooth"))
            {
               theRoot.addNewTips("upgradeBooth");
            }
         }
         param1.currentTarget.removeEventListener(ToggleButtonEvent.DEACTIVATE,skipTutorialForLatter);
         param1.currentTarget.removeEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,skipTutorialForLatter);
      }
      
      internal function skipTutorialForLatter(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(Boolean(_loc2_ as ToggleButton) && (param1.type == ToggleButtonEvent.DEACTIVATE || param1.type == ToggleButtonEvent.FORCE_DEACTIVATE))
         {
            if(theRoot.tutorialActive != "")
            {
               _loc3_ = -1;
               if(tutorReq != null && Boolean(tutorReq.appearAgain))
               {
                  if(_loc2_ == GameInterface.btnShop)
                  {
                     _loc3_ = theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BUILD_BOOTH);
                  }
                  else if(_loc2_ == GameInterface.btnFood)
                  {
                     _loc3_ = theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BUILD_FOOD_CENTER);
                  }
                  else if(_loc2_ == GameInterface.btnEntertainment)
                  {
                     _loc3_ = theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BUILD_ENTERTAINMENT);
                  }
                  else if(_loc2_ == GameInterface.btnStaff)
                  {
                     _loc3_ = theRoot.tutorialPass.indexOf(Tutorial.TUTOR_HIRE_STAFF);
                  }
                  else if(_loc2_ == GameInterface.btnFacility)
                  {
                     _loc3_ = theRoot.tutorialPass.indexOf(Tutorial.TUTOR_FACILITY);
                  }
                  if(_loc3_ in theRoot.tutorialPass)
                  {
                     theRoot.tutorialPass.splice(_loc3_,1);
                  }
                  theRoot.tutorialEnd();
               }
            }
         }
      }
      
      internal function firstInit(param1:Event) : *
      {
         var _loc2_:* = undefined;
         if(_country != null)
         {
            if(MissionList.isAllMissionComplete(_country,gameplay.missionActive))
            {
               if(theRoot.getNumberCompleteMission() < 5)
               {
                  GameInterface.currentMission.text = "Play on another country";
               }
               else
               {
                  GameInterface.currentMission.text = "Thank you for playing";
               }
               GameInterface.rewardData.text = "-";
            }
            else
            {
               GameInterface.currentMission.text = "";
               GameInterface.rewardData.text = "";
            }
            _loc2_ = getChildIndex(_backContainer) + 1;
            addChildAt(gameplay,_loc2_);
            if(_landmark != null)
            {
               _landmark.gotoAndStop(_country);
            }
            updateLandmarkTime();
            updateBackPosition();
            dispatchEvent(new ShopGameEvent(ShopGameEvent.PLAY_THE_GAME));
            removeEventListener(Event.ENTER_FRAME,firstInit);
         }
      }
      
      internal function updateBackPosition() : void
      {
         var _loc1_:* = gameplay.localToGlobal(new Point(0,0));
         var _loc2_:* = _loc1_.x - screenArea.width / 2;
         _backContainer.x = screenArea.width / 2 + _loc2_ * 0.75;
         _backContainer.y = _loc1_.y;
         _landmark.x = screenArea.width / 2 + _loc2_ * 0.5;
         _landmark.y = _loc1_.y;
      }
      
      internal function setBoothAvailable() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         _boothAvailable = BoothList.BOOTH_AVAILABLE.concat();
         var _loc1_:* = theRoot.cityUnlocked.length;
         var _loc2_:* = _loc1_;
         while(_loc2_ < BoothList.BOOTH_ON_LEVEL.length)
         {
            if(_loc2_ in BoothList.BOOTH_ON_LEVEL)
            {
               _loc3_ = 0;
               while(_loc3_ < BoothList.BOOTH_ON_LEVEL[_loc2_].length)
               {
                  _loc4_ = BoothList.BOOTH_ON_LEVEL[_loc2_][_loc3_];
                  _loc5_ = _boothAvailable.indexOf(_loc4_);
                  if(_loc5_ >= 0)
                  {
                     _boothAvailable.splice(_loc5_,1);
                  }
                  _loc3_++;
               }
            }
            _loc2_++;
         }
         addEventListener(SectorPanelEvent.SECTOR_PANEL_ON_SHOW,sectorPanelShown);
      }
      
      internal function sectorPanelShown(param1:SectorPanelEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc2_:* = param1.target;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.numChildren)
         {
            _loc4_ = _loc2_.getChildAt(_loc3_);
            if(_loc4_ as ToggleButton)
            {
               _loc5_ = RelationList.BTN_CLASS_LIST.indexOf(Utility.getClass(_loc4_));
               if(_loc5_ in RelationList.BOOTH_CLASS_LIST)
               {
                  if(BoothList.BOOTH_AVAILABLE.indexOf(RelationList.BOOTH_CLASS_LIST[_loc5_]) >= 0)
                  {
                     _loc6_ = _boothAvailable.indexOf(RelationList.BOOTH_CLASS_LIST[_loc5_]);
                     _loc4_.visible = _loc6_ in _boothAvailable;
                  }
               }
            }
            _loc3_++;
         }
         if(_loc2_ == GameInterface.facilitySector)
         {
            _loc2_.btnParkingLot.visible = gameplay.checkUpgradeByName("Basement Lv 1");
            _loc2_.btnSubway.visible = gameplay.checkUpgradeByName("Basement Lv 2");
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.numChildren)
         {
            _loc4_ = _loc2_.getChildAt(_loc3_);
            if(_loc4_.name.substr(0,"itemNumber".length) == "itemNumber")
            {
               if(_loc4_.related.visible)
               {
                  _loc7_ = RelationList.getRelationOf(Utility.getClass(_loc4_.related));
                  if(_loc7_ != null)
                  {
                     _loc4_.itemNumber.text = gameplay.countBoothOf(_loc7_);
                  }
                  else
                  {
                     _loc4_.itemNumber.text = "-";
                  }
               }
               else
               {
                  _loc4_.itemNumber.text = "-";
               }
            }
            else if(_loc4_.name.substr(0,"staffNumber".length) == "staffNumber")
            {
               _loc7_ = RelationList.getRelationOf(Utility.getClass(_loc4_.related));
               _loc4_.itemNumber.text = gameplay.countStaffOf(_loc7_);
            }
            _loc3_++;
         }
      }
      
      internal function KeyboardOnKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(!param1.shiftKey)
         {
            if(_loc2_ == 80)
            {
               if(gameplay.canScroll)
               {
                  if(GameInterface.btnPauseResume.buttonMode)
                  {
                     GameInterface.btnPauseResume.isActive = !GameInterface.btnPauseResume.isActive;
                  }
               }
            }
         }
      }
      
      internal function SoundManagement() : void
      {
         var _loc1_:* = undefined;
         if(theRoot.bgm == null)
         {
            if(gameplay.gameHour >= DefaultSetting.HOUR_OPEN && gameplay.gameHour < DefaultSetting.HOUR_CLOSE)
            {
               _loc1_ = BGMList.getMusicAt(_country,true);
               if(_loc1_ != null)
               {
                  theRoot.bgm = new _loc1_();
               }
            }
            else
            {
               theRoot.bgm = new BGMNight();
            }
            if(theRoot.bgm != null)
            {
               theRoot.bgmChannel = theRoot.bgm.play(0,0,theRoot.bgmTransform);
               theRoot.bgmChannel.addEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
            }
         }
         else if(gameplay.gameHour == DefaultSetting.HOUR_CLOSE && gameplay.gameMinute == 0)
         {
            TweenLite.to(theRoot,1,{
               "bgmEnvirontment":0,
               "onUpdate":theRoot.correctSoundChannel,
               "onComplete":changeSound,
               "onCompleteParams":[BGMNight]
            });
         }
         else if(gameplay.gameHour == DefaultSetting.HOUR_OPEN && gameplay.gameMinute == 0)
         {
            TweenLite.to(theRoot,1,{
               "bgmEnvirontment":0,
               "onUpdate":theRoot.correctSoundChannel,
               "onComplete":changeSound,
               "onCompleteParams":[null]
            });
         }
      }
      
      public function bgmCompleteCheck(param1:Event) : void
      {
         var _loc2_:* = undefined;
         if(BGMList.compareBGM(Utility.getClass(theRoot.bgm),_country))
         {
            _loc2_ = BGMList.getMusicAt(_country);
            if(_loc2_ != null)
            {
               theRoot.bgm = new _loc2_();
            }
         }
         else if(gameplay.hall != null)
         {
            if(BGMList.compareBGM(Utility.getClass(theRoot.bgm),gameplay.hall.currentEvent))
            {
               _loc2_ = BGMList.getMusicAt(gameplay.hall.currentEvent);
               if(_loc2_ != null)
               {
                  theRoot.bgm = new _loc2_();
               }
            }
         }
         theRoot.bgmChannel = theRoot.bgm.play(0,0,theRoot.bgmTransform);
         theRoot.bgmChannel.addEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
      }
      
      internal function updateLandmarkTime() : void
      {
         var _loc1_:* = undefined;
         if(_landmark != null)
         {
            _loc1_ = _landmark.landmarkBody;
            if(_loc1_ != null)
            {
               if(_loc1_.clock != null)
               {
                  _loc1_.clock.hour = gameplay.gameHour;
                  _loc1_.clock.minute = gameplay.gameMinute;
               }
            }
         }
      }
      
      internal function UpdateGame(param1:ShopGameEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         GameInterface.gameClock.hour = gameplay.gameHour;
         GameInterface.gameClock.minute = gameplay.gameMinute;
         updateLandmarkTime();
         drawSky();
         SoundManagement();
         TutorialManagement();
         MissionManagement();
         if(theRoot.transferData != null)
         {
            if(gameplay.gameMinute == 0)
            {
               --theRoot.transferData.transDelay;
               if(theRoot.transferData.transDelay <= 0)
               {
                  _loc2_ = theRoot.transferData.targetCountry;
                  if(_loc2_ == _country)
                  {
                     addCash(theRoot.transferData.amount);
                     gameplay.transferInReport += theRoot.transferData.amount;
                     gameplay.showNotification("You recieve cash from " + ShopText.convertToCountry(theRoot.transferData.fromCountry));
                  }
                  else
                  {
                     theRoot.countryData[_loc2_].gameplay.cash += theRoot.transferData.amount;
                     theRoot.countryData[_loc2_].gameplay.transferInReport += theRoot.transferData.amount;
                     if(theRoot.transferData.fromCountry != _country)
                     {
                        gameplay.showNotification("Your mall at " + ShopText.convertToCountry(theRoot.transferData.targetCountry) + "\nrecieve cash from " + ShopText.convertToCountry(theRoot.transferData.fromCountry));
                     }
                     else
                     {
                        gameplay.showNotification("Your mall at " + ShopText.convertToCountry(theRoot.transferData.targetCountry) + " recieve cash from here");
                     }
                  }
                  theRoot.transferData = null;
               }
            }
         }
         if(gameplay.gameMinute == 0 || gameplay.gameMinute == 30)
         {
            theRoot.updateCountry(gameplay.gameHour,gameplay.gameMinute,gameplay);
         }
         if(gameplay.gameHour == 0 && gameplay.gameMinute == 0)
         {
            updateStatistic();
            if(GameInterface.budgetPage.reportCheckBox.isActive)
            {
               GameInterface.showStatistic(true);
            }
            gameplay.resetDay();
         }
         if(gameplay.gameHour == DefaultSetting.HOUR_OPEN && gameplay.gameMinute == 0)
         {
            theRoot.saveGame(-1);
         }
         if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_RESTROOM) < 0)
         {
            if(gameplay.restroomList.length <= 0)
            {
               _loc3_ = gameplay.visitorList.concat(gameplay.visitorVillainList.concat(gameplay.visitorSpecialList));
               _loc4_ = false;
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  if(_loc3_[_loc5_].needToGo())
                  {
                     _loc4_ = true;
                     break;
                  }
                  _loc5_++;
               }
               if(_loc4_)
               {
                  setNewTutor(Tutorial.TUTOR_RESTROOM);
               }
            }
         }
         if(theRoot.numberCountryData() > 1 && theRoot.tutorialActive == "")
         {
            if(gameCounter >= 1500)
            {
               if(!theRoot.tipsIsExist("extraUpgrade"))
               {
                  theRoot.addNewTips("extraUpgrade");
               }
            }
            else
            {
               var _loc7_:int = int(gameCounter + 1);
               gameCounter = _loc7_;
            }
         }
      }
      
      internal function TutorialManagement() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(theRoot.tutorialActive == "")
         {
            if(tutorialDelay > 0)
            {
               var _loc8_:int = int(tutorialDelay - 1);
               tutorialDelay = _loc8_;
            }
            else if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BEGINING_TUTORIAL) < 0)
            {
               setNewTutor(Tutorial.TUTOR_BEGINING_TUTORIAL);
            }
            else
            {
               if(!theRoot.tipsIsExist("employeePlacement"))
               {
                  if(gameplay.floorList.length >= 3)
                  {
                     theRoot.addNewTips("employeePlacement");
                  }
               }
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_VISITOR_NEED) < 0)
               {
                  if(gameplay.visitorList.length >= 3)
                  {
                     setNewTutor(Tutorial.TUTOR_VISITOR_NEED);
                  }
               }
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_PARAMETER_BUTTON) < 0)
               {
                  _loc1_ = gameplay.visitorList.length + gameplay.visitorVillainList.length + gameplay.visitorSpecialList.length + gameplay.janitorList.length + gameplay.electricianList.length + gameplay.securityList.length + gameplay.entertainerList.length;
                  if(_loc1_ >= 20)
                  {
                     setNewTutor(Tutorial.TUTOR_PARAMETER_BUTTON);
                  }
               }
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_HIRE_ELECTRICIAN) < 0)
               {
                  if(gameplay.electricianList.length <= 0)
                  {
                     _loc2_ = gameplay.boothList.concat(gameplay.atmList);
                     _loc3_ = null;
                     _loc4_ = 0;
                     while(_loc4_ < _loc2_.length)
                     {
                        if(_loc2_[_loc4_].boothIsBroken)
                        {
                           _loc3_ = _loc2_[_loc4_];
                           break;
                        }
                        _loc4_++;
                     }
                     if(_loc3_ != null)
                     {
                        setNewTutor(Tutorial.TUTOR_HIRE_ELECTRICIAN);
                        GameInterface.activeCCTV(gameplay,_loc3_);
                     }
                  }
               }
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_HIRE_JANITOR) < 0)
               {
                  if(gameplay.janitorList.length <= 0)
                  {
                     _loc2_ = gameplay.trashList.concat();
                     _loc5_ = null;
                     _loc4_ = 0;
                     while(_loc4_ < _loc2_.length)
                     {
                        if(_loc2_[_loc4_].trashLevel > 10 && Boolean(_loc2_[_loc4_].visible))
                        {
                           _loc5_ = _loc2_[_loc4_];
                           break;
                        }
                        _loc4_++;
                     }
                     if(_loc5_ != null)
                     {
                        _loc6_ = new TutorArrow();
                        _loc6_.x = _loc5_.x;
                        _loc6_.y = _loc5_.y - 10;
                        _loc6_.rotation = 135;
                        gameplay.containerLegend.addChild(_loc6_);
                        TweenLite.to(_loc6_,4.8,{
                           "onComplete":_loc6_.parent.removeChild,
                           "onCompleteParams":[_loc6_]
                        });
                        setNewTutor(Tutorial.TUTOR_HIRE_JANITOR);
                        GameInterface.activeCCTVOnPoint(gameplay,new Point(_loc5_.x,_loc5_.y + 20));
                     }
                  }
               }
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_TRANSFER) < 0)
               {
                  if(GameInterface.btnTransfer.enabled)
                  {
                     setNewTutor(Tutorial.TUTOR_TRANSFER);
                  }
               }
            }
         }
         else if(tutorReq != null)
         {
            if(theRoot.tutorialTime <= 0)
            {
               if(tutorialPart.tutorialTextBox.textIsComplete)
               {
                  theRoot.tutorialTime = tutorReq.tutorialDelay;
               }
            }
         }
      }
      
      internal function gotoNextTutorial(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_ == tutorialPart.tutorialTextBox)
         {
            removeUpdateTutorialListener();
            while(tutorNextTarget.length > 0 && tutorNextType.length > 0)
            {
               removeGotoNextTutorialListener();
            }
            nextTutorial();
         }
         else
         {
            removeUpdateTutorialListener();
            while(tutorNextTarget.length > 0 && tutorNextType.length > 0)
            {
               removeGotoNextTutorialListener();
            }
            if(theRoot.tutorialActive == Tutorial.TUTOR_BUILD_BOOTH)
            {
               nextTutorial();
               GameInterface.removeEventListener(ToggleButtonEvent.ACTIVATE,buildBoothTutorPass);
            }
            else
            {
               nextTutorial();
            }
         }
      }
      
      internal function nextTutorial() : void
      {
         var _loc1_:* = undefined;
         theRoot.tutorialTime = 0;
         while(tutorArrow.length > 0)
         {
            _loc1_ = tutorArrow.shift();
            _loc1_.parent.removeChild(_loc1_);
         }
         if(tutorText != null)
         {
            if(tutorText.parent != null)
            {
               tutorText.parent.removeChild(tutorText);
            }
            tutorText = null;
         }
         if(tutorReq != null && tutorReq.tutorNext != null)
         {
            if(theRoot.tutorialPass.indexOf(tutorReq.tutorNext) < 0)
            {
               theRoot.tutorialActive = "";
               setNewTutor(tutorReq.tutorNext);
            }
         }
         else
         {
            theRoot.tutorialEnd();
         }
      }
      
      internal function justClickTutorTextCountdown(param1:Event) : void
      {
         if(tutorTextDelay > 0)
         {
            var _loc3_:int = int(tutorTextDelay - 1);
            tutorTextDelay = _loc3_;
         }
         else
         {
            removeEventListener(Event.ENTER_FRAME,justClickTutorTextCountdown);
         }
      }
      
      internal function addGotoNextTutorial(param1:Object, param2:String) : void
      {
         tutorNextTarget.push(param1);
         tutorNextType.push(param2);
         param1.addEventListener(param2,gotoNextTutorial);
      }
      
      internal function addUpdateTutorialListener(param1:Object, param2:String) : void
      {
         tutorTarget = param1;
         tutorType = param2;
         tutorTarget.addEventListener(tutorType,updateTutorial);
      }
      
      internal function removeGotoNextTutorialListener() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(tutorNextTarget.length > 0 && tutorNextType.length > 0)
         {
            _loc1_ = tutorNextTarget.shift();
            _loc2_ = tutorNextType.shift();
            _loc1_.removeEventListener(_loc2_,gotoNextTutorial);
         }
      }
      
      internal function removeUpdateTutorialListener() : void
      {
         if(tutorTarget != null && tutorType != "")
         {
            tutorTarget.removeEventListener(tutorType,updateTutorial);
            tutorTarget = null;
            tutorType = "";
         }
      }
      
      internal function updateTutorial(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(theRoot.tutorialActive != "")
         {
            _loc2_ = new Point(0,0);
            switch(theRoot.tutorialActive)
            {
               case Tutorial.TUTOR_PURCHASE_BASEMENT:
                  if(0 in tutorArrow)
                  {
                     if(GameInterface.upgradeSector.parent != null)
                     {
                        _loc3_ = null;
                        _loc4_ = 0;
                        while(_loc4_ < GameInterface.upgradeSector.detailBoxList.length)
                        {
                           if(GameInterface.upgradeSector.detailBoxList[_loc4_].upgradeTitle.text == "Basement Lv 1".toUpperCase())
                           {
                              _loc3_ = GameInterface.upgradeSector.detailBoxList[_loc4_];
                              break;
                           }
                           _loc4_++;
                        }
                     }
                     if(_loc3_ != null)
                     {
                        if(theRoot.tutorialActive == Tutorial.TUTOR_PURCHASE_BASEMENT)
                        {
                           _loc2_ = _loc3_.localToGlobal(new Point(_loc3_.btnPurchase.x + _loc3_.btnPurchase.width / 2,_loc3_.btnPurchase.y));
                        }
                     }
                     if(0 in tutorArrow)
                     {
                        tutorArrow[0].x = _loc2_.x;
                        tutorArrow[0].y = _loc2_.y;
                     }
                  }
                  break;
               case Tutorial.TUTOR_BUILD_PARKING_LOT:
                  if(GameInterface.currentSector == GameInterface.facilitySector)
                  {
                     _loc5_ = GameInterface.currentSector;
                     _loc6_ = _loc5_.btnParkingLot;
                     _loc2_ = _loc5_.localToGlobal(new Point(_loc6_.x + _loc6_.width,_loc6_.y));
                  }
                  if(0 in tutorArrow)
                  {
                     tutorArrow[0].x = _loc2_.x;
                     tutorArrow[0].y = _loc2_.y;
                  }
            }
         }
      }
      
      internal function buildBoothTutorPass(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = param1.target;
         if(GameInterface.currentSector == GameInterface.shopSector || GameInterface.currentSector == GameInterface.foodSector)
         {
            if(_loc3_.parent == GameInterface.currentSector && Boolean(_loc3_ as ToggleButton))
            {
               nextTutorial();
               _loc2_.removeEventListener(param1.type,buildBoothTutorPass);
            }
         }
      }
      
      internal function checkHitWithBuildSymbol(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.hitTestPoint(stage.mouseX,stage.mouseY,true))
         {
            _loc2_.alpha = 1;
         }
         else if(gameplay.buildSymbol != null)
         {
            if(_loc2_.hitTestObject(gameplay.buildSymbol))
            {
               _loc2_.alpha = 0.6;
            }
            else
            {
               _loc2_.alpha = 1;
            }
         }
         else if(gameplay.hireSymbol != null)
         {
            if(_loc2_.hitTestObject(gameplay.hireSymbol))
            {
               _loc2_.alpha = 0.6;
            }
            else
            {
               _loc2_.alpha = 1;
            }
         }
         else
         {
            _loc2_.alpha = 1;
         }
         _loc2_.parent.mouseEnabled = _loc2_.alpha == 1;
      }
      
      public function setNewTutor(param1:String) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         if(theRoot.tutorialActive != "")
         {
            if(tutorReq != null)
            {
               if(tutorReq.appearAgain)
               {
                  _loc2_ = theRoot.tutorialPass.indexOf(theRoot.tutorialActive);
                  if(_loc2_ in theRoot.tutorialPass)
                  {
                     theRoot.tutorialPass.splice(_loc2_,1);
                  }
               }
               tutorReq.tutorNext = param1;
               tutorReq.nextShowWithoutSkip = true;
            }
            tutorialPart.stopMessage();
            theRoot.tutorialEnd();
         }
         else
         {
            theRoot.tutorialActive = param1;
            tutorialDelay = 3;
            theRoot.tutorialPass.push(theRoot.tutorialActive);
            if(theRoot.tutorialActive != "")
            {
               tutorReq = Tutorial.getTutorialRequirment(theRoot.tutorialActive);
               if(tutorReq != null)
               {
                  switch(theRoot.tutorialActive)
                  {
                     case Tutorial.TUTOR_PURCHASE_BASEMENT:
                        if(gameplay.checkUpgradeByName("Basement Lv 1"))
                        {
                           if(runningMission != null && runningMission.note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase())
                           {
                              tutorReq.numArrow = 0;
                              tutorReq.tutorText = Tutorial.TUTOR_TEXT_ALREADY_PURCHASE_BASEMENT;
                           }
                        }
                        else
                        {
                           addUpdateTutorialListener(gameplay,Event.ENTER_FRAME);
                        }
                        break;
                     case Tutorial.TUTOR_FACILITY:
                        if(runningMission != null && runningMission.note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase())
                        {
                           if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BUILD_PARKING_LOT) < 0)
                           {
                              tutorReq.tutorNext = Tutorial.TUTOR_BUILD_PARKING_LOT;
                              tutorReq.nextShowWithoutSkip = true;
                           }
                        }
                        break;
                     case Tutorial.TUTOR_BUILD_PARKING_LOT:
                        addUpdateTutorialListener(gameplay,Event.ENTER_FRAME);
                        break;
                     case Tutorial.TUTOR_HIRE_JANITOR:
                        setFlashingOn(GameInterface.staffSector.btnJanitor);
                        setFlashingOn(GameInterface.btnStaff);
                        break;
                     case Tutorial.TUTOR_HIRE_ELECTRICIAN:
                        setFlashingOn(GameInterface.staffSector.btnElectrician);
                        setFlashingOn(GameInterface.btnStaff);
                        break;
                     case Tutorial.TUTOR_HIRE_SECURITY:
                        setFlashingOn(GameInterface.staffSector.btnSecurity);
                        setFlashingOn(GameInterface.btnStaff);
                  }
                  if(tutorReq.appearAgain)
                  {
                     switch(theRoot.tutorialActive)
                     {
                        case Tutorial.TUTOR_BUILD_BOOTH:
                           tutorFulfilledType = BoothEvent.CREATED;
                           GameInterface.btnShop.addEventListener(ToggleButtonEvent.DEACTIVATE,skipTutorialForLatter);
                           GameInterface.btnShop.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,skipTutorialForLatter);
                           break;
                        case Tutorial.TUTOR_BUILD_FOOD_CENTER:
                           tutorFulfilledType = BoothEvent.CREATED;
                           GameInterface.btnFood.addEventListener(ToggleButtonEvent.DEACTIVATE,skipTutorialForLatter);
                           GameInterface.btnFood.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,skipTutorialForLatter);
                           break;
                        case Tutorial.TUTOR_BUILD_ENTERTAINMENT:
                           tutorFulfilledType = BoothEvent.CREATED;
                           GameInterface.btnEntertainment.addEventListener(ToggleButtonEvent.DEACTIVATE,skipTutorialForLatter);
                           GameInterface.btnEntertainment.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,skipTutorialForLatter);
                           break;
                        case Tutorial.TUTOR_HIRE_STAFF:
                           tutorFulfilledType = ShopGameEvent.HIRE_STAFF;
                           GameInterface.btnStaff.addEventListener(ToggleButtonEvent.DEACTIVATE,skipTutorialForLatter);
                           GameInterface.btnStaff.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,skipTutorialForLatter);
                           break;
                        case Tutorial.TUTOR_FACILITY:
                           tutorFulfilledType = BoothEvent.CREATED;
                           GameInterface.btnFacility.addEventListener(ToggleButtonEvent.DEACTIVATE,skipTutorialForLatter);
                           GameInterface.btnFacility.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,skipTutorialForLatter);
                     }
                     if(tutorFulfilledType != null)
                     {
                        addEventListener(tutorFulfilledType,checkFulfilledTutor);
                        addEventListener(TutorialEvent.TUTORIAL_END,stopCheckFulfilled);
                     }
                  }
                  if(tutorReq.tipsAdd)
                  {
                     theRoot.addNewTips(tutorReq.tipsAdd);
                  }
                  if(theRoot.tutorialShown)
                  {
                     while(tutorArrow.length < tutorReq.numArrow)
                     {
                        _loc4_ = new TutorArrow();
                        if(tutorArrow.length in tutorReq.arrowAngle)
                        {
                           _loc4_.rotation = tutorReq.arrowAngle[tutorArrow.length];
                        }
                        if(tutorReq.arrowPos != null && tutorArrow.length in tutorReq.arrowPos)
                        {
                           _loc4_.x = tutorReq.arrowPos[tutorArrow.length][0];
                           _loc4_.y = tutorReq.arrowPos[tutorArrow.length][1];
                        }
                        _loc4_.mouseEnabled = false;
                        tutorArrow.push(_loc4_);
                        tutorialContainer.addChild(_loc4_);
                     }
                     _loc3_ = tutorReq.tutorText;
                     _loc3_ = _loc3_.replace(/&gr/g,"<font color = \'#3a7a24\'>");
                     _loc3_ = _loc3_.replace(/&rd/g,"<font color = \'#FF0033\'>");
                     _loc3_ = _loc3_.replace(/%ft/g,"</font>");
                     tutorialPart.text = _loc3_;
                     if(getChildByName(tutorialPart.name) == null)
                     {
                        _loc5_ = getChildIndex(mouseContainer);
                        addChildAt(tutorialPart,_loc5_ - 1);
                     }
                     else
                     {
                        tutorialPart.showTutorText();
                     }
                     tutorialPart.tutorialTextBox.addEventListener(Event.ENTER_FRAME,checkHitWithBuildSymbol);
                     if(tutorReq.skipable)
                     {
                        addGotoNextTutorial(tutorialPart.tutorialTextBox,MouseEvent.CLICK);
                     }
                  }
                  else
                  {
                     theRoot.tutorialActive = "";
                  }
               }
               else
               {
                  tutorReq.nextShowWithoutSkip = true;
                  theRoot.tutorialEnd();
               }
            }
         }
      }
      
      internal function checkFulfilledTutor(param1:Event) : void
      {
         var _loc2_:* = param1.target;
         if(tutorReq != null)
         {
            switch(theRoot.tutorialActive)
            {
               case Tutorial.TUTOR_BUILD_BOOTH:
                  tutorReq.appearAgain = BoothList.GENERAL_STORE_LIST.indexOf(Utility.getClass(_loc2_)) < 0;
                  break;
               case Tutorial.TUTOR_BUILD_FOOD_CENTER:
                  tutorReq.appearAgain = BoothList.FOOD_CENTER_LIST.indexOf(Utility.getClass(_loc2_)) < 0;
                  break;
               case Tutorial.TUTOR_BUILD_ENTERTAINMENT:
                  tutorReq.appearAgain = BoothList.ENTERTAINMENT_LIST.indexOf(Utility.getClass(_loc2_)) < 0;
                  break;
               case Tutorial.TUTOR_HIRE_STAFF:
                  tutorReq.appearAgain = false;
                  break;
               case Tutorial.TUTOR_FACILITY:
                  tutorReq.appearAgain = gameplay.facilityList.length <= 0;
            }
            if(!tutorReq.appearAgain)
            {
               if(tutorFulfilledType != null)
               {
                  removeEventListener(tutorFulfilledType,checkFulfilledTutor);
                  tutorFulfilledType = null;
               }
               removeEventListener(TutorialEvent.TUTORIAL_END,stopCheckFulfilled);
            }
         }
      }
      
      internal function stopCheckFulfilled(param1:TutorialEvent) : void
      {
         if(tutorFulfilledType != null)
         {
            removeEventListener(tutorFulfilledType,checkFulfilledTutor);
            tutorFulfilledType = null;
         }
         removeEventListener(TutorialEvent.TUTORIAL_END,stopCheckFulfilled);
      }
      
      internal function MissionManagement() : void
      {
         if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_BEGINING_TUTORIAL) >= 0 && theRoot.tutorialActive == "")
         {
            if(runningMission == null)
            {
               runningMission = MissionList.getMission(_country,gameplay.missionActive);
               if(runningMission != null)
               {
                  GameInterface.setCurrentMission(runningMission);
               }
            }
         }
      }
      
      public function setFlashingOn(param1:DisplayObject) : void
      {
         ShopFilter.flashing(param1,16777215);
         param1.addEventListener(ToggleButtonEvent.ACTIVATE,stopFlashing);
      }
      
      internal function stopFlashing(param1:ToggleButtonEvent) : void
      {
         ShopFilter.stopFlashing(param1.currentTarget);
         if(param1.currentTarget == GameInterface.btnShop)
         {
            ShopFilter.stopFlashing(GameInterface.btnFood);
            GameInterface.btnFood.removeEventListener(ToggleButtonEvent.ACTIVATE,stopFlashing);
         }
         if(param1.currentTarget == GameInterface.btnFood)
         {
            ShopFilter.stopFlashing(GameInterface.btnShop);
            GameInterface.btnShop.removeEventListener(ToggleButtonEvent.ACTIVATE,stopFlashing);
         }
         if(param1.currentTarget == GameInterface.facilitySector.btnElevator)
         {
            ShopFilter.stopFlashing(GameInterface.facilitySector.btnEscalator);
            GameInterface.facilitySector.btnEscalator.removeEventListener(ToggleButtonEvent.ACTIVATE,stopFlashing);
         }
         if(param1.currentTarget == GameInterface.facilitySector.btnEscalator)
         {
            ShopFilter.stopFlashing(GameInterface.facilitySector.btnElevator);
            GameInterface.facilitySector.btnElevator.removeEventListener(ToggleButtonEvent.ACTIVATE,stopFlashing);
         }
         param1.currentTarget.removeEventListener(ToggleButtonEvent.ACTIVATE,stopFlashing);
      }
      
      internal function checkCurrentMission(param1:ShopGameEvent) : void
      {
         var _loc2_:* = undefined;
         if(runningMission != null)
         {
            if(runningMission.note.toUpperCase() == "Build a booth".toUpperCase())
            {
               if(!(GameInterface.btnShop.isActive || GameInterface.btnFood.isActive))
               {
                  setFlashingOn(GameInterface.btnShop);
                  setFlashingOn(GameInterface.btnFood);
               }
            }
            else if(runningMission.note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase())
            {
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_PARKING_LOT_INFO) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_PARKING_LOT_INFO);
               }
            }
         }
         if(MissionList.checkMission(gameplay,runningMission))
         {
            _missionIsSuccess = true;
            successCurrentMission();
            dispatchEvent(new ShopGameEvent(ShopGameEvent.MISSION_COMPLETE));
         }
         else
         {
            _loc2_ = runningMission.condition.indexOf(" ") >= 0 ? runningMission.condition.substr(0,runningMission.condition.indexOf(" ")) : runningMission.condition;
            if(["booth","restroom","elevator","escalator","upperEscalator","atm","terrace","floorNum","hall","parking","subway","boothComplete"].indexOf(_loc2_) >= 0)
            {
               addEventListener(ShopGameEvent.BOOTH_CREATED,checkMissionSucceed);
            }
            else if(["visitor","spVisitor","spVisitorComplete"].indexOf(_loc2_) >= 0)
            {
               addEventListener(ShopGameEvent.VISITOR_ARRIVE,checkMissionSucceed);
            }
            else if(["spVisitorType"].indexOf(_loc2_.substr(0,_loc2_.indexOf("("))) >= 0)
            {
               addEventListener(ShopGameEvent.VISITOR_ARRIVE,checkMissionSucceed);
            }
            else if(["janitor","electrician","security","entertainer","staff"].indexOf(_loc2_) >= 0)
            {
               addEventListener(ShopGameEvent.HIRE_STAFF,checkMissionSucceed);
            }
            else if(["boothFloor","boothType"].indexOf(_loc2_.substr(0,_loc2_.indexOf("("))) >= 0)
            {
               addEventListener(ShopGameEvent.BOOTH_CREATED,checkMissionSucceed);
            }
            else if(["staffLevel"].indexOf(_loc2_.substr(0,_loc2_.indexOf("("))) >= 0)
            {
               addEventListener(VisitorEvent.END_PROMOTE,checkMissionSucceed);
            }
            else if(["boothLevel","boothLevelType","elevatorLevel","escalatorLevel","parkingLevel","boothCompleteLevel"].indexOf(_loc2_.substr(0,_loc2_.indexOf("("))) >= 0)
            {
               addEventListener(BoothEvent.END_UPGRADE,checkMissionSucceed);
            }
            else if(["hallLevel"].indexOf(_loc2_) >= 0)
            {
               addEventListener(BoothEvent.END_UPGRADE,checkMissionSucceed);
            }
            else if(["statisfied"].indexOf(_loc2_) >= 0)
            {
               gameplay.setStatificationMission();
               addEventListener(ShopGameEvent.UPDATE,checkMissionSucceed);
            }
            else if(["transfer"].indexOf(_loc2_) >= 0)
            {
               addEventListener(ShopGameEvent.UPDATE,checkMissionSucceed);
            }
            else if(["safeYourMall"].indexOf(_loc2_) >= 0)
            {
               gameplay.setSafeMallMission();
               addEventListener(ShopGameEvent.UPDATE,checkMissionSucceed);
            }
            else if(["hallEvent"].indexOf(_loc2_.substr(0,_loc2_.indexOf("("))) >= 0)
            {
               addEventListener(ShopGameEvent.UPDATE,checkMissionSucceed);
            }
            else if(["runEvent"].indexOf(_loc2_.substr(0,_loc2_.indexOf("("))) >= 0)
            {
               gameplay.setRunningEventMission();
               addEventListener(ShopGameEvent.UPDATE,checkMissionSucceed);
            }
            else if(["banditCaptured","banditCapturedOneNight"].indexOf(_loc2_) >= 0)
            {
               gameplay.setBanditCapturedMission(_loc2_ == "banditCapturedOneNight");
               addEventListener(VisitorEvent.BEGIN_ARRESTED,checkMissionSucceed);
            }
            else if(["villainCaptured"].indexOf(_loc2_) >= 0)
            {
               gameplay.setVillainCapturedMission();
               addEventListener(VisitorEvent.BEGIN_TRANSFORM_TO_NORMAL,checkMissionSucceed);
            }
            else if(["popularity"].indexOf(_loc2_) >= 0)
            {
               addEventListener(ShopGameEvent.POPULARITY_UPDATE,checkMissionSucceed);
            }
            else if(["extra","extraComplete"].indexOf(_loc2_) >= 0)
            {
               addEventListener(ShopGameEvent.PURCHASE_EXTRA_UPGRADE,checkMissionSucceed);
            }
            else if(["extraType","extraExcept"].indexOf(_loc2_.substr(0,_loc2_.indexOf("("))) >= 0)
            {
               addEventListener(ShopGameEvent.PURCHASE_EXTRA_UPGRADE,checkMissionSucceed);
            }
            else if(["cash"].indexOf(_loc2_) >= 0)
            {
               addEventListener(ShopGameEvent.CASH_UPDATE,checkMissionSucceed);
            }
            else if(["profit"].indexOf(_loc2_) >= 0)
            {
               addEventListener(ShopGameEvent.CHANGE_DAY,checkMissionSucceed);
            }
            else if(["comboFound"].indexOf(_loc2_) >= 0)
            {
               gameplay.setComboMission();
               addEventListener(ShopGameEvent.COMBO_FOUND,checkMissionSucceed);
            }
         }
      }
      
      internal function changeCurrentMission(param1:ShopGameEvent) : void
      {
         _missionIsSuccess = false;
         ++gameplay.missionActive;
         gameplay.banditCaptured = 0;
         gameplay.villainCaptured = 0;
         gameplay.missionVar = 0;
         runningMission = null;
         if(MissionList.isAllMissionComplete(_country,gameplay.missionActive))
         {
            if(theRoot.getNumberCompleteMission() < 5)
            {
               GameInterface.setTextMission("Play on another country");
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_END_MISSION) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_END_MISSION);
               }
            }
            else
            {
               GameInterface.setTextMission("Thank you for playing");
            }
         }
      }
      
      public function getCurrentMission() : uint
      {
         if(_missionIsSuccess)
         {
            return gameplay.missionActive + 1;
         }
         return gameplay.missionActive;
      }
      
      internal function checkMissionSucceed(param1:Event) : void
      {
         if(MissionList.checkMission(gameplay,runningMission))
         {
            _missionIsSuccess = true;
            successCurrentMission();
            param1.currentTarget.removeEventListener(param1.type,checkMissionSucceed);
            dispatchEvent(new ShopGameEvent(ShopGameEvent.MISSION_COMPLETE));
         }
      }
      
      internal function successCurrentMission() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(runningMission.reward as Number)
         {
            _loc1_ = new Point(GameInterface.rewardMask.x,GameInterface.rewardMask.y);
            addCash(runningMission.reward,_loc1_);
            gameplay.miscInReport += runningMission.reward;
         }
         else if(runningMission.reward == "Unlock Rusia")
         {
            if(theRoot.cityUnlocked.indexOf(ShopText.MAP_RUSIA) < 0)
            {
               theRoot.cityUnlocked.push(ShopText.MAP_RUSIA);
            }
         }
         else if(runningMission.reward == "Unlock Arabia")
         {
            if(theRoot.cityUnlocked.indexOf(ShopText.MAP_ARABIAN) < 0)
            {
               theRoot.cityUnlocked.push(ShopText.MAP_ARABIAN);
            }
         }
         else if(runningMission.reward == "Unlock Italy")
         {
            if(theRoot.cityUnlocked.indexOf(ShopText.MAP_ITALY) < 0)
            {
               theRoot.cityUnlocked.push(ShopText.MAP_ITALY);
            }
         }
         else if(runningMission.reward == "Unlock U.K")
         {
            if(theRoot.cityUnlocked.indexOf(ShopText.MAP_BRITAIN) < 0)
            {
               theRoot.cityUnlocked.push(ShopText.MAP_BRITAIN);
            }
         }
         if(MissionList.isLastMission(_country,gameplay.missionActive))
         {
            if(theRoot.getNumberCompleteMission() < 5)
            {
               _loc2_ = new fxcompleteallmission();
               _loc2_.x = theRoot.globalMask.x + theRoot.globalMask.width / 2;
               _loc2_.y = theRoot.globalMask.y + theRoot.globalMask.height / 2;
               _loc2_.mouseEnabled = false;
               _loc2_.alpha = 0.8;
               addChild(_loc2_);
               setFlashingOn(GameInterface.btnWorldMap);
            }
            else
            {
               _loc2_ = new fxending();
               _loc2_.x = theRoot.globalMask.x + theRoot.globalMask.width / 2;
               _loc2_.y = theRoot.globalMask.y + theRoot.globalMask.height / 2;
               _loc2_.stop();
               _loc2_.name = "Ending";
               addChild(_loc2_);
               _loc2_.linkFacebook.addEventListener(MouseEvent.CLICK,linkToFacebook);
               _loc2_.addEventListener(Event.REMOVED_FROM_STAGE,endingRemoved);
               TweenLite.from(_loc2_,0.5,{
                  "scaleX":0,
                  "scaleY":0,
                  "onComplete":playEnding,
                  "onCompleteParams":[_loc2_]
               });
            }
         }
         GameInterface.clearCurrentMission();
         gameplay.disableMissionListener();
      }
      
      internal function linkToFacebook(param1:MouseEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.facebook.com/Littlegiantworld");
         navigateToURL(_loc2_,"_blank");
      }
      
      internal function endingRemoved(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.stop();
         _loc2_.linkFacebook.removeEventListener(MouseEvent.CLICK,linkToFacebook);
         _loc2_.removeEventListener(Event.REMOVED_FROM_STAGE,endingRemoved);
      }
      
      internal function playEnding(param1:Object) : void
      {
         param1.play();
         TweenLite.to(param1,20,{
            "onComplete":TweenLite.to,
            "onCompleteParams":[param1,0.5,{
               "scaleX":0,
               "scaleY":0,
               "onComplete":param1.parent.removeChild,
               "onCompleteParams":[param1]
            }]
         });
      }
      
      internal function finishTutorial(param1:TutorialEvent) : void
      {
         var _loc2_:* = undefined;
         removeUpdateTutorialListener();
         if(tutorReq == null || tutorReq.tutorNext == null || Boolean(tutorReq.nextShowWithoutSkip))
         {
            while(tutorNextTarget.length > 0 && tutorNextType.length > 0)
            {
               removeGotoNextTutorialListener();
            }
         }
         if(theRoot.tutorialActive == Tutorial.TUTOR_PARKING_LOT_INFO)
         {
            setFlashingOn(GameInterface.btnExtra);
         }
         if(theRoot.tutorialActive == Tutorial.TUTOR_PURCHASE_BASEMENT)
         {
            if(gameplay.checkUpgradeByName("Basement Lv 1"))
            {
               setFlashingOn(GameInterface.btnFacility);
            }
         }
         tutorialPart.tutorialTextBox.textIsComplete = false;
         if(tutorReq != null && tutorReq.tutorNext != null)
         {
            if(tutorReq.nextShowWithoutSkip)
            {
               while(tutorArrow.length > 0)
               {
                  _loc2_ = tutorArrow.shift();
                  _loc2_.parent.removeChild(_loc2_);
               }
               if(theRoot.tutorialPass.indexOf(tutorReq.tutorNext) < 0)
               {
                  theRoot.tutorialActive = "";
                  setNewTutor(tutorReq.tutorNext);
               }
               else
               {
                  if(tutorialPart.parent != null)
                  {
                     tutorialPart.tutorialTextBox.removeEventListener(Event.ENTER_FRAME,checkHitWithBuildSymbol);
                     tutorialPart.disappear();
                  }
                  theRoot.tutorialActive = "";
                  tutorReq = null;
               }
            }
            else
            {
               tutorialPart.tutorialTextBox.visible = false;
            }
         }
         else
         {
            while(tutorArrow.length > 0)
            {
               _loc2_ = tutorArrow.shift();
               _loc2_.parent.removeChild(_loc2_);
            }
            if(tutorialPart.parent != null)
            {
               tutorialPart.tutorialTextBox.removeEventListener(Event.ENTER_FRAME,checkHitWithBuildSymbol);
               tutorialPart.disappear();
            }
            theRoot.tutorialActive = "";
            tutorReq = null;
         }
      }
      
      public function setCountMission(param1:int) : void
      {
         GameInterface.setCountOf(runningMission,param1);
      }
      
      public function setExtraTextMission(param1:String) : void
      {
         GameInterface.setExtraTextOf(runningMission,param1);
      }
      
      internal function resetTextForBudget() : void
      {
         descriptionText = "";
         visitorText = "";
         incomeText = "";
         expenditureText = "";
         profitText = "";
         totalProfit = 0;
      }
      
      internal function addTextForBudget(param1:* = "", param2:* = "", param3:* = "", param4:* = "", param5:* = "") : void
      {
         descriptionText += param1;
         visitorText += param2;
         incomeText += param3;
         expenditureText += param4;
         profitText += param5;
      }
      
      internal function addSpaceForBudget() : void
      {
         addTextForBudget("\n","\n","\n","\n","\n");
      }
      
      internal function addBudgetList(param1:* = "", param2:* = 0, param3:* = 0, param4:* = 0) : void
      {
         var _loc5_:* = param1;
         var _loc6_:* = param2 < 0 ? "-" : "" + param2 + "";
         var _loc7_:* = param3 < 0 ? "-" : "$ " + Utility.numberToMoney(param3);
         var _loc8_:* = param4 < 0 ? "-" : "$ " + Utility.numberToMoney(param4);
         if(param3 > 0)
         {
            _loc7_ = "<font color=\'#0000FF\'>" + _loc7_ + "</font>";
         }
         if(param4 > 0)
         {
            _loc8_ = "<font color=\'#FF0000\'>" + _loc8_ + "</font>";
         }
         var _loc9_:* = Math.max(param3,0) - Math.max(param4,0);
         var _loc10_:* = "$ " + Utility.numberToMoney(_loc9_);
         if(_loc9_ > 0)
         {
            _loc10_ = "<font color=\'#0000FF\'>" + _loc10_ + "</font>";
         }
         else if(_loc9_ < 0)
         {
            _loc10_ = "<font color=\'#FF0000\'>" + _loc10_ + "</font>";
         }
         totalProfit += _loc9_;
         addTextForBudget(_loc5_,_loc6_,_loc7_,_loc8_,_loc10_);
      }
      
      internal function updateStatistic() : void
      {
         var _loc5_:* = undefined;
         resetTextForBudget();
         addTextForBudget("Booths");
         var _loc1_:* = gameplay.boothList.concat();
         _loc1_.sortOn("boothName");
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.length)
         {
            addSpaceForBudget();
            _loc5_ = _loc1_[_loc2_];
            addBudgetList("  " + _loc5_.boothName,_loc5_.visitorVisit,_loc5_.revenue,-1);
            _loc2_++;
         }
         addSpaceForBudget();
         if(gameplay.hall != null)
         {
            addBudgetList("Hall report",gameplay.hall.visitorVisit,gameplay.hall.revenue,gameplay.hall.addEventCost);
            addSpaceForBudget();
         }
         if(gameplay.buildBoothReport > 0)
         {
            addSpaceForBudget();
            addBudgetList("Build booths",-1,-1,gameplay.buildBoothReport);
         }
         if(gameplay.buildFacilityReport > 0)
         {
            addSpaceForBudget();
            addBudgetList("Build facilities",-1,-1,gameplay.buildFacilityReport);
         }
         if(gameplay.upgradeReport > 0)
         {
            addSpaceForBudget();
            addBudgetList("Upgrade report",-1,-1,gameplay.upgradeReport);
         }
         if(gameplay.boothList.length > 0)
         {
            addSpaceForBudget();
            addBudgetList("Rent (per day)",-1,-1,gameplay.getDailyRent());
            addSpaceForBudget();
            addBudgetList("Electricity (per day)",-1,-1,gameplay.getDailyElectricity());
            addSpaceForBudget();
            addBudgetList("Water (per day)",-1,-1,gameplay.getDailyWater());
            addSpaceForBudget();
            addBudgetList("Maintenance (per day)",-1,-1,gameplay.getDailyMaintenance());
         }
         addSpaceForBudget();
         addSpaceForBudget();
         addBudgetList("Hire new staff",-1,-1,gameplay.hireReport);
         addSpaceForBudget();
         addTextForBudget("Staff\'s salaries");
         var _loc3_:* = 0;
         var _loc4_:* = gameplay.janitorList.length;
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            _loc5_ = gameplay.janitorList[_loc2_];
            _loc3_ += _loc5_.paid;
            _loc2_++;
         }
         addSpaceForBudget();
         addBudgetList("  Janitor" + (_loc4_ > 1 ? "s" : "") + "(" + _loc4_ + ")",-1,-1,_loc3_);
         _loc3_ = 0;
         _loc4_ = gameplay.electricianList.length;
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            _loc5_ = gameplay.electricianList[_loc2_];
            _loc3_ += _loc5_.paid;
            _loc2_++;
         }
         addSpaceForBudget();
         addBudgetList("  Electrician" + (_loc4_ > 1 ? "s" : "") + "(" + _loc4_ + ")",-1,-1,_loc3_);
         _loc3_ = 0;
         _loc4_ = gameplay.securityList.length;
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            _loc5_ = gameplay.securityList[_loc2_];
            _loc3_ += _loc5_.paid;
            _loc2_++;
         }
         addSpaceForBudget();
         addBudgetList("  Securit" + (_loc4_ > 1 ? "ies" : "y") + "(" + _loc4_ + ")",-1,-1,_loc3_);
         _loc3_ = 0;
         _loc4_ = gameplay.entertainerList.length;
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            _loc5_ = gameplay.entertainerList[_loc2_];
            _loc3_ += _loc5_.paid;
            _loc2_++;
         }
         addSpaceForBudget();
         addBudgetList("  Entertainer" + (_loc4_ > 1 ? "s" : "") + "(" + _loc4_ + ")",-1,-1,_loc3_);
         if(gameplay.extraReport != 0)
         {
            addSpaceForBudget();
            addSpaceForBudget();
            addBudgetList("Extra upgrade",-1,-1,gameplay.extraReport);
         }
         addSpaceForBudget();
         if(gameplay.transferInReport != 0 || gameplay.transferOutReport != 0)
         {
            addSpaceForBudget();
            addBudgetList("Transfer",-1,gameplay.transferInReport,gameplay.transferOutReport);
         }
         addSpaceForBudget();
         addBudgetList("Miscellaneous",-1,gameplay.miscInReport,gameplay.miscOutReport);
         GameInterface.budgetPage.descriptionList.text = descriptionText;
         GameInterface.budgetPage.visitorList.text = visitorText;
         GameInterface.budgetPage.incomeList.htmlText = incomeText;
         GameInterface.budgetPage.expenditureList.htmlText = expenditureText;
         GameInterface.budgetPage.profitList.htmlText = profitText;
         GameInterface.budgetPage.totalEarning.text = Utility.numberToMoney(totalProfit);
         gameplay.profit = totalProfit;
         if(totalProfit > 0)
         {
            GameInterface.budgetPage.totalEarning.textColor = 1543218;
            GameInterface.budgetPage.dolarSymbol.textColor = 1543218;
         }
         else
         {
            GameInterface.budgetPage.totalEarning.textColor = 16711680;
            GameInterface.budgetPage.dolarSymbol.textColor = 16711680;
         }
         GameInterface.budgetPage.checkSlideBar();
      }
      
      public function changeSound(param1:Class) : void
      {
         theRoot.bgmEnvirontment = 1;
         theRoot.bgmChannel.stop();
         theRoot.bgmChannel.removeEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
         theRoot.bgmTransform.volume = theRoot.bgmVolume * theRoot.bgmEnvirontment;
         if(param1 != null)
         {
            theRoot.bgm = new param1();
            theRoot.bgmChannel = theRoot.bgm.play(0,0,theRoot.bgmTransform);
            theRoot.bgmChannel.addEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
         }
         else
         {
            theRoot.bgm = null;
         }
      }
      
      internal function cancelBuildProgress(param1:ShopGameEvent) : void
      {
         stage.removeEventListener(MouseEvent.CLICK,buildBuilding);
         stage.removeEventListener(KeyboardEvent.KEY_UP,cancelBuildBuilding);
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,flipBooth);
         stage.removeEventListener(MouseEvent.CLICK,hireStaff);
         stage.removeEventListener(KeyboardEvent.KEY_UP,cancelHireStaff);
         buttonContainer.removeChild(btnCancel);
         btnCancel.removeEventListener(MouseEvent.CLICK,cancelBuildBuildingByMouse);
         btnCancel.removeEventListener(MouseEvent.CLICK,cancelHireStaffByMouse);
         if(buttonContainer.getChildByName(btnReverse.name))
         {
            buttonContainer.removeChild(btnReverse);
            btnReverse.removeEventListener(MouseEvent.CLICK,flipBoothWithMouse);
         }
         if(buttonContainer.getChildByName(workTimeSetting.name))
         {
            buttonContainer.removeChild(workTimeSetting);
            workTimeSetting.btnClose.removeEventListener(MouseEvent.CLICK,cancelHireStaffByMouse);
         }
      }
      
      internal function checkCurrentStaff(param1:ShopGameEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = gameplay.janitorList.length + gameplay.electricianList.length + gameplay.securityList.length + gameplay.entertainerList.length;
         GameInterface.btnDetailStaff.amount.text = "" + _loc2_ + "";
         if(param1.type == ShopGameEvent.HIRE_STAFF)
         {
            _loc3_ = param1.target;
            if(workTimeSetting.getSelectedShift() == 0)
            {
               if(_loc3_ is CrewEntertainer)
               {
                  _loc3_.startWorkTime = DefaultSetting.HOUR_OPEN;
                  _loc3_.finishWorkTime = 16;
               }
               else
               {
                  _loc3_.startWorkTime = DefaultSetting.HOUR_OPEN;
                  _loc3_.finishWorkTime = 19;
               }
            }
            else if(workTimeSetting.getSelectedShift() == 1)
            {
               if(_loc3_ is CrewEntertainer)
               {
                  _loc3_.startWorkTime = 16;
                  _loc3_.finishWorkTime = DefaultSetting.HOUR_CLOSE;
               }
               else
               {
                  _loc3_.startWorkTime = 19;
                  _loc3_.finishWorkTime = 5;
               }
            }
            else if(_loc3_ is CrewEntertainer)
            {
               _loc3_.startWorkTime = DefaultSetting.HOUR_OPEN;
               _loc3_.finishWorkTime = DefaultSetting.HOUR_CLOSE;
            }
            else
            {
               _loc3_.startWorkTime = DefaultSetting.HOUR_OPEN;
               _loc3_.finishWorkTime = 5;
            }
            if(skipConfirm)
            {
               _loc3_.workArea = gameplay.floorList.indexOf(_loc3_.onFloor) + 1;
            }
            if(!theRoot.tipsIsExist("employeeSchedule"))
            {
               theRoot.addNewTips("employeeSchedule");
            }
         }
      }
      
      internal function checkCurrentVisitor(param1:ShopGameEvent) : void
      {
         var _loc2_:* = gameplay.visitorList.length + gameplay.visitorVillainList.length + gameplay.visitorSpecialList.length;
         GameInterface.btnDetailVisitor.amount.text = "" + _loc2_ + "";
      }
      
      internal function checkCurrentBooth(param1:ShopGameEvent) : void
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc2_:* = gameplay.boothList.length;
         GameInterface.btnDetailBooth.amount.text = "" + _loc2_ + "";
         var _loc3_:* = new Array();
         var _loc4_:* = gameplay.boothList.concat(gameplay.facilityList);
         if(gameplay.hall != null)
         {
            _loc4_.push(gameplay.hall);
         }
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = Utility.getClass(_loc4_[_loc5_]);
            if(_loc3_.indexOf(_loc6_) < 0)
            {
               _loc3_.push(_loc6_);
            }
            _loc5_++;
         }
         if(GameInterface.currentSector != null)
         {
            _loc5_ = 0;
            while(_loc5_ < GameInterface.currentSector.numChildren)
            {
               _loc6_ = GameInterface.currentSector.getChildAt(_loc5_);
               if(_loc6_.name.substr(0,"itemNumber".length) == "itemNumber")
               {
                  if(_loc6_.related.visible)
                  {
                     _loc7_ = RelationList.BTN_CLASS_LIST.indexOf(Utility.getClass(_loc6_.related));
                     if(_loc7_ in RelationList.BOOTH_CLASS_LIST)
                     {
                        _loc8_ = RelationList.BOOTH_CLASS_LIST[_loc7_];
                        _loc6_.itemNumber.text = gameplay.countBoothOf(_loc8_);
                     }
                     else
                     {
                        _loc6_.itemNumber.text = "-";
                     }
                  }
                  else
                  {
                     _loc6_.itemNumber.text = "-";
                  }
               }
               _loc5_++;
            }
         }
         if(gameplay.subwayList.length < 2)
         {
            GameInterface.facilitySector.btnSubway.enableButton();
            GameInterface.facilitySector.btnSubway.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         else
         {
            GameInterface.facilitySector.btnSubway.disableButton();
            GameInterface.facilitySector.btnSubway.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
         gameplay.boothCompletionPopularity = _loc3_.length / (BoothList.BOOTH_AVAILABLE.length + BoothList.FACILITY_LIST.length + 1) * 100;
         if(param1.type == BoothEvent.DESTROYED)
         {
            theRoot.playSound(SFXFirework);
         }
      }
      
      internal function initInterface() : void
      {
         var _loc1_:* = gameplay.janitorList.length + gameplay.electricianList.length + gameplay.securityList.length + gameplay.entertainerList.length;
         GameInterface.btnDetailStaff.amount.text = "" + _loc1_ + "";
         var _loc2_:* = gameplay.visitorList.length + gameplay.visitorVillainList.length;
         GameInterface.btnDetailVisitor.amount.text = "" + _loc2_ + "";
         var _loc3_:* = gameplay.boothList.length;
         GameInterface.btnDetailBooth.amount.text = "" + _loc3_ + "";
         GameInterface.miniMap.world = gameplay;
         GameInterface.visitorDetail.world = gameplay;
         GameInterface.staffDetail.world = gameplay;
         GameInterface.boothDetail.world = gameplay;
         GameInterface.upgradeSector.world = gameplay;
         GameInterface.cash = gameplay.cash;
         GameInterface.gameClock.hour = gameHour;
         GameInterface.gameClock.minute = gameMinute;
         GameInterface.popularityMeter.text = "" + Math.max(0,Math.min(100,Math.round(gameplay.popularity))) + "%";
         GameInterface.btnTransfer.enabled = theRoot.cityUnlocked.length > 1 && theRoot.numberCountryData() > 1 && theRoot.transferCountdown <= 0;
         if(GameInterface.btnTransfer.enabled)
         {
            GameInterface.btnTransfer.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         else
         {
            GameInterface.btnTransfer.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
         initBudget();
         addEventListener(ShopGameEvent.POPULARITY_UPDATE,updatePopularity);
         addEventListener(ShopGameEvent.PURCHASE_EXTRA_UPGRADE,extraUpgradeCheck);
         addEventListener(ShopGameEvent.CHANGE_DAY,changeDayCheck);
      }
      
      internal function changeDayCheck(param1:ShopGameEvent) : void
      {
         GameInterface.btnTransfer.enabled = theRoot.cityUnlocked.length > 1 && Boolean(theRoot.numberCountryData) && theRoot.transferCountdown <= 0;
         if(GameInterface.btnTransfer.enabled)
         {
            GameInterface.btnTransfer.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         else
         {
            GameInterface.btnTransfer.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
         GameInterface.dayPassedText.text = "Day " + theRoot.dayPass;
      }
      
      internal function initBudget() : void
      {
         var _loc3_:* = undefined;
         resetTextForBudget();
         addTextForBudget("Booths");
         var _loc1_:* = gameplay.lastBoothReport.concat();
         _loc1_.sortOn("boothName");
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.length)
         {
            addSpaceForBudget();
            _loc3_ = _loc1_[_loc2_];
            addBudgetList("  " + _loc3_.boothName,_loc3_.visit,_loc3_.revenue,-1);
            _loc2_++;
         }
         addSpaceForBudget();
         if(gameplay.lastHallIsExist)
         {
            addBudgetList("Hall report",gameplay.lastHallVisitorVisit,gameplay.lastHallRevenue,gameplay.lastHallEventCost);
            addSpaceForBudget();
         }
         if(gameplay.lastBuildBoothReport > 0)
         {
            addSpaceForBudget();
            addBudgetList("Build booths",-1,-1,gameplay.lastBuildBoothReport);
         }
         if(gameplay.lastBuildFacilityReport > 0)
         {
            addSpaceForBudget();
            addBudgetList("Build facilities",-1,-1,gameplay.lastBuildFacilityReport);
         }
         if(gameplay.lastUpgradeReport > 0)
         {
            addSpaceForBudget();
            addBudgetList("Upgrade report",-1,-1,gameplay.lastUpgradeReport);
         }
         if(gameplay.lastRentExpense > 0 || gameplay.lastElectricityExpense > 0 || gameplay.lastWaterExpense > 0 || gameplay.lastMaintenanceExpense > 0)
         {
            addSpaceForBudget();
            addBudgetList("Rent",-1,-1,gameplay.lastRentExpense);
            addSpaceForBudget();
            addBudgetList("Electricity",-1,-1,gameplay.lastElectricityExpense);
            addSpaceForBudget();
            addBudgetList("Water",-1,-1,gameplay.lastWaterExpense);
            addSpaceForBudget();
            addBudgetList("Maintenance",-1,-1,gameplay.lastMaintenanceExpense);
         }
         addSpaceForBudget();
         addSpaceForBudget();
         addBudgetList("Hire new staff",-1,-1,gameplay.lastHireReport);
         addSpaceForBudget();
         addTextForBudget("Staff\'s salaries");
         _loc2_ = 0;
         while(_loc2_ < gameplay.lastStaffReport.length)
         {
            _loc3_ = gameplay.lastStaffReport[_loc2_];
            addSpaceForBudget();
            addBudgetList("  " + _loc3_.staffType + (_loc3_.staffNumber > 1 ? _loc3_.multi : _loc3_.single) + "(" + _loc3_.staffNumber + ")",-1,-1,_loc3_.staffPaid);
            _loc2_++;
         }
         if(gameplay.lastExtraReport != 0)
         {
            addSpaceForBudget();
            addSpaceForBudget();
            addBudgetList("Extra upgrade",-1,-1,gameplay.lastExtraReport);
         }
         addSpaceForBudget();
         if(gameplay.lastTransferInReport > 0 || gameplay.lastTransferOutReport > 0)
         {
            addSpaceForBudget();
            addBudgetList("Transfer",-1,gameplay.lastTransferInReport,gameplay.lastTransferOutReport);
         }
         addSpaceForBudget();
         addBudgetList("Miscellaneous",-1,gameplay.lastMiscInReport,gameplay.lastMiscOutReport);
         GameInterface.budgetPage.descriptionList.text = descriptionText;
         GameInterface.budgetPage.visitorList.text = visitorText;
         GameInterface.budgetPage.incomeList.htmlText = incomeText;
         GameInterface.budgetPage.expenditureList.htmlText = expenditureText;
         GameInterface.budgetPage.profitList.htmlText = profitText;
         GameInterface.budgetPage.totalEarning.text = Utility.numberToMoney(totalProfit);
         gameplay.profit = totalProfit;
         if(totalProfit > 0)
         {
            GameInterface.budgetPage.totalEarning.textColor = 1543218;
            GameInterface.budgetPage.dolarSymbol.textColor = 1543218;
         }
         else
         {
            GameInterface.budgetPage.totalEarning.textColor = 16711680;
            GameInterface.budgetPage.dolarSymbol.textColor = 16711680;
         }
         GameInterface.budgetPage.checkSlideBar();
      }
      
      internal function updatePopularity(param1:ShopGameEvent) : void
      {
         GameInterface.popularityMeter.text = "" + Math.max(0,Math.min(100,Math.round(gameplay.popularity))) + "%";
      }
      
      internal function extraUpgradeCheck(param1:ShopGameEvent) : void
      {
         if(param1.speed == 3)
         {
            GameInterface.facilitySector.btnParkingLot.visible = true;
            if(runningMission != null && runningMission.note.toUpperCase() == "Build a parking lot (now it\'s free)".toUpperCase())
            {
               setFlashingOn(GameInterface.btnFacility);
               setFlashingOn(GameInterface.facilitySector.btnParkingLot);
            }
         }
         if(param1.speed == 4)
         {
            GameInterface.facilitySector.btnSubway.visible = true;
         }
      }
      
      internal function drawSky() : *
      {
         _skyColor = Color.interpolateColor(NIGHT_SKY_COLOR,DAY_SKY_COLOR,GameInterface.gameClock.daySymbol.alpha);
         bgContainer.graphics.clear();
         bgContainer.graphics.beginFill(_skyColor);
         bgContainer.graphics.drawRect(0,0,screenArea.width,screenArea.height);
         bgContainer.graphics.endFill();
      }
      
      internal function AlarmOnTriggered(param1:BoothEvent) : void
      {
         var _loc2_:* = param1.target;
         changeSound(BGMAlarm);
         if(!_loc2_.hitTestObject(screenArea))
         {
            GameInterface.activeCCTV(gameplay,_loc2_);
         }
      }
      
      internal function AlarmOnStopped(param1:ShopGameEvent) : void
      {
         changeSound(BGMNight);
      }
      
      internal function getSectorItemCommand(param1:SectorPanelEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = RelationList.BTN_CLASS_LIST.indexOf(Utility.getClass(param1.target));
         if(_loc2_ >= 0)
         {
            gameplay.createBuildSymbol(RelationList.BUILD_CLASS_LIST[_loc2_]);
            theRoot.tutorialEnd();
            buildContainer.addChild(gameplay.buildSymbol);
            stage.addEventListener(MouseEvent.CLICK,buildBuilding);
            stage.addEventListener(KeyboardEvent.KEY_UP,cancelBuildBuilding);
            buttonContainer.addChild(btnCancel);
            btnCancel.addEventListener(MouseEvent.CLICK,cancelBuildBuildingByMouse);
            if(param1.target is UI_ButtonEscalator)
            {
               stage.addEventListener(KeyboardEvent.KEY_DOWN,flipBooth);
               buttonContainer.addChild(btnReverse);
               btnReverse.addEventListener(MouseEvent.CLICK,flipBoothWithMouse);
            }
            GameInterface.deactiveAllDetailButton();
            GameInterface.hideDetail();
         }
         else
         {
            _loc3_ = RelationList.HIRE_BUTTON_LIST.indexOf(Utility.getClass(param1.target));
            if(_loc3_ >= 0)
            {
               gameplay.createHireSymbol(RelationList.HIRE_CLASS_LIST[_loc3_]);
               theRoot.tutorialEnd();
               buildContainer.addChild(gameplay.hireSymbol);
               stage.addEventListener(MouseEvent.CLICK,hireStaff);
               stage.addEventListener(KeyboardEvent.KEY_UP,cancelHireStaff);
               buttonContainer.addChild(btnCancel);
               btnCancel.addEventListener(MouseEvent.CLICK,cancelHireStaffByMouse);
               stage.addEventListener(KeyboardEvent.KEY_DOWN,flipBooth);
               buttonContainer.addChild(btnReverse);
               if(gameplay.hireSymbol is HireEntertainer)
               {
                  if(gameplay.gameHour >= DefaultSetting.HOUR_OPEN && gameplay.gameHour < 16)
                  {
                     workTimeSetting.setWorkTime("Day");
                  }
                  else if(gameplay.gameHour >= 16 && gameplay.gameHour < DefaultSetting.HOUR_CLOSE)
                  {
                     workTimeSetting.setWorkTime("Night");
                  }
                  else
                  {
                     workTimeSetting.setWorkTime("Day");
                  }
               }
               else if(gameplay.gameHour >= DefaultSetting.HOUR_OPEN && gameplay.gameHour < 19)
               {
                  workTimeSetting.setWorkTime("Day");
               }
               else if(gameplay.gameHour >= 19 || gameplay.gameHour < 5)
               {
                  workTimeSetting.setWorkTime("Night");
               }
               else
               {
                  workTimeSetting.setWorkTime("Day");
               }
               workTimeSetting.btnClose.addEventListener(MouseEvent.CLICK,cancelHireStaffByMouse);
               buttonContainer.addChild(workTimeSetting);
               btnReverse.addEventListener(MouseEvent.CLICK,flipBoothWithMouse);
               GameInterface.deactiveAllDetailButton();
               GameInterface.hideDetail();
            }
         }
      }
      
      public function addBuildSymbol(param1:MovieClip) : void
      {
         buildContainer.addChild(param1);
      }
      
      public function addSaveNote(param1:int) : void
      {
         var _loc2_:* = undefined;
         if(noticeContainer.getChildByName(saveNote.name) == null)
         {
            _loc2_ = "";
            if(param1 in theRoot.saveData)
            {
               _loc2_ = "GAME SAVED";
            }
            else
            {
               _loc2_ = "AUTO SAVE";
            }
            saveNote.text = _loc2_;
            saveNote.x = saveNotePosition.x;
            saveNote.y = saveNotePosition.y;
            saveNote.scaleX = 1;
            saveNote.alpha = 1;
            noticeContainer.addChild(saveNote);
            TweenLite.from(saveNote,1.4,{
               "x":theRoot.globalMask.width + 10,
               "ease":Linear.easeNone,
               "onComplete":TweenLite.to,
               "onCompleteParams":[saveNote,0.9,{
                  "scaleX":0.6,
                  "onComplete":TweenLite.to,
                  "onCompleteParams":[saveNote,0.9,{
                     "scaleX":1,
                     "ease":Elastic.easeOut,
                     "easeParams":[1,3],
                     "onComplete":TweenLite.to,
                     "onCompleteParams":[saveNote,0.5,{
                        "y":saveNotePosition.y - 50,
                        "alpha":0,
                        "onComplete":saveNote.parent.removeChild,
                        "onCompleteParams":[saveNote]
                     }]
                  }]
               }]
            });
         }
      }
      
      internal function flipBoothWithMouse(param1:MouseEvent) : void
      {
         if(gameplay.buildSymbol is BuildEscalator)
         {
            gameplay.buildSymbol.scaleX *= -1;
         }
         if(gameplay.hireSymbol != null)
         {
            gameplay.hireSymbol.scaleX *= -1;
         }
      }
      
      internal function flipBooth(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.TAB)
         {
            if(gameplay.buildSymbol is BuildEscalator)
            {
               gameplay.buildSymbol.scaleX *= -1;
            }
            if(gameplay.hireSymbol != null)
            {
               gameplay.hireSymbol.scaleX *= -1;
            }
         }
      }
      
      internal function cancelSectorItemCommand(param1:SectorPanelEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = RelationList.BTN_CLASS_LIST.indexOf(Utility.getClass(param1.target));
         if(_loc2_ >= 0)
         {
            gameplay.destroyBuildSymbol(RelationList.BUILD_CLASS_LIST[_loc2_]);
            stage.removeEventListener(KeyboardEvent.KEY_DOWN,flipBooth);
         }
         else
         {
            _loc3_ = RelationList.HIRE_BUTTON_LIST.indexOf(Utility.getClass(param1.target));
            if(_loc3_ >= 0)
            {
               gameplay.destroyHireSymbol(RelationList.HIRE_CLASS_LIST[_loc3_]);
            }
         }
      }
      
      public function mouseHitInterface() : Boolean
      {
         return GameInterface.hitTestPoint(stage.mouseX,stage.mouseY,true) || btnCancel.hitTestPoint(stage.mouseX,stage.mouseY,true) || btnReverse.hitTestPoint(stage.mouseX,stage.mouseY,true) || workTimeSetting.hitTestPoint(stage.mouseX,stage.mouseY,true) || tutorialPart.hitTestPoint(stage.mouseX,stage.mouseY,true) || tutorTextDelay > 0;
      }
      
      internal function buildBuilding(param1:MouseEvent) : void
      {
         if(!mouseHitInterface())
         {
            if(gameplay.buildProgress())
            {
               if(param1.shiftKey && !(gameplay.buildSymbol is BuildHall))
               {
                  if(!holdShift)
                  {
                     stage.addEventListener(KeyboardEvent.KEY_UP,ReleaseShiftKey);
                     holdShift = true;
                  }
               }
               else
               {
                  GameInterface.deactiveAllToggleButton();
                  GameInterface.btnSelect.isActive = true;
                  stage.removeEventListener(MouseEvent.CLICK,buildBuilding);
                  stage.removeEventListener(KeyboardEvent.KEY_DOWN,flipBooth);
               }
            }
         }
      }
      
      internal function hireStaff(param1:MouseEvent) : void
      {
         if(!mouseHitInterface())
         {
            skipConfirm = param1.shiftKey;
            if(gameplay.hireProgress())
            {
               if(param1.shiftKey)
               {
                  if(!holdShift)
                  {
                     stage.addEventListener(KeyboardEvent.KEY_UP,ReleaseShiftKey);
                     holdShift = true;
                  }
               }
               else
               {
                  GameInterface.deactiveAllToggleButton();
                  GameInterface.btnSelect.isActive = true;
                  stage.removeEventListener(MouseEvent.CLICK,hireStaff);
               }
            }
         }
      }
      
      internal function cancelBuildBuilding(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.ESCAPE)
         {
            GameInterface.deactiveAllToggleButton();
            GameInterface.btnSelect.isActive = true;
         }
      }
      
      internal function cancelHireStaff(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.ESCAPE)
         {
            GameInterface.deactiveAllToggleButton();
            GameInterface.btnSelect.isActive = true;
         }
      }
      
      internal function cancelBuildBuildingByMouse(param1:MouseEvent) : void
      {
         GameInterface.deactiveAllToggleButton();
         GameInterface.btnSelect.isActive = true;
      }
      
      internal function cancelHireStaffByMouse(param1:MouseEvent) : void
      {
         GameInterface.deactiveAllToggleButton();
         GameInterface.btnSelect.isActive = true;
      }
      
      internal function ReleaseShiftKey(param1:KeyboardEvent) : void
      {
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.SHIFT)
         {
            GameInterface.deactiveAllToggleButton();
            GameInterface.btnSelect.isActive = true;
            holdShift = false;
            stage.removeEventListener(KeyboardEvent.KEY_UP,ReleaseShiftKey);
         }
      }
      
      internal function BoothMenuAppear(param1:BoothEvent) : void
      {
         var target:* = undefined;
         var e:BoothEvent = param1;
         if(GameInterface.btnSelect.isActive)
         {
            if(infoClip != null && infoClip.parent != null)
            {
               infoClip.closeTable();
            }
            if(!(e.target is Hall))
            {
               GameInterface.deactiveAllDetailButton();
               GameInterface.hideDetail();
               target = e.target;
               if(!target.upgradeAble)
               {
                  addMenuDialog(UIUnupgradeablefacilityinformation,e.target);
               }
               else if(BoothList.BOOTH_AVAILABLE.indexOf(Utility.getClass(e.target)) >= 0)
               {
                  addMenuDialog(UIboothinformation,e.target);
               }
               else if(BoothList.FACILITY_LIST.indexOf(Utility.getClass(e.target)) >= 0)
               {
                  addMenuDialog(UIfacilityinformation,e.target);
               }
            }
            else
            {
               with(GameInterface)
               {
                  
                  deactiveAllDetailButton(btnDetailBooth);
                  if(getCurrentDetail() == null)
                  {
                     showDetail(btnDetailBooth);
                  }
                  else if(getCurrentDetail() != boothDetail)
                  {
                     hideDetail(btnDetailBooth);
                  }
                  btnDetailBooth.isActive = true;
                  boothDetail.category = 4;
                  boothDetail.readCategory();
               }
            }
         }
      }
      
      internal function VisitorMenuAppear(param1:VisitorEvent) : void
      {
         if(GameInterface.btnSelect.isActive)
         {
            if(infoClip != null && infoClip.parent != null)
            {
               infoClip.closeTable();
            }
            GameInterface.deactiveAllDetailButton();
            GameInterface.hideDetail();
            if(param1.target as Employee)
            {
               if(param1.target is CrewEntertainer)
               {
                  addMenuDialog(UIentertainerinformation,param1.target);
               }
               else
               {
                  addMenuDialog(UIemployeeinformation,param1.target);
               }
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_STAFF_DETAIL) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_STAFF_DETAIL);
               }
            }
            else
            {
               addMenuDialog(UIvisitorinformation,param1.target);
               if(theRoot.tutorialPass.indexOf(Tutorial.TUTOR_VISITOR_DETAIL) < 0)
               {
                  setNewTutor(Tutorial.TUTOR_VISITOR_DETAIL);
               }
            }
            gameplay.humanFocus = param1.target;
         }
      }
      
      internal function addMenuDialog(param1:Class, param2:Object) : *
      {
         var _loc3_:* = new param1();
         _loc3_.relation = param2;
         _loc3_.x = infoPos.x;
         _loc3_.y = infoPos.y;
         if(_loc3_.staffCheckBox)
         {
            _loc3_.staffCheckBox.isActive = confirmWhenHire;
            _loc3_.staffCheckBox.addEventListener(MouseEvent.CLICK,changeHireConfirm);
         }
         GameInterface.addChild(_loc3_);
         infoClip = _loc3_;
         infoClip.addEventListener(InformationTableEvent.ON_CLOSE,saveMenuPosition);
      }
      
      internal function changeHireConfirm(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         confirmWhenHire = _loc2_.isActive;
      }
      
      internal function detailShown(param1:ShopGameEvent) : void
      {
         if(infoClip != null && infoClip.parent != null)
         {
            infoClip.closeTable();
         }
      }
      
      internal function saveMenuPosition(param1:InformationTableEvent) : void
      {
         infoPos.x = param1.lastX;
         infoPos.y = param1.lastY;
         infoClip.removeEventListener(InformationTableEvent.ON_CLOSE,saveMenuPosition);
         if(infoClip.staffCheckBox)
         {
            infoClip.staffCheckBox.removeEventListener(MouseEvent.CLICK,changeHireConfirm);
         }
         gameplay.humanFocus = null;
      }
      
      internal function FixPosition(param1:ShopGameEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.removeEventListener(ShopGameEvent.POSITION_CHANGE,FixPosition);
         var _loc3_:* = _loc2_.localToGlobal(new Point(_loc2_.mostLeft,0)).x;
         var _loc4_:* = _loc2_.localToGlobal(new Point(_loc2_.mostRight,0)).x;
         if(_loc3_ > 0)
         {
            _loc2_.x = -_loc2_.mostLeft;
         }
         if(_loc4_ < screenArea.width)
         {
            _loc2_.x = -(_loc2_.mostRight - screenArea.width);
         }
         var _loc5_:* = _loc2_.localToGlobal(new Point(0,_loc2_.mostBottom)).y;
         if(_loc5_ < 412)
         {
            _loc2_.y = -(_loc2_.mostBottom - 412);
         }
         if(_loc2_.y > _loc2_.gameHeight)
         {
            _loc2_.y = _loc2_.gameHeight;
         }
         updateBackPosition();
         _loc2_.addEventListener(ShopGameEvent.POSITION_CHANGE,FixPosition);
      }
      
      internal function MouseDownEvent(param1:MouseEvent) : void
      {
         if(!mouseHitInterface())
         {
            if(GameInterface.btnDrag.isActive)
            {
               lastCoordinate = new Point(param1.stageX,param1.stageY);
               stage.addEventListener(MouseEvent.MOUSE_MOVE,ScrollScreen);
               stage.addEventListener(MouseEvent.MOUSE_UP,CancelScrollScreen);
            }
            else if(GameInterface.btnShop.isActive || GameInterface.btnFood.isActive || GameInterface.btnEntertainment.isActive || GameInterface.btnFacility.isActive || GameInterface.btnStaff.isActive || GameInterface.btnMailBox.isActive)
            {
               if(gameplay.buildSymbol == null && gameplay.hireSymbol == null)
               {
                  GameInterface.deactiveAllToggleButton();
                  GameInterface.btnSelect.isActive = true;
               }
            }
         }
      }
      
      internal function ScrollScreen(param1:MouseEvent) : void
      {
         var _loc2_:* = lastCoordinate.x - stage.mouseX;
         var _loc3_:* = lastCoordinate.y - stage.mouseY;
         gameplay.x -= _loc2_;
         gameplay.y -= _loc3_;
         lastCoordinate.x = stage.mouseX;
         lastCoordinate.y = stage.mouseY;
         gameplay.dispatchEvent(new ShopGameEvent(ShopGameEvent.SCROLL_WITH_MOUSE));
      }
      
      internal function CancelScrollScreen(param1:MouseEvent) : void
      {
         lastCoordinate = null;
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,ScrollScreen);
         stage.removeEventListener(MouseEvent.MOUSE_UP,CancelScrollScreen);
      }
      
      internal function btnDragOnActive(param1:ToggleButtonEvent) : void
      {
         mouseCursor = new DragCursor();
         mouseCursor.x = stage.mouseX;
         mouseCursor.y = stage.mouseY;
         mouseCursor.visible = !mouseHitInterface();
         if(mouseCursor.visible)
         {
            Mouse.hide();
         }
         else
         {
            Mouse.show();
         }
         mouseContainer.addChild(mouseCursor);
         stage.addEventListener(MouseEvent.MOUSE_MOVE,showDragCursor);
         GameInterface.btnDrag.addEventListener(ToggleButtonEvent.DEACTIVATE,btnDragOnDeactive);
         GameInterface.btnDrag.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,btnDragOnDeactive);
      }
      
      internal function btnDragOnDeactive(param1:ToggleButtonEvent) : void
      {
         Mouse.show();
         mouseContainer.removeChild(mouseCursor);
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,showDragCursor);
         GameInterface.btnDrag.removeEventListener(ToggleButtonEvent.DEACTIVATE,btnDragOnDeactive);
         GameInterface.btnDrag.removeEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,btnDragOnDeactive);
      }
      
      internal function showDragCursor(param1:MouseEvent) : void
      {
         mouseCursor.visible = !mouseHitInterface();
         if(mouseCursor.visible)
         {
            Mouse.hide();
         }
         else
         {
            Mouse.show();
         }
         mouseCursor.x = param1.stageX;
         mouseCursor.y = param1.stageY;
      }
      
      internal function UpdateSpeed(param1:ShopGameEvent) : void
      {
         gameplay.gameSpeed = param1.speed;
      }
      
      internal function btnWorldMapOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _environtment = theRoot.bgmEnvirontment;
            TweenLite.killTweensOf(theRoot);
            TweenLite.to(this,0.8,{
               "tint":16777215,
               "environtment":0,
               "onComplete":ReturnToWorldMap
            });
         }
      }
      
      internal function BoothCreated(param1:BoothEvent) : void
      {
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
         var _loc17_:* = undefined;
         var _loc18_:* = undefined;
         var _loc19_:* = undefined;
         var _loc20_:* = undefined;
         var _loc21_:* = undefined;
         var _loc22_:* = undefined;
         var _loc23_:* = undefined;
         var _loc24_:* = undefined;
         var _loc2_:* = param1.target;
         if(BoothList.BOOTH_AVAILABLE.indexOf(Utility.getClass(_loc2_)) >= 0)
         {
            gameplay.boothPopularity += 2;
         }
         else if(_loc2_ is FacilityParkingLot)
         {
            gameplay.boothPopularity += 5;
         }
         var _loc3_:* = FavoriteList.COUNTRY_LIST.indexOf(_country);
         if(_loc3_ in FavoriteList.COUNTRY_FAVORITE_LIST)
         {
            _loc4_ = FavoriteList.COUNTRY_FAVORITE_LIST[_loc3_].concat();
            while(_loc4_.indexOf(Utility.getClass(_loc2_)) >= 0)
            {
               gameplay.boothPopularity += 1.2;
               _loc4_.splice(_loc4_.indexOf(_loc2_),1);
            }
         }
         if(!(_loc2_ is FacilityEscalator))
         {
            _loc5_ = 0;
            _loc6_ = 2;
            if(_loc2_ is FacilityElevator)
            {
               _loc6_ = 4;
            }
            if(_loc2_.colArea != null)
            {
               _loc7_ = _loc2_.colArea;
            }
            else if(_loc2_ is Hall)
            {
               _loc7_ = _loc2_.hallColArea;
            }
            else if(_loc2_ is FacilityRestroom)
            {
               _loc7_ = _loc2_;
            }
            else
            {
               _loc7_ = _loc2_;
            }
            _loc8_ = new Array();
            _loc9_ = gameplay.boothList.concat(gameplay.atmList.concat(gameplay.restroomList));
            if(gameplay.hall != null)
            {
               _loc9_.push(gameplay.hall);
            }
            _loc10_ = 0;
            while(_loc10_ < _loc9_.length)
            {
               _loc11_ = _loc9_[_loc10_];
               if(_loc11_ != _loc2_)
               {
                  _loc12_ = _loc2_.x;
                  _loc13_ = _loc11_.x;
                  if(_loc11_.colArea != null)
                  {
                     _loc14_ = _loc11_.colArea;
                  }
                  else if(_loc11_ is Hall)
                  {
                     _loc14_ = _loc11_.hallColArea;
                  }
                  else if(_loc11_ is FacilityRestroom)
                  {
                     _loc14_ = _loc11_;
                  }
                  else
                  {
                     _loc14_ = null;
                  }
                  if(_loc2_.x < _loc11_.x)
                  {
                     _loc12_ += _loc7_.width / 2;
                     _loc13_ -= _loc14_.width / 2;
                  }
                  else
                  {
                     _loc12_ -= _loc7_.width / 2;
                     _loc13_ += _loc14_.width / 2;
                  }
                  if(Math.abs(_loc12_ - _loc13_) <= 84)
                  {
                     _loc15_ = false;
                     _loc15_ = _loc2_ is FacilityElevator ? _loc2_.canAccessFloor(_loc11_.onFloor) : _loc2_.onFloor == _loc11_.onFloor;
                     if(_loc15_)
                     {
                        _loc16_ = ComboList.getRelationOf(Utility.getClass(_loc2_),Utility.getClass(_loc11_));
                        if(_loc16_ != 0)
                        {
                           if(_loc12_ < _loc13_)
                           {
                              _loc17_ = _loc12_ + Math.abs(_loc12_ - _loc13_) / 2;
                           }
                           else
                           {
                              _loc17_ = _loc13_ + Math.abs(_loc12_ - _loc13_) / 2;
                           }
                           _loc8_.push({
                              "related":_loc11_,
                              "mod":_loc16_,
                              "pos":new Point(_loc17_,_loc11_.y - 36)
                           });
                        }
                        _loc5_++;
                     }
                  }
               }
               if(_loc5_ >= _loc6_)
               {
                  break;
               }
               _loc10_++;
            }
            if(_loc5_ < _loc6_)
            {
               _loc10_ = 0;
               while(_loc10_ < gameplay.elevatorList.length)
               {
                  _loc11_ = gameplay.elevatorList[_loc10_];
                  if(_loc11_ != _loc2_)
                  {
                     _loc12_ = _loc2_.x;
                     _loc13_ = _loc11_.x;
                     if(_loc2_.x < _loc11_.x)
                     {
                        _loc12_ += _loc7_.width / 2;
                        _loc13_ -= _loc11_.width / 2;
                     }
                     else
                     {
                        _loc12_ -= _loc7_.width / 2;
                        _loc13_ += _loc11_.width / 2;
                     }
                     if(Math.abs(_loc12_ - _loc13_) <= 84)
                     {
                        if(_loc2_ is FacilityElevator)
                        {
                           _loc18_ = 0;
                           while(_loc18_ < _loc2_.roomList.length)
                           {
                              _loc19_ = _loc2_.getRoomFloorIndex();
                              _loc20_ = _loc19_ == 0 ? null : gameplay.floorList[_loc19_ - 1];
                              if(_loc11_.canAccessFloor(_loc20_))
                              {
                                 _loc16_ = ComboList.getRelationOf(Utility.getClass(_loc2_),Utility.getClass(_loc11_));
                                 if(_loc16_ != 0)
                                 {
                                    if(_loc12_ < _loc13_)
                                    {
                                       _loc17_ = _loc12_ + Math.abs(_loc12_ - _loc13_) / 2;
                                    }
                                    else
                                    {
                                       _loc17_ = _loc13_ + Math.abs(_loc12_ - _loc13_) / 2;
                                    }
                                    _loc21_ = _loc20_ == null ? -72 / 2 : _loc20_.y - 72 / 2;
                                    _loc8_.push({
                                       "related":_loc11_,
                                       "mod":_loc16_,
                                       "pos":new Point(_loc17_,_loc21_)
                                    });
                                 }
                                 _loc5_++;
                              }
                              _loc18_++;
                           }
                        }
                        else if(_loc11_.canAccessFloor(_loc2_.onFloor))
                        {
                           _loc16_ = ComboList.getRelationOf(Utility.getClass(_loc2_),Utility.getClass(_loc11_));
                           if(_loc16_ != 0)
                           {
                              if(_loc12_ < _loc13_)
                              {
                                 _loc17_ = _loc12_ + Math.abs(_loc12_ - _loc13_) / 2;
                              }
                              else
                              {
                                 _loc17_ = _loc13_ + Math.abs(_loc12_ - _loc13_) / 2;
                              }
                              _loc8_.push({
                                 "related":_loc11_,
                                 "mod":_loc16_,
                                 "pos":new Point(_loc17_,_loc2_.y - 36)
                              });
                           }
                           _loc5_++;
                        }
                     }
                  }
                  if(_loc5_ >= _loc6_)
                  {
                     break;
                  }
                  _loc10_++;
               }
            }
            while(_loc8_.length > 0)
            {
               _loc22_ = _loc8_.shift();
               if(_loc22_.mod != 0)
               {
                  _loc23_ = _loc22_.mod > 0 ? new fxgoodrelation() : new fxbadrelation();
                  _loc23_.x = _loc22_.pos.x;
                  _loc23_.y = _loc22_.pos.y;
                  gameplay.containerBonus.addChild(_loc23_);
                  if(_loc22_.mod > 0)
                  {
                     dispatchEvent(new ShopGameEvent(ShopGameEvent.COMBO_FOUND));
                  }
                  _loc24_ = _loc23_.y - 50;
                  if(_loc22_.mod > 0)
                  {
                     TweenLite.to(_loc23_,0.8,{
                        "y":_loc24_,
                        "ease":Linear.easeNone,
                        "onComplete":TweenLite.to,
                        "onCompleteParams":[_loc23_,0.4,{
                           "y":_loc24_ - 25,
                           "alpha":0,
                           "ease":Linear.easeNone,
                           "onComplete":_loc23_.parent.removeChild,
                           "onCompleteParams":[_loc23_]
                        }]
                     });
                  }
                  else
                  {
                     TweenLite.from(_loc23_,0.4,{
                        "y":_loc24_,
                        "onComplete":TweenLite.to,
                        "onCompleteParams":[_loc23_,0.4,{
                           "delay":0.4,
                           "alpha":0,
                           "ease":Linear.easeNone,
                           "onComplete":_loc23_.parent.removeChild,
                           "onCompleteParams":[_loc23_]
                        }]
                     });
                  }
               }
               gameplay.boothPopularity += _loc22_.mod * 0.8;
            }
         }
      }
      
      internal function BoothDestroyed(param1:BoothEvent) : void
      {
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
         var _loc17_:* = undefined;
         var _loc18_:* = undefined;
         var _loc19_:* = undefined;
         var _loc20_:* = undefined;
         var _loc2_:* = param1.target;
         if(BoothList.BOOTH_AVAILABLE.indexOf(Utility.getClass(_loc2_)) >= 0)
         {
            gameplay.boothPopularity -= 2;
         }
         else if(_loc2_ is FacilityParkingLot)
         {
            gameplay.boothPopularity -= 5;
         }
         var _loc3_:* = FavoriteList.COUNTRY_LIST.indexOf(_country);
         if(_loc3_ in FavoriteList.COUNTRY_FAVORITE_LIST)
         {
            _loc4_ = FavoriteList.COUNTRY_FAVORITE_LIST[_loc3_].concat();
            while(_loc4_.indexOf(Utility.getClass(_loc2_)) >= 0)
            {
               gameplay.boothPopularity -= 1.2;
               _loc4_.splice(_loc4_.indexOf(_loc2_),1);
            }
         }
         if(!(_loc2_ is FacilityEscalator))
         {
            _loc5_ = 0;
            _loc6_ = 2;
            if(_loc2_ is FacilityElevator)
            {
               _loc6_ = _loc2_.roomList.length * 2;
            }
            if(_loc2_.colArea != null)
            {
               _loc7_ = _loc2_.colArea;
            }
            else if(_loc2_ is Hall)
            {
               _loc7_ = _loc2_.hallColArea;
            }
            else if(_loc2_ is FacilityRestroom)
            {
               _loc7_ = _loc2_;
            }
            else
            {
               _loc7_ = _loc2_;
            }
            _loc8_ = new Array();
            _loc9_ = gameplay.boothList.concat(gameplay.atmList.concat(gameplay.restroomList));
            if(gameplay.hall != null)
            {
               _loc9_.push(gameplay.hall);
            }
            _loc10_ = 0;
            while(_loc10_ < _loc9_.length)
            {
               _loc11_ = _loc9_[_loc10_];
               if(_loc11_ != _loc2_)
               {
                  _loc12_ = _loc2_.x;
                  _loc13_ = _loc11_.x;
                  if(_loc11_.colArea != null)
                  {
                     _loc14_ = _loc11_.colArea;
                  }
                  else if(_loc11_ is Hall)
                  {
                     _loc14_ = _loc11_.hallColArea;
                  }
                  else if(_loc11_ is FacilityRestroom)
                  {
                     _loc14_ = _loc11_;
                  }
                  else
                  {
                     _loc14_ = null;
                  }
                  if(_loc2_.x < _loc11_.x)
                  {
                     _loc12_ += _loc7_.width / 2;
                     _loc13_ -= _loc14_.width / 2;
                  }
                  else
                  {
                     _loc12_ -= _loc7_.width / 2;
                     _loc13_ += _loc14_.width / 2;
                  }
                  if(Math.abs(_loc12_ - _loc13_) <= 84)
                  {
                     _loc15_ = false;
                     _loc15_ = _loc2_ is FacilityElevator ? _loc2_.canAccessFloor(_loc11_.onFloor) : _loc2_.onFloor == _loc11_.onFloor;
                     if(_loc15_)
                     {
                        _loc16_ = ComboList.getRelationOf(Utility.getClass(_loc2_),Utility.getClass(_loc11_));
                        if(_loc16_ != 0)
                        {
                           _loc8_.push({
                              "related":_loc11_,
                              "mod":_loc16_
                           });
                        }
                        _loc5_++;
                     }
                  }
               }
               if(_loc5_ >= _loc6_)
               {
                  break;
               }
               _loc10_++;
            }
            if(_loc5_ < _loc6_)
            {
               _loc10_ = 0;
               while(_loc10_ < gameplay.elevatorList.length)
               {
                  _loc11_ = gameplay.elevatorList[_loc10_];
                  if(_loc11_ != _loc2_)
                  {
                     _loc12_ = _loc2_.x;
                     _loc13_ = _loc11_.x;
                     if(_loc2_.x < _loc11_.x)
                     {
                        _loc12_ += _loc7_.width / 2;
                        _loc13_ -= _loc11_.width / 2;
                     }
                     else
                     {
                        _loc12_ -= _loc7_.width / 2;
                        _loc13_ += _loc11_.width / 2;
                     }
                     if(Math.abs(_loc12_ - _loc13_) <= 84)
                     {
                        if(_loc2_ is FacilityElevator)
                        {
                           _loc17_ = 0;
                           while(_loc17_ < _loc2_.roomList.length)
                           {
                              _loc18_ = _loc2_.getRoomFloorIndex;
                              _loc19_ = _loc18_ == 0 ? null : gameplay.floorList[_loc18_ - 1];
                              if(_loc11_.canAccessFloor(_loc19_))
                              {
                                 _loc16_ = ComboList.getRelationOf(Utility.getClass(_loc2_),Utility.getClass(_loc11_));
                                 if(_loc16_ != 0)
                                 {
                                    _loc8_.push({
                                       "related":_loc11_,
                                       "mod":_loc16_
                                    });
                                 }
                                 _loc5_++;
                              }
                              _loc17_++;
                           }
                        }
                        else if(_loc11_.canAccessFloor(_loc2_.onFloor))
                        {
                           _loc16_ = ComboList.getRelationOf(Utility.getClass(_loc2_),Utility.getClass(_loc11_));
                           if(_loc16_ != 0)
                           {
                              _loc8_.push({
                                 "related":_loc11_,
                                 "mod":_loc16_
                              });
                           }
                           _loc5_++;
                        }
                     }
                  }
                  if(_loc5_ >= _loc6_)
                  {
                     break;
                  }
                  _loc10_++;
               }
            }
            while(_loc8_.length > 0)
            {
               _loc20_ = _loc8_.shift();
               gameplay.boothPopularity -= _loc20_.mod * 0.8;
            }
         }
      }
      
      public function ReturnToWorldMap() : void
      {
         var _loc1_:* = undefined;
         theRoot.resetBGM();
         theRoot.bgmChannel.removeEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
         gameplay.missionActive = getCurrentMission();
         while(tutorNextTarget.length > 0 && tutorNextType.length > 0)
         {
            removeGotoNextTutorialListener();
         }
         if(theRoot.tutorialActive != "")
         {
            _loc1_ = theRoot.tutorialPass.indexOf(theRoot.tutorialActive);
            if(_loc1_ in theRoot.tutorialPass)
            {
               theRoot.tutorialPass.splice(_loc1_,1);
            }
         }
         theRoot.tutorialDelay = 0;
         tutorReq = null;
         theRoot.lastCountryName = _country;
         theRoot.lastGameplay = gameplay;
         theRoot.countryData[_country] = {
            "gameplay":gameplay,
            "updated":false,
            "numberVisitor":gameplay.visitorList.length,
            "numberVillain":gameplay.visitorVillainList.length,
            "numberBandit":gameplay.banditList.length,
            "averageMood":gameplay.countAverageMood()
         };
         dispatchEvent(new ShopCommandEvent(ShopCommandEvent.CALL_COMMAND,ShopCommandEvent.RETURN_TO_WORLD_MAP));
      }
      
      public function ReturnToMainMenu() : void
      {
         theRoot.resetBGM();
         theRoot.bgmChannel.removeEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
         dispatchEvent(new ShopCommandEvent(ShopCommandEvent.CALL_COMMAND,ShopCommandEvent.RETURN_TO_MAIN_MENU));
      }
      
      public function set country(param1:String) : void
      {
         _country = param1;
         GameInterface.flagSymbol.gotoAndStop(_country);
      }
      
      public function get country() : String
      {
         return _country;
      }
      
      public function addCash(param1:Number, param2:Point = null, param3:Boolean = true) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:Point = null;
         if(param1 != 0)
         {
            _loc4_ = new CashSymbol();
            if(param1 >= 0)
            {
               _loc4_.cashText.textColor = 65074;
            }
            else
            {
               _loc4_.cashText.textColor = 16711680;
            }
            if(param2 != null)
            {
               _loc5_ = new Point();
               _loc5_.x = GameInterface.currentCashShown.x + GameInterface.currentCashShown.width / 2;
               _loc5_.y = GameInterface.currentCashShown.y;
            }
            else
            {
               _loc5_ = param2;
            }
            if(param2 != null || param1 > 0)
            {
               _loc4_.cashText.autoSize = TextFieldAutoSize.CENTER;
               _loc4_.cashText.text = "$" + Utility.numberToMoney(param1);
               _loc4_.x = _loc5_.x;
               _loc4_.y = _loc5_.y;
               GameInterface.addChild(_loc4_);
               TweenLite.to(_loc4_,1,{
                  "y":_loc5_.y - 50,
                  "onComplete":gameplay.fadeClip,
                  "onCompleteParams":[_loc4_,0.5,0.5],
                  "ease":Strong.easeOut
               });
            }
            gameplay.cash += param1;
            if(param1 < 0 && param3)
            {
               gameplay.cashSpent += Math.abs(param1);
            }
            theRoot.playSound(SFXCashUpdate);
         }
      }
      
      public function addNotification(param1:String) : void
      {
         var _loc2_:* = new UI_Notification();
         _loc2_.notice.notificationText.text = param1;
         _loc2_.x = NOTIFICATION_X;
         _loc2_.y = NOTIFICATION_Y + _loc2_.height;
         noticeContainer.addChildAt(_loc2_,0);
         _loc2_.addEventListener(Event.REMOVED_FROM_STAGE,notificationRemoved);
         notificationList.unshift(_loc2_);
         TweenLite.to(_loc2_,0.5,{
            "y":NOTIFICATION_Y,
            "onUpdate":correctNotificationPosition
         });
         if(param1 == Notice.NOT_ENOUGH_CASH)
         {
            GameInterface.blinkCashText();
         }
         theRoot.playSound(SFXNotification);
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
      
      public function get boothAvailable() : Array
      {
         return _boothAvailable;
      }
      
      public function set runningMission(param1:Object) : void
      {
         _runningMission = param1;
      }
      
      public function get runningMission() : Object
      {
         return _runningMission;
      }
      
      public function set environtment(param1:Number) : void
      {
         _environtment = param1;
         theRoot.bgmEnvirontment = _environtment;
         theRoot.correctSoundChannel();
      }
      
      public function get environtment() : Number
      {
         return _environtment;
      }
      
      public function set backContainer(param1:MovieClip) : void
      {
         _backContainer = param1;
      }
      
      public function get backContainer() : MovieClip
      {
         return _backContainer;
      }
      
      public function set landmark(param1:MovieClip) : void
      {
         _landmark = param1;
      }
      
      public function get landmark() : MovieClip
      {
         return _landmark;
      }
      
      public function get skyColor() : uint
      {
         return _skyColor;
      }
      
      public function get missionIsSuccess() : Boolean
      {
         return _missionIsSuccess;
      }
      
      public function getRunningMission() : Object
      {
         return runningMission;
      }
   }
}
