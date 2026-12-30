package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.net.*;
   import flash.ui.*;
   import greensock.TweenLite;
   import greensock.easing.*;
   import greensock.plugins.*;
   
   public class UI_MainMenu extends MovieClip
   {
      
      public var drawArea:MovieClip;
      
      public var btnCredit:SimpleButton;
      
      public var btnShopEmpire1:SimpleButton;
      
      public var muteButton:MainMenuMuteButton;
      
      public var btnLoadGame:SimpleButton;
      
      public var btnMoreGames:SimpleButton;
      
      public var btnNewGame:SimpleButton;
      
      public var optionTable:UI_OptionInGame;
      
      public var addGameLogo:SimpleButton;
      
      public var lgLogo:SimpleButton;
      
      public var gamesfreeLogo:SimpleButton;
      
      public var CreditPage:MovieClip;
      
      public var loadGameTable:MovieClip;
      
      public var btnPlay:SimpleButton;
      
      public var btnOption:SimpleButton;
      
      public var btnBack:SimpleButton;
      
      internal const BACK_TO_HEADER:* = 0;
      
      internal const GO_TO_PLAY_GAME:* = 1;
      
      internal const GO_TO_NEW_GAME:* = 2;
      
      internal const GO_TO_LOAD_GAME:* = 3;
      
      internal const GO_TO_OPTION:* = 4;
      
      internal const GO_TO_CREDIT:* = 5;
      
      internal const PLAY_GAME:* = 6;
      
      internal var buttonList:Array = new Array();
      
      internal var buttonExecute:int;
      
      internal var alreadyEnter:Boolean;
      
      internal var loadTablePosition:Point;
      
      internal var optionPosition:Point;
      
      public var theRoot:*;
      
      internal var _environtment:Number;
      
      public function UI_MainMenu()
      {
         super();
         var _loc1_:* = root;
         theRoot = _loc1_.mainProgram;
         this.addEventListener(Event.ENTER_FRAME,CheckLabel);
         stop();
         TweenPlugin.activate([TintPlugin]);
         TweenLite.from(this,0.5,{
            "tint":16777215,
            "onComplete":finishFlashing
         });
         buttonList = [];
         buttonExecute = 0;
         alreadyEnter = false;
         addEventListener(ShopGameEvent.BEGIN_LOAD_GAME,beginLoadGame);
      }
      
      internal function startBGM() : void
      {
         environtment = 1;
         var _loc1_:* = BGMList.getMusicAt("Main Menu",true);
         if(_loc1_ != null)
         {
            theRoot.bgm = new _loc1_();
         }
         theRoot.playBGM();
         theRoot.bgmChannel.addEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
      }
      
      internal function bgmCompleteCheck(param1:Event) : void
      {
         var _loc2_:* = undefined;
         if(BGMList.compareBGM(Utility.getClass(theRoot.bgm),"Main Menu"))
         {
            _loc2_ = BGMList.getMusicAt("Main Menu");
            if(_loc2_ != null)
            {
               theRoot.bgm = new _loc2_();
            }
         }
         theRoot.bgmChannel = theRoot.bgm.play(0,0,theRoot.bgmTransform);
         theRoot.bgmChannel.addEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
      }
      
      internal function finishFlashing() : void
      {
         play();
         startBGM();
      }
      
      internal function CheckLabel(param1:Event) : void
      {
         if(this.currentLabel == "Page1")
         {
            insertMainPageButtonToList();
            this.stop();
            this.removeEventListener(Event.ENTER_FRAME,CheckLabel);
            this.addEventListener(ShopFrameEvent.ENTER_SOME_FRAME,CheckFrame);
         }
      }
      
      internal function insertMainPageButtonToList() : void
      {
         if(insertToButtonList(btnPlay))
         {
            btnPlay.addEventListener(MouseEvent.CLICK,btnPlayOnClick);
         }
         if(insertToButtonList(btnOption))
         {
            btnOption.addEventListener(MouseEvent.CLICK,btnOptionOnClick);
         }
         if(insertToButtonList(btnCredit))
         {
            btnCredit.addEventListener(MouseEvent.CLICK,btnCreditOnClick);
         }
         if(insertToButtonList(btnShopEmpire1))
         {
            btnShopEmpire1.addEventListener(MouseEvent.CLICK,btnShopEmpire1OnClick);
         }
         if(insertToButtonList(btnMoreGames))
         {
            btnMoreGames.addEventListener(MouseEvent.CLICK,btnMoreGamesOnClick);
         }
      }
      
      internal function insertNewGameButtonToList() : void
      {
         if(insertToButtonList(btnNewGame))
         {
            btnNewGame.addEventListener(MouseEvent.CLICK,btnNewGameOnClick);
         }
         if(insertToButtonList(btnLoadGame))
         {
            btnLoadGame.addEventListener(MouseEvent.CLICK,btnLoadGameOnClick);
         }
         if(insertToButtonList(btnBack))
         {
            btnBack.addEventListener(MouseEvent.CLICK,btnBackOnClick);
         }
      }
      
      internal function setListenerOnLogo(param1:Object) : void
      {
         param1.addEventListener(MouseEvent.CLICK,linkTo);
      }
      
      internal function linkTo(param1:MouseEvent) : void
      {
         var _loc3_:URLRequest = null;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_ == gamesfreeLogo)
         {
            theRoot.linkToGamesfree(param1);
         }
         else if(_loc2_ == lgLogo)
         {
            theRoot.linkToLG(param1);
         }
         else if(_loc2_ == addGameLogo)
         {
            _loc3_ = new URLRequest("http://www.gamesfree.com/games/exclusive.html");
            navigateToURL(_loc3_,"_blank");
         }
      }
      
      internal function setMute(param1:ToggleButtonEvent) : void
      {
         theRoot.bgmVolume = 0;
         theRoot.sfxVolume = 0;
         if(optionTable != null)
         {
            optionTable.bgmSlider.setPosition(theRoot.bgmVolume);
            optionTable.sfxSlider.setPosition(theRoot.sfxVolume);
            optionTable.currentVolume = theRoot.bgmVolume;
            optionTable.currentSFXVolume = theRoot.sfxVolume;
         }
         theRoot.bgmChannel.soundTransform = theRoot.bgmTransform;
         theRoot.sfxChannel.soundTransform = theRoot.sfxTransform;
      }
      
      internal function setUnmute(param1:ToggleButtonEvent) : void
      {
         theRoot.bgmVolume = DefaultSetting.VOLUME;
         theRoot.sfxVolume = DefaultSetting.VOLUME;
         if(optionTable != null)
         {
            optionTable.bgmSlider.setPosition(theRoot.bgmVolume);
            optionTable.sfxSlider.setPosition(theRoot.sfxVolume);
            optionTable.currentVolume = theRoot.bgmVolume;
            optionTable.currentSFXVolume = theRoot.sfxVolume;
         }
         theRoot.bgmChannel.soundTransform = theRoot.bgmTransform;
         theRoot.sfxChannel.soundTransform = theRoot.sfxTransform;
      }
      
      internal function CheckFrame(param1:ShopFrameEvent) : void
      {
         if(param1.frameLabel == "Page1")
         {
            if(alreadyEnter)
            {
               insertMainPageButtonToList();
               appearButtonList();
            }
            else
            {
               muteButton.isActive = theRoot.bgmVolume <= 0 && theRoot.sfxVolume <= 0;
               muteButton.addEventListener(ToggleButtonEvent.ACTIVATE,setMute);
               muteButton.addEventListener(ToggleButtonEvent.DEACTIVATE,setUnmute);
               TweenLite.from(gamesfreeLogo,0.4,{
                  "scaleX":0,
                  "scaleY":0,
                  "alpha":0,
                  "ease":Back.easeIn,
                  "easeParams":[3],
                  "onComplete":setListenerOnLogo,
                  "onCompleteParams":[gamesfreeLogo]
               });
               TweenLite.from(lgLogo,0.2,{
                  "visible":false,
                  "onComplete":setListenerOnLogo,
                  "onCompleteParams":[lgLogo]
               });
               TweenLite.from(addGameLogo,0.3,{
                  "visible":false,
                  "onComplete":setListenerOnLogo,
                  "onCompleteParams":[addGameLogo]
               });
               alreadyEnter = true;
            }
         }
         else if(param1.frameLabel == "Page2")
         {
            loadGameTable.visible = false;
            loadTablePosition = new Point(loadGameTable.x,loadGameTable.y);
            btnLoadGame.enabled = theRoot.dataIsExist();
            if(btnLoadGame.enabled)
            {
               btnLoadGame.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
            }
            else
            {
               btnLoadGame.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
            }
            insertNewGameButtonToList();
            appearButtonList();
         }
         else if(param1.frameLabel == "Page3")
         {
            optionTable.addEventListener(Event.REMOVED_FROM_STAGE,ClosingOptionPage);
            TweenLite.from(optionTable,6 / 24,{
               "scaleX":0,
               "scaleY":0,
               "alpha":0
            });
         }
         else if(param1.frameLabel == "Page4")
         {
            CreditPage.btnClose.addEventListener(MouseEvent.CLICK,ClosingCreditPage);
         }
      }
      
      internal function insertToButtonList(param1:DisplayObject) : Boolean
      {
         var _loc2_:* = false;
         if(buttonList.indexOf(param1) < 0)
         {
            buttonList.push(param1);
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      internal function btnPlayOnClick(param1:MouseEvent) : void
      {
         buttonExecute = GO_TO_PLAY_GAME;
         removeButtonList();
         removeMainPageButtonListener();
      }
      
      internal function btnOptionOnClick(param1:MouseEvent) : void
      {
         buttonExecute = GO_TO_OPTION;
         removeButtonList();
         removeMainPageButtonListener();
      }
      
      internal function btnCreditOnClick(param1:MouseEvent) : void
      {
         buttonExecute = GO_TO_CREDIT;
         removeButtonList();
         removeMainPageButtonListener();
      }
      
      internal function btnShopEmpire1OnClick(param1:MouseEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.gamesfree.com/game/shop_empire.html");
         navigateToURL(_loc2_,"_blank");
      }
      
      internal function btnMoreGamesOnClick(param1:MouseEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.gamesfree.com");
         navigateToURL(_loc2_,"_blank");
      }
      
      internal function removeMainPageButtonListener() : void
      {
         btnPlay.removeEventListener(MouseEvent.CLICK,btnPlayOnClick);
         btnOption.addEventListener(MouseEvent.CLICK,btnOptionOnClick);
         btnCredit.addEventListener(MouseEvent.CLICK,btnCreditOnClick);
      }
      
      internal function btnNewGameOnClick(param1:MouseEvent) : void
      {
         buttonExecute = GO_TO_NEW_GAME;
         var _loc2_:* = new UI_BarInputDialog();
         _loc2_.x = drawArea.width / 2;
         _loc2_.y = drawArea.height / 2;
         this.addChild(_loc2_);
         TweenLite.from(_loc2_,6 / 24,{
            "alpha":0,
            "scaleX":0,
            "scaleY":0,
            "onComplete":InputDialogAddListener,
            "onCompleteParams":[_loc2_]
         });
         var _loc3_:* = 0;
         while(_loc3_ < buttonList.length)
         {
            buttonList[_loc3_].mouseEnabled = false;
            TweenLite.to(buttonList[_loc3_],4 / 24,{
               "alpha":0,
               "delay":(_loc3_ + 2) * (2 / 24)
            });
            _loc3_++;
         }
      }
      
      internal function btnLoadGameOnClick(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            buttonExecute = GO_TO_LOAD_GAME;
            loadGameTable.visible = true;
            loadGameTable.x = loadTablePosition.x;
            loadGameTable.y = loadTablePosition.y;
            loadGameTable.scaleX = 1;
            loadGameTable.scaleY = 1;
            loadGameTable.alpha = 1;
            TweenLite.from(loadGameTable,6 / 24,{
               "x":_loc2_.x + _loc2_.width / 2,
               "y":_loc2_.y,
               "alpha":0,
               "scaleX":0,
               "scaleY":0,
               "onComplete":loadGameTable.btnClose.addEventListener,
               "onCompleteParams":[MouseEvent.CLICK,cancelLoadGame]
            });
            _loc3_ = 0;
            while(_loc3_ < buttonList.length)
            {
               buttonList[_loc3_].mouseEnabled = false;
               TweenLite.to(buttonList[_loc3_],4 / 24,{
                  "alpha":0,
                  "delay":(_loc3_ + 2) * (2 / 24)
               });
               _loc3_++;
            }
         }
      }
      
      internal function cancelLoadGame(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = loadGameTable;
         TweenLite.to(_loc3_,6 / 24,{
            "x":btnLoadGame.x + btnLoadGame.width / 2,
            "y":btnLoadGame.y,
            "autoAlpha":0,
            "scaleX":0,
            "scaleY":0
         });
         var _loc4_:* = 0;
         while(_loc4_ < buttonList.length)
         {
            TweenLite.to(buttonList[_loc4_],4 / 24,{
               "alpha":1,
               "delay":(_loc4_ + 2) * (2 / 24),
               "onComplete":enabledButton,
               "onCompleteParams":[buttonList[_loc4_]]
            });
            _loc4_++;
         }
         _loc2_.removeEventListener(MouseEvent.CLICK,cancelLoadGame);
      }
      
      internal function InputDialogAddListener(param1:DisplayObject) : void
      {
         var _loc2_:* = param1;
         _loc2_.btnOK.addEventListener(MouseEvent.CLICK,BeginGame);
         _loc2_.btnCancel.addEventListener(MouseEvent.CLICK,CancelGame);
         stage.addEventListener(KeyboardEvent.KEY_UP,confirmName);
      }
      
      internal function confirmName(param1:KeyboardEvent) : void
      {
         var _loc2_:* = undefined;
         if(theRoot != null && theRoot.playerName.length > 0)
         {
            _loc2_ = param1.keyCode;
            if(_loc2_ == Keyboard.ENTER)
            {
               _environtment = 1;
               TweenLite.to(this,0.8,{
                  "tint":16777215,
                  "environtment":0,
                  "onComplete":StartGame
               });
               stage.removeEventListener(KeyboardEvent.KEY_UP,confirmName);
            }
         }
      }
      
      internal function BeginGame(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _environtment = 1;
            TweenLite.to(this,0.8,{
               "tint":16777215,
               "environtment":0,
               "onComplete":StartGame
            });
            stage.removeEventListener(KeyboardEvent.KEY_UP,confirmName);
         }
      }
      
      internal function beginLoadGame(param1:ShopGameEvent) : void
      {
         _environtment = 1;
         TweenLite.to(this,0.8,{
            "tint":16777215,
            "environtment":0,
            "onComplete":StartGame,
            "onCompleteParams":[true]
         });
      }
      
      public function StartGame(param1:Boolean = false) : void
      {
         theRoot.resetBGM();
         theRoot.bgmChannel.removeEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
         if(param1)
         {
            dispatchEvent(new ShopGameEvent(ShopGameEvent.BEGIN_GAME,ShopGameEvent.LOAD_GAME));
         }
         else
         {
            dispatchEvent(new ShopGameEvent(ShopGameEvent.BEGIN_GAME,ShopGameEvent.NEW_GAME));
         }
      }
      
      internal function CancelGame(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = _loc2_.parent;
         TweenLite.to(_loc3_,6 / 24,{
            "alpha":0,
            "scaleX":0,
            "scaleY":0,
            "onComplete":RemoveDialogFromMenu,
            "onCompleteParams":[_loc3_]
         });
         var _loc4_:* = 0;
         while(_loc4_ < buttonList.length)
         {
            TweenLite.to(buttonList[_loc4_],4 / 24,{
               "alpha":1,
               "delay":(_loc4_ + 2) * (2 / 24),
               "onComplete":enabledButton,
               "onCompleteParams":[buttonList[_loc4_]]
            });
            _loc4_++;
         }
         _loc2_.removeEventListener(MouseEvent.CLICK,CancelGame);
         stage.removeEventListener(KeyboardEvent.KEY_UP,confirmName);
      }
      
      internal function RemoveDialogFromMenu(param1:DisplayObject) : void
      {
         param1.parent.removeChild(param1);
      }
      
      internal function btnBackOnClick(param1:MouseEvent) : void
      {
         buttonExecute = BACK_TO_HEADER;
         removeButtonList();
         removeNewGameButtonListener();
      }
      
      internal function ClosingCreditPage(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         buttonExecute = BACK_TO_HEADER;
         TweenLite.to(CreditPage,0.5,{
            "alpha":0,
            "scaleX":0,
            "scaleY":0,
            "onComplete":Execution
         });
         _loc2_.removeEventListener(MouseEvent.CLICK,ClosingCreditPage);
      }
      
      internal function ClosingOptionPage(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         buttonExecute = BACK_TO_HEADER;
         Execution();
         _loc2_.removeEventListener(Event.REMOVED_FROM_STAGE,ClosingOptionPage);
      }
      
      internal function removeNewGameButtonListener() : void
      {
         btnNewGame.removeEventListener(MouseEvent.CLICK,btnNewGameOnClick);
         btnBack.removeEventListener(MouseEvent.CLICK,btnBackOnClick);
      }
      
      internal function appearButtonList() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < buttonList.length)
         {
            buttonList[_loc1_].mouseEnabled = true;
            buttonList[_loc1_].tabEnabled = false;
            TweenLite.from(buttonList[_loc1_],4 / 24,{
               "alpha":0,
               "delay":_loc1_ * (2 / 24),
               "onStart":theRoot.playSound,
               "onStartParams":[SFXButtonAppear]
            });
            _loc1_++;
         }
      }
      
      internal function removeButtonList() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < buttonList.length)
         {
            buttonList[_loc1_].mouseEnabled = false;
            TweenLite.to(buttonList[_loc1_],4 / 24,{
               "alpha":0,
               "delay":_loc1_ * (2 / 24),
               "onComplete":RemoveButtonFromList,
               "onCompleteParams":[buttonList[_loc1_]]
            });
            _loc1_++;
         }
      }
      
      internal function RemoveButtonFromList(param1:DisplayObject) : void
      {
         var _loc2_:* = buttonList.indexOf(param1);
         if(_loc2_ >= 0)
         {
            buttonList.splice(_loc2_,1);
         }
         if(buttonList.length <= 0)
         {
            Execution();
         }
      }
      
      internal function Execution() : void
      {
         switch(buttonExecute)
         {
            case BACK_TO_HEADER:
               gotoAndStop("Page1");
               break;
            case GO_TO_PLAY_GAME:
               gotoAndStop("Page2");
               break;
            case GO_TO_OPTION:
               gotoAndStop("Page3");
               break;
            case GO_TO_CREDIT:
               gotoAndStop("Page4");
         }
      }
      
      internal function enabledButton(param1:DisplayObject) : *
      {
         var _loc2_:* = param1;
         _loc2_.mouseEnabled = true;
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
   }
}

