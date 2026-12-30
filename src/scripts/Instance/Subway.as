package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import Instance.modules.*;
   import Instance.ui.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class Subway extends Booth
   {
      
      public var subwayEnterance:MovieClip;
      
      public var subwayColArea:MovieClip;
      
      public var maskSubway:MovieClip;
      
      public var maskTrain:MovieClip;
      
      public var subwayBorder:MovieClip;
      
      public var subwayBody:MovieClip;
      
      internal const TRAIN_POS:* = 6;
      
      internal var trainDelay:uint;
      
      internal var trainContainer:MovieClip;
      
      internal var onStage:Boolean;
      
      public function Subway()
      {
         super();
         var _loc1_:* = getChildIndex(maskTrain);
         trainContainer = new MovieClip();
         trainContainer.mask = maskTrain;
         addChildAt(trainContainer,_loc1_);
         _loc1_ = getChildIndex(maskSubway);
         _extraContainer = new MovieClip();
         addChildAt(_extraContainer,_loc1_);
         _extraContainer.mask = maskSubway;
         _upgradeAble = false;
         onStage = false;
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         maskTrain.mouseEnabled = false;
         maskTrain.mouseChildren = false;
         subwayBorder.mouseEnabled = false;
         subwayBorder.mouseChildren = false;
         subwayBody.mouseEnabled = false;
         subwayBody.mouseChildren = false;
         maskSubway.mouseEnabled = false;
         maskSubway.mouseChildren = false;
         subwayEnterance.mouseEnabled = false;
         subwayEnterance.mouseChildren = false;
         subwayColArea.addEventListener(MouseEvent.CLICK,boothOnClick);
         trainDelay = 30;
         _world.addEventListener(ShopGameEvent.UPDATE,updateTrain);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
         onStage = true;
      }
      
      internal function updateTrain(param1:ShopGameEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = _world;
         if(trainContainer.numChildren <= 0)
         {
            if(trainDelay > 0)
            {
               _loc3_ = 0;
               _loc3_ = (6 - Math.abs(15 - _loc2_.gameHour)) * 8 + 25;
               if(Calculate.chance(_loc3_))
               {
                  var _loc6_:Number = trainDelay - 1;
                  trainDelay = _loc6_;
               }
            }
            else
            {
               addTrain();
               trainDelay = Math.round(Math.random() * 10) + 20;
            }
            while(_visitorList.length > 0)
            {
               _loc4_ = _visitorList.pop();
               _loc4_.rideCar = false;
               _loc4_.exitBooth(this);
            }
         }
      }
      
      internal function addTrain() : void
      {
         var _loc1_:* = _world;
         var _loc2_:* = new SubwayTrain();
         _loc2_.world = _loc1_;
         _loc2_.trainSubway = this;
         _loc2_.addEventListener(VisitorEvent.TRAIN_DROP_VISITOR,trainDropVisitor);
         _loc2_.y = TRAIN_POS;
         if(Calculate.chance(50))
         {
            _loc2_.x = -subwayColArea.width;
            _loc2_.scaleX = -1;
         }
         else
         {
            _loc2_.x = subwayColArea.width;
            _loc2_.scaleX = 1;
         }
         _loc2_.carriage = Math.floor(Math.random() * 2 + 4);
         var _loc3_:* = _loc1_.maxVisitor;
         if(_loc1_.getNumberVisitor() < Math.min(_loc1_.maxVisitor * 1.5,_loc1_.MAX_VISITOR))
         {
            if(_loc1_.gameHour >= DefaultSetting.HOUR_OPEN && _loc1_.gameHour < DefaultSetting.HOUR_CLOSE)
            {
               _loc2_.passanger = Math.max(_loc2_.carriage * Math.round(Math.random() * ((6 - Math.abs(15 - _loc1_.gameHour)) * 0.6)),3);
            }
            else
            {
               _loc2_.passanger = 0;
            }
         }
         else
         {
            _loc2_.passanger = 0;
         }
         trainContainer.addChild(_loc2_);
      }
      
      internal function trainDropVisitor(param1:VisitorEvent) : void
      {
         var _loc2_:* = param1.target;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.passanger)
         {
            addVisitor(VisitorList.getRandomVisitorList());
            _loc3_++;
         }
         _loc2_.passanger = 0;
      }
      
      internal function addVisitor(param1:Class) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(onStage)
         {
            _loc2_ = _world;
            _loc3_ = new param1();
            _loc3_.world = _loc2_;
            if(Calculate.chance(50))
            {
               _loc3_.dirrection = HumanObject.RIGHT;
            }
            else
            {
               _loc3_.dirrection = HumanObject.LEFT;
            }
            _loc3_.x = Math.random() * subwayEnterance.width - subwayEnterance.width / 2;
            _loc3_.onFloor = this.onFloor;
            _loc3_.y = 0;
            _loc3_.walk = false;
            _loc3_.insideBooth = true;
            _loc3_.rideCar = true;
            _visitorList.push(_loc3_);
            _extraContainer.addChild(_loc3_);
            _loc3_.addEventListener(VisitorEvent.ON_OUT_WORLD,_loc2_.visitorOutWorld);
            if(VisitorList.compareTypeOfVisitor(param1) == VisitorList.NORMAL)
            {
               _loc2_.visitorList.push(_loc3_);
            }
            else if(VisitorList.compareTypeOfVisitor(param1) == VisitorList.VILLAIN)
            {
               _loc2_.visitorVillainList.push(_loc3_);
            }
            dispatchEvent(new ShopGameEvent(ShopGameEvent.VISITOR_ARRIVE));
         }
      }
      
      override internal function removed(param1:Event) : void
      {
         subwayColArea.removeEventListener(MouseEvent.CLICK,boothOnClick);
         _world.removeEventListener(ShopGameEvent.UPDATE,updateTrain);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
         onStage = false;
      }
   }
}

