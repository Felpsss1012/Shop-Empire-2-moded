package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.ui.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class ParkingLot extends Booth
   {
      
      public var parkingBody:MovieClip;
      
      public var parkingColArea:MovieClip;
      
      public var lowerEnterance:MovieClip;
      
      public var maskEnterance:MovieClip;
      
      public var upperEnterance:MovieClip;
      
      public var parkingBorder:MovieClip;
      
      public var maskPark:MovieClip;
      
      internal var _carList:Array = new Array();
      
      internal var _carQueue:Array = new Array();
      
      internal var _parkingContainer:MovieClip;
      
      internal var _enteranceContainer:MovieClip;
      
      public function ParkingLot()
      {
         super();
         var _loc1_:* = getChildIndex(maskPark);
         _extraContainer = new MovieClip();
         addChildAt(_extraContainer,_loc1_);
         _parkingContainer = new MovieClip();
         _extraContainer.addChildAt(_parkingContainer,0);
         var _loc2_:* = getChildIndex(maskEnterance);
         _enteranceContainer = new MovieClip();
         _enteranceContainer.scaleX = 0.25;
         _enteranceContainer.scaleY = 0.25;
         addChildAt(_enteranceContainer,_loc2_);
         _extraContainer.mask = maskPark;
         _enteranceContainer.mask = maskEnterance;
         var _loc3_:* = 0;
         while(parkingBody.getChildByName("parking" + _loc3_))
         {
            _carQueue.push(null);
            _loc3_++;
         }
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = _world;
         addEventListener(Event.ENTER_FRAME,firstInit);
         gotoAndStop(_boothLevel);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      override internal function firstInit(param1:Event) : void
      {
         if(parkingBody != null && maskPark != null && parkingBorder != null && upperEnterance != null && lowerEnterance != null && maskEnterance != null && _enteranceContainer != null && parkingColArea != null)
         {
            parkingBody.mouseEnabled = false;
            parkingBody.mouseChildren = false;
            maskPark.mouseEnabled = false;
            maskPark.mouseChildren = false;
            parkingBorder.mouseEnabled = false;
            parkingBorder.mouseChildren = false;
            upperEnterance.mouseEnabled = false;
            upperEnterance.mouseChildren = false;
            lowerEnterance.mouseEnabled = false;
            lowerEnterance.mouseChildren = false;
            maskEnterance.mouseEnabled = false;
            maskEnterance.mouseChildren = false;
            _enteranceContainer.mouseEnabled = false;
            _enteranceContainer.mouseChildren = false;
            parkingColArea.addEventListener(MouseEvent.CLICK,boothOnClick);
            removeEventListener(Event.ENTER_FRAME,firstInit);
         }
      }
      
      override public function destroy() : Boolean
      {
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _carList.length)
         {
            _carList[_loc2_].dispatchEvent(new VisitorEvent(VisitorEvent.CAR_LOST));
            _loc2_++;
         }
         dispatchEvent(new BoothEvent(BoothEvent.DESTROYED));
         this.parent.removeChild(this);
         return true;
      }
      
      override internal function removed(param1:Event) : void
      {
         addEventListener(Event.ENTER_FRAME,firstInit);
         parkingColArea.addEventListener(MouseEvent.CLICK,boothOnClick);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      override internal function initFrame() : void
      {
         parkingBody.mouseEnabled = false;
         parkingBody.mouseChildren = false;
         dispatchEvent(new BoothEvent(BoothEvent.AFTER_FLASHING_UPGRADE,_boothLevel));
         onUpgrade = false;
         var _loc1_:* = getChildIndex(maskPark);
         addChildAt(_extraContainer,_loc1_);
         var _loc2_:* = getChildIndex(maskEnterance);
         addChildAt(_enteranceContainer,_loc2_);
      }
      
      override internal function boothOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         if(!toLongHold)
         {
            _loc2_ = _world;
            if(_loc2_.buildSymbol == null && _loc2_.hireSymbol == null)
            {
               dispatchEvent(new BoothEvent(BoothEvent.BOOTH_CLICK));
            }
         }
      }
      
      public function set carList(param1:Array) : void
      {
         _carList = param1;
      }
      
      public function get carList() : Array
      {
         return _carList;
      }
      
      public function set carQueue(param1:Array) : void
      {
         _carQueue = param1;
      }
      
      public function get carQueue() : Array
      {
         return _carQueue;
      }
      
      public function get parkingContainer() : MovieClip
      {
         return _parkingContainer;
      }
      
      public function get enteranceContainer() : MovieClip
      {
         return _enteranceContainer;
      }
      
      public function getParkingCost() : Number
      {
         return BoothList.PARKING_COST[_boothLevel - 1];
      }
   }
}

