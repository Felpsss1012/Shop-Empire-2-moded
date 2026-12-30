package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.TextField;
   import greensock.TweenLite;
   import greensock.easing.*;
   import greensock.plugins.*;
   
   public class UI_WorldMap extends MovieClip
   {
      
      public var visitorText:TextField;
      
      public var boothText:TextField;
      
      public var btnRusia:SimpleButton;
      
      public var flagSymbol:MovieClip;
      
      public var LandmarkPosition:MovieClip;
      
      public var countryName:TextField;
      
      public var soundControl:MovieClip;
      
      public var btnIndia:SimpleButton;
      
      public var popularityText:TextField;
      
      public var btnBritain:SimpleButton;
      
      public var visitorHeader:TextField;
      
      public var employeeText:TextField;
      
      public var cashHeader:TextField;
      
      public var employeeHeader:TextField;
      
      public var boothHeader:TextField;
      
      public var profitText:TextField;
      
      public var profitHeader:TextField;
      
      public var linkCatcher:MovieClip;
      
      public var btnItaly:SimpleButton;
      
      public var popularityHeader:TextField;
      
      public var WorldMapBG:MovieClip;
      
      public var btnGamesfree:SimpleButton;
      
      public var cashText:TextField;
      
      public var blackScreen:MovieClip;
      
      public var btnArabian:SimpleButton;
      
      public var btnBack:SimpleButton;
      
      internal var _selected:String;
      
      internal var _currentLandmark:MovieClip;
      
      internal var buttonList:Array;
      
      internal var _cityUnlocked:Array;
      
      internal var theRoot:Object;
      
      internal var _environtment:Number;
      
      public function UI_WorldMap()
      {
         var _loc2_:* = undefined;
         super();
         btnBack.addEventListener(MouseEvent.CLICK,btnBackOnClick);
         buttonList = [btnIndia,btnRusia,btnArabian,btnItaly,btnBritain];
         var _loc1_:* = 0;
         while(_loc1_ < buttonList.length)
         {
            buttonList[_loc1_].addEventListener(MouseEvent.CLICK,btnCountryOnClick);
            buttonList[_loc1_].addEventListener(MouseEvent.MOUSE_OVER,btnCountryOnOver);
            _loc1_++;
         }
         _selected = "";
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
         blackScreen.visible = false;
         flagSymbol.visible = false;
         countryName.visible = false;
         flagSymbol.mouseEnabled = false;
         flagSymbol.mouseChildren = false;
         countryName.mouseEnabled = false;
         flagSymbol.stop();
         popularityText.mouseEnabled = false;
         visitorText.mouseEnabled = false;
         employeeText.mouseEnabled = false;
         boothText.mouseEnabled = false;
         cashText.mouseEnabled = false;
         profitText.mouseEnabled = false;
         popularityHeader.mouseEnabled = false;
         visitorHeader.mouseEnabled = false;
         employeeHeader.mouseEnabled = false;
         boothHeader.mouseEnabled = false;
         cashHeader.mouseEnabled = false;
         profitHeader.mouseEnabled = false;
         linkCatcher.visible = false;
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function Initialize(param1:Event) : void
      {
         var _loc2_:Array = new Array();
         var _loc3_:* = root;
         theRoot = _loc3_.mainProgram;
         if(theRoot.cityUnlocked.indexOf(ShopText.MAP_INDIA) >= 0)
         {
            _loc2_.push(btnIndia);
         }
         if(theRoot.cityUnlocked.indexOf(ShopText.MAP_RUSIA) >= 0)
         {
            _loc2_.push(btnRusia);
         }
         if(theRoot.cityUnlocked.indexOf(ShopText.MAP_ARABIAN) >= 0)
         {
            _loc2_.push(btnArabian);
         }
         if(theRoot.cityUnlocked.indexOf(ShopText.MAP_ITALY) >= 0)
         {
            _loc2_.push(btnItaly);
         }
         if(theRoot.cityUnlocked.indexOf(ShopText.MAP_BRITAIN) >= 0)
         {
            _loc2_.push(btnBritain);
         }
         popularityHeader.visible = false;
         visitorHeader.visible = false;
         employeeHeader.visible = false;
         boothHeader.visible = false;
         cashHeader.visible = false;
         profitHeader.visible = false;
         popularityText.visible = false;
         visitorText.visible = false;
         employeeText.visible = false;
         boothText.visible = false;
         cashText.visible = false;
         profitText.visible = false;
         cityUnlocked = _loc2_;
         soundControl.setMusicVolume(theRoot.bgmVolume);
         soundControl.setSFXVolume(theRoot.sfxVolume);
         btnGamesfree.addEventListener(MouseEvent.CLICK,linkToGamesfree);
         TweenLite.from(this,0.8,{
            "tint":16777215,
            "onComplete":startBGM
         });
      }
      
      internal function linkToGamesfree(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         try
         {
            theRoot.linkToGamesfree(e);
         }
         catch(e:Error)
         {
            linkCatcher.visible = true;
         }
      }
      
      internal function startBGM() : void
      {
         environtment = 1;
         var _loc1_:* = BGMList.getMusicAt("World Map",true);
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
         if(BGMList.compareBGM(Utility.getClass(theRoot.bgm),"World Map"))
         {
            _loc2_ = BGMList.getMusicAt("World Map");
            if(_loc2_ != null)
            {
               theRoot.bgm = new _loc2_();
            }
         }
         theRoot.bgmChannel = theRoot.bgm.play(0,0,theRoot.bgmTransform);
         theRoot.bgmChannel.addEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
      }
      
      internal function btnBackOnClick(param1:MouseEvent) : void
      {
         TweenLite.to(this,0.8,{
            "tint":16777215,
            "environtment":0,
            "onComplete":BackToMainMenu
         });
      }
      
      internal function BackToMainMenu() : void
      {
         theRoot.resetBGM();
         theRoot.bgmChannel.removeEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.BACK_TO_MENU));
      }
      
      internal function StartGame(param1:String) : void
      {
         theRoot.resetBGM();
         theRoot.bgmChannel.removeEventListener(Event.SOUND_COMPLETE,bgmCompleteCheck);
         dispatchEvent(new ShopGameEvent(ShopGameEvent.START_GAME,null,param1));
      }
      
      internal function btnCountryOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _selected = WorldMapRelation.getCountryByName(_loc2_.name);
            TweenLite.to(this,0.5,{
               "tint":16777215,
               "environtment":0,
               "onComplete":StartGame,
               "onCompleteParams":[_selected]
            });
         }
      }
      
      internal function btnCountryOnOver(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            removeAllGlowing(_loc2_);
            setGlowingOn(_loc2_);
            if(_currentLandmark == null)
            {
               revealLandmark(WorldMapRelation.getLandmarkByName(_loc2_.name));
            }
            else if(!(_currentLandmark is WorldMapRelation.getLandmarkByName(_loc2_.name)))
            {
               TweenLite.to(_currentLandmark,0.2,{
                  "y":LandmarkPosition.y + _currentLandmark.height,
                  "ease":Linear.easeNone,
                  "onComplete":revealLandmark,
                  "onCompleteParams":[WorldMapRelation.getLandmarkByName(_loc2_.name)]
               });
            }
            _selected = WorldMapRelation.getCountryByName(_loc2_.name);
            if(ShopText.MAP_LIST.indexOf(_selected) >= 0)
            {
               flagSymbol.gotoAndStop(_selected);
               countryName.text = ShopText.convertToCountry(_selected);
               if(_selected in theRoot.countryData)
               {
                  _loc3_ = theRoot.countryData[_selected];
                  _loc4_ = _loc3_.gameplay;
                  popularityText.text = "" + Math.round(_loc4_.popularity) + "%";
                  visitorText.text = "" + (_loc3_.numberVisitor + _loc3_.numberVillain + _loc4_.visitorSpecialList.length) + "";
                  employeeText.text = "" + (_loc4_.janitorList.length + _loc4_.electricianList.length + _loc4_.securityList.length + _loc4_.entertainerList.length) + "";
                  boothText.text = "" + _loc4_.boothList.length + "";
                  cashText.text = "$" + Utility.numberToMoney(_loc4_.cash) + "";
                  profitText.text = "$" + Utility.numberToMoney(_loc4_.profit) + "";
               }
               else
               {
                  popularityText.text = "0%";
                  visitorText.text = "0";
                  employeeText.text = "0";
                  boothText.text = "0";
                  if(_selected == ShopText.MAP_INDIA)
                  {
                     cashText.text = "$55.0000";
                  }
                  else
                  {
                     cashText.text = "$50.0000";
                  }
                  profitText.text = "$0";
               }
            }
            flagSymbol.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            countryName.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            popularityHeader.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            visitorHeader.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            employeeHeader.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            boothHeader.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            cashHeader.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            profitHeader.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            popularityText.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            visitorText.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            employeeText.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            boothText.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            cashText.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            profitText.visible = ShopText.MAP_LIST.indexOf(_selected) >= 0;
            _loc2_.addEventListener(MouseEvent.MOUSE_OUT,btnCountryOnOut);
         }
      }
      
      internal function btnCountryOnOut(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         removeAllGlowing();
         _loc2_.removeEventListener(MouseEvent.MOUSE_OUT,btnCountryOnOut);
      }
      
      internal function setGlowingOn(param1:DisplayObject) : void
      {
         ShopFilter.setGlowing(param1,16746496);
      }
      
      internal function removeAllGlowing(param1:DisplayObject = null) : *
      {
         var _loc2_:* = 0;
         while(_loc2_ < buttonList.length)
         {
            if(buttonList[_loc2_] != param1)
            {
               ShopFilter.removeGlowing(buttonList[_loc2_]);
            }
            _loc2_++;
         }
      }
      
      internal function deleteCurrentLandmark() : void
      {
         if(_currentLandmark != null)
         {
            if(_currentLandmark.parent != null)
            {
               _currentLandmark.parent.removeChild(_currentLandmark);
            }
            _currentLandmark = null;
         }
      }
      
      internal function revealLandmark(param1:Class) : void
      {
         deleteCurrentLandmark();
         var _loc2_:* = new param1();
         _loc2_.x = LandmarkPosition.x;
         _loc2_.y = LandmarkPosition.y;
         var _loc3_:* = getChildIndex(LandmarkPosition);
         ShopFilter.setGlowing(_loc2_,16777215,1,10,1000);
         addChildAt(_loc2_,_loc3_);
         TweenLite.from(_loc2_,0.2,{
            "y":LandmarkPosition.y + _loc2_.height,
            "ease":Linear.easeNone
         });
         _currentLandmark = _loc2_;
         _currentLandmark.mouseChildren = false;
         _currentLandmark.mouseEnabled = false;
      }
      
      internal function set cityUnlocked(param1:Array) : void
      {
         _cityUnlocked = param1;
         var _loc2_:* = 0;
         while(_loc2_ < buttonList.length)
         {
            if(_cityUnlocked.indexOf(buttonList[_loc2_]) >= 0)
            {
               setEnabled(buttonList[_loc2_]);
            }
            else
            {
               setDisabled(buttonList[_loc2_]);
            }
            _loc2_++;
         }
      }
      
      internal function get cityUnlocked() : Array
      {
         return _cityUnlocked;
      }
      
      internal function setEnabled(param1:SimpleButton) : void
      {
         ShopFilter.removeGrayScale(param1);
         param1.enabled = true;
      }
      
      internal function setDisabled(param1:SimpleButton) : void
      {
         ShopFilter.setGrayScale(param1);
         param1.enabled = false;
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

