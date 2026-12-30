package ShopEmpire2_fla
{
   import Instance.events.ToggleButtonEvent;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3415")]
   public dynamic class UI_worktimesetting_386 extends MovieClip
   {
      
      public var shiftAll:UIButtonShiftMark;
      
      public var shiftNight:UIButtonShiftMark;
      
      public var borderNight:MovieClip;
      
      public var borderDay:MovieClip;
      
      public var shiftDay:UIButtonShiftMark;
      
      public var btnClose:SimpleButton;
      
      public var borderAll:MovieClip;
      
      public var toggleButtonList:*;
      
      public var borderButtonList:*;
      
      public function UI_worktimesetting_386()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function initToggleButton() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < toggleButtonList.length)
         {
            toggleButtonList[_loc1_].addEventListener(ToggleButtonEvent.ACTIVATE,toggleButtonIsActivate);
            toggleButtonList[_loc1_].addEventListener(ToggleButtonEvent.FORCE_ACTIVATE,toggleButtonIsActivate);
            _loc1_++;
         }
      }
      
      public function initBorderButton() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < borderButtonList.length)
         {
            borderButtonList[_loc1_].buttonMode = true;
            borderButtonList[_loc1_].addEventListener(MouseEvent.CLICK,activateToggleButton);
            _loc1_++;
         }
      }
      
      public function toggleButtonIsActivate(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         disableAllToggleButton(_loc2_);
         _loc2_.disableButton();
         var _loc3_:* = 0;
         while(_loc3_ < borderButtonList.length)
         {
            if(toggleButtonList.indexOf(_loc2_ == _loc3_))
            {
               borderButtonList[_loc3_].enabled = false;
            }
            else
            {
               borderButtonList[_loc3_].enabled = true;
            }
            _loc3_++;
         }
      }
      
      public function disableAllToggleButton(param1:Object = null) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = 0;
         while(_loc2_ < toggleButtonList.length)
         {
            _loc3_ = toggleButtonList[_loc2_];
            if(_loc3_ != param1)
            {
               _loc3_.isActive = false;
               _loc3_.enableButton();
            }
            _loc2_++;
         }
      }
      
      public function activateToggleButton(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            _loc3_ = toggleButtonList[borderButtonList.indexOf(_loc2_)];
            disableAllToggleButton(_loc3_);
            _loc3_.isActive = true;
            _loc3_.disableButton();
         }
      }
      
      public function getSelectedShift() : int
      {
         var _loc1_:* = 0;
         if(shiftDay.isActive)
         {
            _loc1_ = 0;
         }
         else if(shiftNight.isActive)
         {
            _loc1_ = 1;
         }
         else if(shiftAll.isActive)
         {
            _loc1_ = 2;
         }
         return _loc1_;
      }
      
      public function setWorkTime(param1:String) : void
      {
         disableAllToggleButton();
         switch(param1)
         {
            case "Day":
               shiftDay.isActive = true;
               break;
            case "Night":
               shiftNight.isActive = true;
               break;
            case "All":
               shiftAll.isActive = true;
               break;
            default:
               shiftAll.isActive = true;
         }
      }
      
      internal function frame1() : *
      {
         toggleButtonList = new Array();
         toggleButtonList.push(shiftDay);
         toggleButtonList.push(shiftNight);
         toggleButtonList.push(shiftAll);
         borderButtonList = new Array();
         borderButtonList.push(borderDay);
         borderButtonList.push(borderNight);
         borderButtonList.push(borderAll);
         initToggleButton();
         initBorderButton();
      }
   }
}

