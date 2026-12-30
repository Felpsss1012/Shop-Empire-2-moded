package
{
   import Instance.InformationTable;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol794")]
   public dynamic class UIUnupgradeablefacilityinformation extends InformationTable
   {
      
      public function UIUnupgradeablefacilityinformation()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function showList() : void
      {
         var _loc1_:* = relation.getMaxCapacity();
         numberVisitor.text = "" + relation.visitorList.length + "/" + (_loc1_ <= 0 ? "-" : _loc1_);
      }
      
      internal function frame1() : *
      {
         facilityType.autoSize = TextFieldAutoSize.CENTER;
         facilityType.text = BoothList.compareShowNameByType(Utility.getClass(this.relation)).toUpperCase();
         numberVisitor.mouseEnabled = false;
         showList();
      }
   }
}

