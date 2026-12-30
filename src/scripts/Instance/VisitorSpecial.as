package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   
   public class VisitorSpecial extends Visitor
   {
      
      public var body:MovieClip;
      
      public var hitBody:MovieClip;
      
      public function VisitorSpecial()
      {
         super();
         _currentCash = Math.floor(Math.random() * 80 + 20) * 50;
         if(this is VisitorMeleeCyrus)
         {
            _currentCash = Math.round(_currentCash * 1.5);
         }
         if(this is VisitorKezya)
         {
            _currentCash = Math.round(_currentCash * 1.2);
         }
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         removeEventListener(Event.ADDED_TO_STAGE,Initialize);
         var _loc2_:* = _world;
         setFavoriteList();
         initDestinationList();
         searchDestination();
         _loc2_.addEventListener(ShopGameEvent.UPDATE,tick);
         addFriend();
         lastMood = _mood;
         _statification = _mood >= 80 ? 3 : (_mood >= 50 ? 2 : (_mood >= 20 ? 1 : 0));
         if(_loc2_.checkUpgradeByName("Special Trolley"))
         {
            _currentCash = Math.round(_currentCash * 1.75);
         }
         _initialCash = _currentCash;
         if(mayHaveCar)
         {
            _loc3_ = VisitorList.isMustHaveCar(Utility.getClass(this)) ? 100 : Math.min(countParkingLot() * 2,100);
            if(Calculate.chance(_loc3_))
            {
               _loc4_ = VisitorList.getCarType(Utility.getClass(this));
               if(_loc4_ != "Nothing")
               {
                  _loc2_.createCar(this,_loc4_);
               }
            }
         }
         addEventListener(VisitorEvent.ON_OUT_WORLD,removeTick);
         addEventListener(VisitorEvent.ON_OUT_WORLD,updateNextDayPopularity);
         addEventListener(VisitorEvent.EXIT_BOOTH,exitBoothCheck);
         addEventListener(VisitorEvent.EXIT_BOOTH,enterBoothCheck);
         addEventListener(VisitorEvent.MOOD_UPDATE,checkMood);
         addEventListener(MouseEvent.CLICK,VisitorOnClick);
         _visitorComment = ConversationList.getSingleConversation(this,ConversationList.getConversationDestinationArray(this));
      }
      
      override protected function setFavoriteList() : void
      {
         var _loc1_:* = _world;
         var _loc2_:* = FavoriteList.getSpecialFavorite(Utility.getClass(this));
         var _loc3_:* = [];
         var _loc4_:* = [];
         var _loc5_:* = _loc1_.main;
         var _loc6_:* = 0;
         while(_loc6_ < _loc2_.length)
         {
            if(_loc5_.boothAvailable.indexOf(_loc2_[_loc6_]) >= 0)
            {
               _loc3_.push(_loc2_[_loc6_]);
            }
            else
            {
               _loc4_.push(null);
            }
            _loc6_++;
         }
         _favoriteList = _loc3_.concat(_loc4_);
      }
   }
}

