package Instance.events
{
   import flash.events.Event;
   
   public class SectorPanelEvent extends Event
   {
      
      public static const SECTOR_ITEM_ACTIVE:* = "sectorItemActive";
      
      public static const SECTOR_ITEM_DEACTIVE:* = "sectorItemDeactive";
      
      public static const SECTOR_PANEL_ON_SHOW:* = "sectorItemOnShow";
      
      public static const SECTOR_PANEL_ON_HIDE:* = "sectorItemOnHide";
      
      public function SectorPanelEvent(param1:String)
      {
         super(param1,true,true);
      }
      
      override public function clone() : Event
      {
         return new SectorPanelEvent(type);
      }
   }
}

