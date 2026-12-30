package Instance
{
   import Instance.events.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class Escalator extends Booth
   {
      
      public var colEscalator:MovieClip;
      
      public var colBuild:MovieClip;
      
      public var colElevator:MovieClip;
      
      public var escalatorBody:MovieClip;
      
      public var upperPosition:MovieClip;
      
      public var lowerPosition:MovieClip;
      
      internal var visitorContainerUp:MovieClip;
      
      internal var visitorContainerDown:MovieClip;
      
      internal var goUpVisitorList:Array = new Array();
      
      internal var goDownVisitorList:Array = new Array();
      
      public function Escalator()
      {
         super();
         var _loc1_:* = getChildIndex(escalatorBody);
         visitorContainerUp = new MovieClip();
         visitorContainerDown = new MovieClip();
         addChildAt(visitorContainerUp,_loc1_);
         addChildAt(visitorContainerDown,_loc1_);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         gotoAndStop(_boothLevel);
         addEventListener(Event.ENTER_FRAME,firstInit);
         addEventListener(Event.ENTER_FRAME,movingEscalator);
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      override internal function firstInit(param1:Event) : void
      {
         if(escalatorBody != null && colBuild != null && colEscalator != null)
         {
            escalatorBody.mouseEnabled = false;
            escalatorBody.mouseChildren = false;
            colBuild.mouseEnabled = false;
            colBuild.mouseChildren = false;
            colEscalator.addEventListener(MouseEvent.CLICK,boothOnClick);
            removeEventListener(Event.ENTER_FRAME,firstInit);
         }
      }
      
      override internal function removed(param1:Event) : void
      {
         colEscalator.removeEventListener(MouseEvent.CLICK,boothOnClick);
         removeEventListener(Event.ENTER_FRAME,firstInit);
         removeEventListener(Event.ENTER_FRAME,movingEscalator);
         removeEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      override internal function boothOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         if(!toLongHold)
         {
            _loc2_ = _world;
            if(_loc2_.buildSymbol == null && _loc2_.hireSymbol == null)
            {
               if(colEscalator.hitTestPoint(stage.mouseX,stage.mouseY,true))
               {
                  dispatchEvent(new BoothEvent(BoothEvent.BOOTH_CLICK));
               }
            }
         }
      }
      
      internal function movingEscalator(param1:Event) : void
      {
         var _loc2_:* = _world;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_.gameSpeed)
         {
            moveUpVisitor();
            moveDownVisitor();
            correctPosition();
            _loc3_++;
         }
      }
      
      internal function moveUpVisitor() : void
      {
         var _loc4_:* = undefined;
         var _loc1_:* = 0.4;
         var _loc2_:* = _world;
         if(_loc2_.checkUpgradeByName("Super Engine"))
         {
            _loc1_ = 0.8;
         }
         var _loc3_:* = 0;
         while(_loc3_ < goUpVisitorList.length)
         {
            _loc4_ = 0;
            while(_loc4_ < _boothLevel)
            {
               goUpVisitorList[_loc3_].x += _loc1_;
               if(goUpVisitorList[_loc3_].x >= upperPosition.x || goUpVisitorList[_loc3_].x < lowerPosition.x)
               {
                  goUpVisitorList[_loc3_].dispatchEvent(new VisitorEvent(VisitorEvent.OUT_ESCALATOR,this));
                  break;
               }
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      internal function moveDownVisitor() : void
      {
         var _loc4_:* = undefined;
         var _loc1_:* = 0.4;
         var _loc2_:* = _world;
         if(_loc2_.checkUpgradeByName("Super Engine"))
         {
            _loc1_ = 0.8;
         }
         var _loc3_:* = 0;
         while(_loc3_ < goDownVisitorList.length)
         {
            _loc4_ = 0;
            while(_loc4_ < _boothLevel)
            {
               goDownVisitorList[_loc3_].x -= _loc1_;
               if(goDownVisitorList[_loc3_].x <= lowerPosition.x || goDownVisitorList[_loc3_].x > upperPosition.x)
               {
                  goDownVisitorList[_loc3_].dispatchEvent(new VisitorEvent(VisitorEvent.OUT_ESCALATOR,this));
                  break;
               }
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      internal function correctPosition() : void
      {
         var _loc5_:* = undefined;
         var _loc1_:* = lowerPosition.x + lowerPosition.width / 2 - (upperPosition.x - upperPosition.width / 2 - 5);
         var _loc2_:* = lowerPosition.y - upperPosition.y;
         var _loc3_:* = goUpVisitorList.concat(goDownVisitorList);
         var _loc4_:* = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = (lowerPosition.x - _loc3_[_loc4_].x) / _loc1_;
            _loc3_[_loc4_].y = lowerPosition.y - _loc2_ * _loc5_ - 5;
            if(_loc3_[_loc4_].y > lowerPosition.y - 2)
            {
               _loc3_[_loc4_].y = lowerPosition.y - 2;
            }
            else if(_loc3_[_loc4_].y < upperPosition.y - 2)
            {
               _loc3_[_loc4_].y = upperPosition.y - 2;
            }
            _loc4_++;
         }
      }
      
      override internal function initFrame() : void
      {
         escalatorBody.mouseEnabled = false;
         escalatorBody.mouseChildren = false;
         dispatchEvent(new BoothEvent(BoothEvent.AFTER_FLASHING_UPGRADE,_boothLevel));
         onUpgrade = false;
      }
      
      public function addVisitor(param1:MovieClip, param2:Boolean) : void
      {
         if(param2)
         {
            goUpVisitorList.push(param1);
            param1.x = lowerPosition.x;
            param1.y = lowerPosition.y;
            param1.scaleX = 1;
            visitorContainerUp.addChild(param1);
         }
         else
         {
            goDownVisitorList.push(param1);
            param1.x = upperPosition.x;
            param1.y = upperPosition.y;
            param1.scaleX = -1;
            visitorContainerDown.addChild(param1);
         }
      }
      
      internal function removeVisitor(param1:MovieClip) : void
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = goUpVisitorList.indexOf(param1);
         var _loc4_:* = Math.abs(param1.y - upperPosition.y);
         var _loc5_:* = Math.abs(param1.y - lowerPosition.y);
         var _loc6_:* = _loc4_ < _loc5_ ? upperPosition : lowerPosition;
         if(_loc3_ >= 0)
         {
            _loc7_ = _loc2_.globalToLocal(localToGlobal(new Point(_loc6_.x,_loc6_.y)));
            param1.x = _loc7_.x;
            param1.y = _loc7_.y;
            goUpVisitorList.splice(_loc3_,1);
            _loc8_ = null;
            _loc9_ = 0;
            while(_loc9_ < _loc2_.floorList.length)
            {
               if(param1.y == _loc2_.floorList[_loc9_].y)
               {
                  _loc8_ = _loc2_.floorList[_loc9_];
                  break;
               }
               _loc9_++;
            }
            _loc10_ = false;
            if(_loc8_ == null)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc2_.basementList.length)
               {
                  if(param1.y == _loc2_.basementList[_loc9_].y)
                  {
                     _loc8_ = _loc2_.basementList[_loc9_];
                     _loc10_ = true;
                     break;
                  }
                  _loc9_++;
               }
            }
            param1.onFloor = _loc8_;
            if(_loc10_)
            {
               _loc2_.containerBVisitor[_loc2_.basementList.indexOf(param1.onFloor)].addChild(param1);
            }
            else
            {
               _loc2_.containerVisitor[_loc2_.floorList.indexOf(param1.onFloor) + 1].addChild(param1);
            }
         }
         _loc3_ = goDownVisitorList.indexOf(param1);
         if(_loc3_ >= 0)
         {
            _loc7_ = _loc2_.globalToLocal(localToGlobal(new Point(_loc6_.x,_loc6_.y)));
            param1.x = _loc7_.x;
            param1.y = _loc7_.y;
            goDownVisitorList.splice(_loc3_,1);
            _loc8_ = null;
            _loc9_ = 0;
            while(_loc9_ < _loc2_.floorList.length)
            {
               if(param1.y == _loc2_.floorList[_loc9_].y)
               {
                  _loc8_ = _loc2_.floorList[_loc9_];
                  break;
               }
               _loc9_++;
            }
            _loc10_ = false;
            if(_loc8_ == null)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc2_.basementList.length)
               {
                  if(param1.y == _loc2_.basementList[_loc9_].y)
                  {
                     _loc8_ = _loc2_.basementList[_loc9_];
                     _loc10_ = true;
                     break;
                  }
                  _loc9_++;
               }
            }
            param1.onFloor = _loc8_;
            if(_loc10_)
            {
               _loc2_.containerBVisitor[_loc2_.basementList.indexOf(param1.onFloor)].addChild(param1);
            }
            else
            {
               _loc2_.containerVisitor[_loc2_.floorList.indexOf(param1.onFloor) + 1].addChild(param1);
            }
         }
      }
      
      public function removeVisitorFromList(param1:MovieClip) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = _world;
         var _loc3_:* = goUpVisitorList.indexOf(param1);
         if(_loc3_ >= 0)
         {
            _loc4_ = _loc2_.globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
            param1.x = _loc4_.x;
            param1.y = _loc4_.y;
            goUpVisitorList.splice(_loc3_,1);
            param1.correctFloor();
            _loc5_ = _loc2_.basementList.indexOf(param1.onFloor) >= 0;
            if(_loc5_)
            {
               _loc2_.containerBVisitor[_loc2_.basementList.indexOf(param1.onFloor)].addChild(param1);
            }
            else
            {
               _loc2_.containerVisitor[_loc2_.floorList.indexOf(param1.onFloor) + 1].addChild(param1);
            }
         }
         _loc3_ = goDownVisitorList.indexOf(param1);
         if(_loc3_ >= 0)
         {
            _loc4_ = _loc2_.globalToLocal(param1.parent.localToGlobal(new Point(param1.x,param1.y)));
            param1.x = _loc4_.x;
            param1.y = _loc4_.y;
            goDownVisitorList.splice(_loc3_,1);
            _loc5_ = _loc2_.basementList.indexOf(param1.onFloor) >= 0;
            if(_loc5_)
            {
               _loc2_.containerBVisitor[_loc2_.basementList.indexOf(param1.onFloor)].addChild(param1);
            }
            else
            {
               _loc2_.containerVisitor[_loc2_.floorList.indexOf(param1.onFloor) + 1].addChild(param1);
            }
         }
      }
      
      public function getBottomIndex() : int
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = _loc1_.globalToLocal(lowerPosition.parent.localToGlobal(new Point(lowerPosition.x,lowerPosition.y)));
         var _loc3_:* = 0;
         if(_loc2_.y != 0)
         {
            _loc4_ = false;
            _loc5_ = 0;
            while(_loc5_ < _loc1_.floorList.length)
            {
               _loc6_ = _loc1_.floorList[_loc5_];
               if(_loc2_.y == _loc6_.y)
               {
                  _loc3_ = _loc5_ + 1;
                  _loc4_ = true;
                  break;
               }
               _loc5_++;
            }
            if(!_loc4_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc1_.basementList.length)
               {
                  _loc6_ = _loc1_.basementList[_loc5_];
                  if(_loc2_.y == _loc6_.y)
                  {
                     _loc3_ = _loc5_ - 1;
                     _loc4_ = true;
                     break;
                  }
                  _loc5_++;
               }
            }
         }
         return _loc3_;
      }
      
      public function getTopIndex() : int
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = _loc1_.globalToLocal(upperPosition.parent.localToGlobal(new Point(upperPosition.x,upperPosition.y)));
         var _loc3_:* = 0;
         if(_loc2_.y != 0)
         {
            _loc4_ = false;
            _loc5_ = 0;
            while(_loc5_ < _loc1_.floorList.length)
            {
               _loc6_ = _loc1_.floorList[_loc5_];
               if(_loc2_.y == _loc6_.y)
               {
                  _loc3_ = _loc5_ + 1;
                  _loc4_ = true;
                  break;
               }
               _loc5_++;
            }
            if(!_loc4_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc1_.basementList.length)
               {
                  _loc6_ = _loc1_.basementList[_loc5_];
                  if(_loc2_.y == _loc6_.y)
                  {
                     _loc3_ = _loc5_ - 1;
                     _loc4_ = true;
                     break;
                  }
                  _loc5_++;
               }
            }
         }
         return _loc3_;
      }
      
      public function isHitVisitor(param1:Point) : Boolean
      {
         return visitorContainerUp.hitTestPoint(param1.x,param1.y,true) || visitorContainerDown.hitTestPoint(param1.x,param1.y,true);
      }
   }
}

