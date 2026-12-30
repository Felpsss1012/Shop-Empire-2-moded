package Instance.ui
{
   import Instance.events.*;
   import flash.display.*;
   import flash.events.*;
   
   public class SectorPanel extends MovieClip
   {
      
      public var btnSecurity:UI_ButtonSecurity;
      
      public var lockedSymbol11:MovieClip;
      
      public var itemNumber11:MovieClip;
      
      public var lockedSymbol3:MovieClip;
      
      public var itemNumber0:MovieClip;
      
      public var btnIceCream:UI_ButtonIceCream;
      
      public var lockedSymbol10:MovieClip;
      
      public var itemNumber10:MovieClip;
      
      public var itemNumber7:MovieClip;
      
      public var btnCake:UI_ButtonCake;
      
      public var btnHall:UI_ButtonHall;
      
      public var btnBoutique:UI_ButtonBoutique;
      
      public var itemNumber6:MovieClip;
      
      public var btnLiquor:UI_ButtonLiquor;
      
      public var btnMusicShop:UI_ButtonMusic;
      
      public var itemNumber5:MovieClip;
      
      public var btnEscalator:UI_ButtonEscalator;
      
      public var btnEntertainer:UI_ButtonEntertainer;
      
      public var btnArcade:UI_ButtonArcade;
      
      public var btnCinema:UI_ButtonCinema;
      
      public var btnBabyShop:UI_ButtonBabyShop;
      
      public var btnBookStore:UI_ButtonBookstore;
      
      public var itemNumber4:MovieClip;
      
      public var btnJewelry:UI_ButtonJewelry;
      
      public var btnBurger:UI_ButtonBurger;
      
      public var btnCandy:UI_ButtonCandy;
      
      public var lockedSymbol8:MovieClip;
      
      public var lockedSymbol9:MovieClip;
      
      public var itemNumber9:MovieClip;
      
      public var btnTattoo:UI_ButtonTattoo;
      
      public var btnElevator:UI_ButtonElevator;
      
      public var itemNumber8:MovieClip;
      
      public var btnDrugStore:UI_ButtonDrugStore;
      
      public var btnAtm:UI_ButtonATM;
      
      public var btnParkingLot:UI_ButtonParkingLot;
      
      public var staffNumber0:MovieClip;
      
      public var btnGadget:UI_ButtonGadget;
      
      public var btnSalon:UI_ButtonSalon;
      
      public var lockedSymbol4:MovieClip;
      
      public var staffNumber1:MovieClip;
      
      public var lockedSymbol5:MovieClip;
      
      public var btnSushi:UI_ButtonSushi;
      
      public var btnRestroom:UI_ButtonRestroom;
      
      public var staffNumber2:MovieClip;
      
      public var lockedSymbol6:MovieClip;
      
      public var staffNumber3:MovieClip;
      
      public var lockedSymbol7:MovieClip;
      
      public var btnJanitor:UI_ButtonJanitor;
      
      public var lockedSymbol0:MovieClip;
      
      public var itemNumber3:MovieClip;
      
      public var btnSteak:UI_ButtonSteak;
      
      public var btnCafe:UI_ButtonCafe;
      
      public var btnTerrace:UI_ButtonTerrace;
      
      public var btnToyStore:UI_ButtonToyStore;
      
      public var btnSportShop:UI_ButtonSport;
      
      public var btnSupermarket:UI_ButtonSupermarket;
      
      public var lockedSymbol1:MovieClip;
      
      public var itemNumber2:MovieClip;
      
      public var btnSubway:UI_ButtonSubway;
      
      public var btnElectrician:UI_ButtonElectrician;
      
      public var lockedSymbol2:MovieClip;
      
      public var itemNumber1:MovieClip;
      
      internal var toggleButtonList:Array = new Array();
      
      public function SectorPanel()
      {
         var _loc2_:* = undefined;
         super();
         var _loc1_:* = 0;
         while(_loc1_ < numChildren)
         {
            _loc2_ = getChildAt(_loc1_);
            if(_loc2_ as ToggleButton)
            {
               _loc2_.addEventListener(ToggleButtonEvent.ACTIVATE,toggleButtonOnActivate);
               toggleButtonList.push(_loc2_);
            }
            _loc1_++;
         }
      }
      
      internal function toggleButtonOnActivate(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         deactiveAllButton(_loc2_);
         _loc2_.addEventListener(ToggleButtonEvent.DEACTIVATE,toggleButtonOnDeactivate);
         _loc2_.addEventListener(ToggleButtonEvent.FORCE_DEACTIVATE,toggleButtonOnDeactivate);
         _loc2_.dispatchEvent(new SectorPanelEvent(SectorPanelEvent.SECTOR_ITEM_ACTIVE));
      }
      
      internal function toggleButtonOnDeactivate(param1:ToggleButtonEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.dispatchEvent(new SectorPanelEvent(SectorPanelEvent.SECTOR_ITEM_DEACTIVE));
      }
      
      internal function deactiveAllButton(param1:DisplayObject = null) : void
      {
         var _loc2_:* = 0;
         while(_loc2_ < toggleButtonList.length)
         {
            if(toggleButtonList[_loc2_] != param1)
            {
               toggleButtonList[_loc2_].isActive = false;
            }
            _loc2_++;
         }
      }
      
      public function closeSector() : void
      {
         dispatchEvent(new SectorPanelEvent(SectorPanelEvent.SECTOR_PANEL_ON_HIDE));
         deactiveAllButton();
      }
   }
}

