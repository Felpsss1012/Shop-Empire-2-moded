package Instance
{
   import Instance.events.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class UI_Minimap extends ShopEmpireObject
   {
      
      internal var drawArea:Shape = new Shape();
      
      internal var frameArea:Shape = new Shape();
      
      internal var framePos:Point = new Point(0,0);
      
      internal var framePos2:Point = new Point(0,0);
      
      internal var theRoot:Object;
      
      public function UI_Minimap()
      {
         super();
         drawArea.y = 75 - 21;
         addChild(drawArea);
         frameArea.y = 75 - 21;
         addChild(frameArea);
         buttonMode = true;
         tabEnabled = false;
         addEventListener(Event.REMOVED_FROM_STAGE,Destroyed);
      }
      
      override internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         addEventListener(MouseEvent.MOUSE_DOWN,SetFocus);
         stage.addEventListener(Event.ENTER_FRAME,UpdateFrame);
         stage.addEventListener(ShopGameEvent.UPDATE,tick);
      }
      
      internal function Destroyed(param1:Event) : void
      {
         removeEventListener(MouseEvent.MOUSE_DOWN,SetFocus);
         stage.removeEventListener(Event.ENTER_FRAME,UpdateFrame);
         stage.removeEventListener(ShopGameEvent.UPDATE,tick);
      }
      
      internal function ChangeFocus() : void
      {
         var _loc1_:* = _world;
         var _loc2_:* = frameArea.globalToLocal(new Point(stage.mouseX,stage.mouseY));
         var _loc3_:* = new Point();
         _loc3_.x = -(_loc2_.x * 12 - theRoot.globalMask.width / 2);
         _loc3_.y = -(_loc2_.y * 12 - _loc1_.bottomPosition / 2);
         _loc1_.x = _loc3_.x;
         _loc1_.y = _loc3_.y;
      }
      
      internal function SetFocus(param1:MouseEvent) : void
      {
         ChangeFocus();
         addEventListener(MouseEvent.MOUSE_MOVE,DragFocus);
         stage.addEventListener(MouseEvent.MOUSE_UP,CancelFocus);
      }
      
      internal function DragFocus(param1:MouseEvent) : void
      {
         ChangeFocus();
      }
      
      internal function CancelFocus(param1:MouseEvent) : void
      {
         removeEventListener(MouseEvent.MOUSE_MOVE,DragFocus);
         stage.removeEventListener(MouseEvent.MOUSE_UP,CancelFocus);
      }
      
      internal function tick(param1:ShopGameEvent) : void
      {
         drawArea.graphics.clear();
         drawFloor();
         drawGround();
         drawBooth();
         drawElevator();
         drawRestroom();
         drawATM();
         drawTerrace();
         drawParkingLot();
         drawCar();
         drawEscalator();
         drawVisitor();
         drawSpecialVisitor();
         drawVillain();
         drawJanitor();
         drawElectrician();
         drawBandit();
         drawSecurity();
      }
      
      internal function drawFloor() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.floorList.length)
         {
            _loc3_ = _loc1_.floorList[_loc2_];
            _loc4_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
            _loc5_ = new Point();
            _loc5_.x = Math.round(_loc4_.x / 12);
            _loc5_.y = Math.round(_loc4_.y / 12);
            _loc6_ = Math.round(_loc3_.width / 12);
            _loc7_ = 7;
            drawArea.graphics.beginFill(14540253);
            drawArea.graphics.drawRect(_loc5_.x - _loc6_ / 2,_loc5_.y,_loc6_,_loc7_);
            drawArea.graphics.endFill();
            _loc2_++;
         }
      }
      
      internal function drawGround() : void
      {
         var _loc1_:* = _world;
         drawArea.graphics.beginFill(6829577);
         drawArea.graphics.drawRect(-112,0,224,21);
         drawArea.graphics.endFill();
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.basementList.length)
         {
            drawArea.graphics.beginFill(14079702);
            drawArea.graphics.drawRect(-111,7 * _loc2_,222,6);
            drawArea.graphics.endFill();
            _loc2_++;
         }
      }
      
      internal function drawBooth() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.boothList.length)
         {
            _loc3_ = _loc1_.boothList[_loc2_].colArea;
            _loc4_ = _loc1_.globalToLocal(_loc1_.boothList[_loc2_].localToGlobal(new Point(_loc3_.x,_loc3_.y)));
            _loc5_ = new Point();
            _loc5_.x = Math.round(_loc4_.x / 12);
            _loc5_.y = Math.round(_loc4_.y / 12);
            _loc6_ = Math.round(_loc3_.width / 12);
            _loc7_ = Math.round(_loc3_.height / 12);
            drawArea.graphics.beginFill(4878299);
            drawArea.graphics.drawRect(_loc5_.x - _loc6_ / 2,_loc5_.y - _loc7_,_loc6_,_loc7_);
            drawArea.graphics.endFill();
            _loc2_++;
         }
         if(_loc1_.hall != null)
         {
            _loc3_ = _loc1_.hall.hallColArea;
            _loc4_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
            _loc5_ = new Point();
            _loc5_.x = Math.round(_loc4_.x / 12);
            _loc5_.y = Math.round(_loc4_.y / 12);
            _loc6_ = Math.round(_loc3_.width / 12);
            _loc7_ = Math.round(_loc3_.height / 12);
            drawArea.graphics.beginFill(10031513);
            drawArea.graphics.drawRect(_loc5_.x - _loc6_ / 2,_loc5_.y - _loc7_,_loc6_,_loc7_);
            drawArea.graphics.endFill();
         }
      }
      
      internal function drawElevator() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.elevatorList.length)
         {
            _loc3_ = _loc1_.elevatorList[_loc2_];
            _loc4_ = _loc1_.globalToLocal(_loc3_.roomList[0].parent.localToGlobal(new Point(_loc3_.roomList[0].x,_loc3_.roomList[0].y)));
            _loc5_ = new Point();
            _loc5_.x = Math.round(_loc3_.x / 12);
            _loc5_.y = Math.round(_loc4_.y / 12);
            _loc6_ = Math.round(108 / 12);
            _loc7_ = Math.round(_loc3_.height / 12);
            drawArea.graphics.beginFill(14715924);
            drawArea.graphics.drawRect(_loc5_.x - _loc6_ / 2,_loc5_.y - _loc7_,_loc6_,_loc7_);
            drawArea.graphics.endFill();
            _loc2_++;
         }
      }
      
      internal function drawRestroom() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.restroomList.length)
         {
            _loc3_ = _loc1_.restroomList[_loc2_];
            _loc4_ = new Point();
            _loc4_.x = Math.round(_loc3_.x / 12);
            _loc4_.y = Math.round(_loc3_.y / 12);
            _loc5_ = Math.round(_loc3_.width / 12);
            _loc6_ = Math.round(_loc3_.height / 12);
            drawArea.graphics.beginFill(4905867);
            drawArea.graphics.drawRect(_loc4_.x - _loc5_ / 2,_loc4_.y - _loc6_,_loc5_,_loc6_);
            drawArea.graphics.endFill();
            _loc2_++;
         }
      }
      
      internal function drawATM() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.atmList.length)
         {
            _loc3_ = _loc1_.atmList[_loc2_].colArea;
            _loc4_ = _loc1_.globalToLocal(_loc1_.atmList[_loc2_].localToGlobal(new Point(_loc3_.x,_loc3_.y)));
            _loc5_ = new Point();
            _loc5_.x = Math.round(_loc4_.x / 12);
            _loc5_.y = Math.round(_loc4_.y / 12);
            _loc6_ = Math.round(_loc3_.width / 12);
            _loc7_ = Math.round(_loc3_.height / 12);
            drawArea.graphics.beginFill(13158600);
            drawArea.graphics.drawRect(_loc5_.x - _loc6_ / 2,_loc5_.y - _loc7_,_loc6_,_loc7_);
            drawArea.graphics.endFill();
            _loc2_++;
         }
      }
      
      internal function drawTerrace() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.terraceList.length)
         {
            _loc3_ = _loc1_.terraceList[_loc2_].colArea;
            _loc4_ = _loc1_.globalToLocal(_loc1_.terraceList[_loc2_].localToGlobal(new Point(_loc3_.x,_loc3_.y)));
            _loc5_ = new Point();
            _loc5_.x = Math.round(_loc4_.x / 12);
            _loc5_.y = Math.round(_loc4_.y / 12);
            _loc6_ = Math.round(_loc3_.width / 12);
            _loc7_ = Math.round(_loc3_.height / 12);
            drawArea.graphics.beginFill(13689588);
            drawArea.graphics.drawRect(_loc5_.x - _loc6_ / 2,_loc5_.y - _loc7_,_loc6_,_loc7_);
            drawArea.graphics.endFill();
            _loc2_++;
         }
      }
      
      internal function drawParkingLot() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.parkingList.length)
         {
            _loc3_ = _loc1_.parkingList[_loc2_].parkingColArea;
            _loc4_ = _loc1_.globalToLocal(_loc1_.parkingList[_loc2_].localToGlobal(new Point(_loc3_.x,_loc3_.y)));
            _loc5_ = new Point();
            _loc5_.x = Math.round(_loc4_.x / 12);
            _loc5_.y = Math.round(_loc4_.y / 12);
            _loc6_ = Math.round(_loc3_.width / 12);
            _loc7_ = Math.round(_loc3_.height / 12);
            drawArea.graphics.beginFill(15527148);
            drawArea.graphics.drawRect(_loc5_.x - _loc6_ / 2,_loc5_.y - _loc7_,_loc6_,_loc7_);
            drawArea.graphics.endFill();
            _loc2_++;
         }
      }
      
      internal function drawCar() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.carList.length)
         {
            if(_loc1_.carList[_loc2_].parent != null && _loc1_.carList[_loc2_].parent.scaleX >= 1)
            {
               _loc3_ = _loc1_.carList[_loc2_];
               _loc4_ = new Point();
               _loc5_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc4_.x = Math.round(_loc5_.x / 12);
               _loc4_.y = Math.round(_loc5_.y / 12);
               _loc6_ = Math.round(_loc3_.width / 12);
               _loc7_ = Math.round(_loc3_.carHeight / 12);
               drawArea.graphics.beginFill(_loc3_.colorCode);
               drawArea.graphics.drawRoundRect(_loc4_.x - _loc6_ / 2,_loc4_.y - _loc7_,_loc6_,_loc7_,5,5);
               drawArea.graphics.endFill();
            }
            _loc2_++;
         }
      }
      
      internal function drawEscalator() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.escalatorList.length)
         {
            _loc3_ = _loc1_.escalatorList[_loc2_];
            _loc4_ = new Point();
            _loc5_ = new Point();
            _loc6_ = _loc1_.globalToLocal(_loc3_.lowerPosition.parent.localToGlobal(new Point(_loc3_.lowerPosition.x,_loc3_.lowerPosition.y)));
            _loc7_ = _loc1_.globalToLocal(_loc3_.upperPosition.parent.localToGlobal(new Point(_loc3_.upperPosition.x,_loc3_.upperPosition.y)));
            _loc4_.x = Math.round(_loc6_.x / 12);
            _loc4_.y = Math.round(_loc6_.y / 12);
            _loc5_.x = Math.round(_loc7_.x / 12);
            _loc5_.y = Math.round(_loc7_.y / 12);
            drawArea.graphics.beginFill(0);
            drawArea.graphics.moveTo(_loc4_.x - 1,_loc4_.y);
            drawArea.graphics.lineTo(_loc5_.x - 1,_loc5_.y);
            drawArea.graphics.lineTo(_loc5_.x + 1,_loc5_.y);
            drawArea.graphics.lineTo(_loc4_.x + 1,_loc4_.y);
            drawArea.graphics.endFill();
            _loc2_++;
         }
      }
      
      internal function drawVisitor() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.visitorList.length)
         {
            _loc3_ = _loc1_.visitorList[_loc2_];
            if(!(Boolean(_loc3_.visiting) || Boolean(_loc3_.rideElevator) || Boolean(_loc3_.rideCar)))
            {
               _loc4_ = new Point();
               _loc5_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc4_.x = Math.round(_loc5_.x / 12);
               _loc4_.y = Math.round(_loc5_.y / 12);
               _loc6_ = 2;
               _loc7_ = 3;
               drawArea.graphics.beginFill(16777215);
               drawArea.graphics.drawRoundRect(_loc4_.x - _loc6_ / 2,_loc4_.y - _loc7_,_loc6_,_loc7_,2,1);
               drawArea.graphics.endFill();
            }
            _loc2_++;
         }
      }
      
      internal function drawSpecialVisitor() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.visitorSpecialList.length)
         {
            _loc3_ = _loc1_.visitorSpecialList[_loc2_];
            if(!(Boolean(_loc3_.visiting) || Boolean(_loc3_.rideElevator) || Boolean(_loc3_.rideCar)))
            {
               _loc4_ = new Point();
               _loc5_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc4_.x = Math.round(_loc5_.x / 12);
               _loc4_.y = Math.round(_loc5_.y / 12);
               _loc6_ = 2;
               _loc7_ = 3;
               drawArea.graphics.beginFill(13182896);
               drawArea.graphics.drawRoundRect(_loc4_.x - _loc6_ / 2,_loc4_.y - _loc7_,_loc6_,_loc7_,2,1);
               drawArea.graphics.endFill();
            }
            _loc2_++;
         }
      }
      
      internal function drawVillain() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.visitorVillainList.length)
         {
            _loc3_ = _loc1_.visitorVillainList[_loc2_];
            if(!(Boolean(_loc3_.visiting) || Boolean(_loc3_.rideElevator)))
            {
               _loc4_ = new Point();
               _loc5_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc4_.x = Math.round(_loc5_.x / 12);
               _loc4_.y = Math.round(_loc5_.y / 12);
               _loc6_ = 2;
               _loc7_ = 3;
               drawArea.graphics.beginFill(15956072);
               drawArea.graphics.drawRoundRect(_loc4_.x - _loc6_ / 2,_loc4_.y - _loc7_,_loc6_,_loc7_,2,1);
               drawArea.graphics.endFill();
            }
            _loc2_++;
         }
      }
      
      internal function drawJanitor() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.janitorList.length)
         {
            _loc3_ = _loc1_.janitorList[_loc2_];
            if(!(Boolean(_loc3_.rideElevator) || Boolean(_loc3_.inHome)))
            {
               _loc4_ = new Point();
               _loc5_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc4_.x = Math.round(_loc5_.x / 12);
               _loc4_.y = Math.round(_loc5_.y / 12);
               _loc6_ = 2;
               _loc7_ = 3;
               drawArea.graphics.beginFill(3507218);
               drawArea.graphics.drawRoundRect(_loc4_.x - _loc6_ / 2,_loc4_.y - _loc7_,_loc6_,_loc7_,2,1);
               drawArea.graphics.endFill();
            }
            _loc2_++;
         }
      }
      
      internal function drawElectrician() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.electricianList.length)
         {
            _loc3_ = _loc1_.electricianList[_loc2_];
            if(!(Boolean(_loc3_.rideElevator) || Boolean(_loc3_.repairing) || Boolean(_loc3_.inHome)))
            {
               _loc4_ = new Point();
               _loc5_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc4_.x = Math.round(_loc5_.x / 12);
               _loc4_.y = Math.round(_loc5_.y / 12);
               _loc6_ = 2;
               _loc7_ = 3;
               drawArea.graphics.beginFill(15979300);
               drawArea.graphics.drawRoundRect(_loc4_.x - _loc6_ / 2,_loc4_.y - _loc7_,_loc6_,_loc7_,2,1);
               drawArea.graphics.endFill();
            }
            _loc2_++;
         }
      }
      
      internal function drawBandit() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.banditList.length)
         {
            _loc3_ = _loc1_.banditList[_loc2_];
            if(!(Boolean(_loc3_.rideElevator) || Boolean(_loc3_.stealing)) && !_loc3_.hiding)
            {
               _loc4_ = new Point();
               _loc5_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc4_.x = Math.round(_loc5_.x / 12);
               _loc4_.y = Math.round(_loc5_.y / 12);
               _loc6_ = 2;
               _loc7_ = 3;
               drawArea.graphics.beginFill(9443079);
               drawArea.graphics.drawRoundRect(_loc4_.x - _loc6_ / 2,_loc4_.y - _loc7_,_loc6_,_loc7_,2,1);
               drawArea.graphics.endFill();
            }
            _loc2_++;
         }
      }
      
      internal function drawSecurity() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc1_:* = _world;
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_.securityList.length)
         {
            _loc3_ = _loc1_.securityList[_loc2_];
            if(!(Boolean(_loc3_.rideElevator) || Boolean(_loc3_.examine) || Boolean(_loc3_.inHome)))
            {
               _loc4_ = new Point();
               _loc5_ = _loc1_.globalToLocal(_loc3_.parent.localToGlobal(new Point(_loc3_.x,_loc3_.y)));
               _loc4_.x = Math.round(_loc5_.x / 12);
               _loc4_.y = Math.round(_loc5_.y / 12);
               _loc6_ = 2;
               _loc7_ = 3;
               drawArea.graphics.beginFill(2372458);
               drawArea.graphics.drawRoundRect(_loc4_.x - _loc6_ / 2,_loc4_.y - _loc7_,_loc6_,_loc7_,2,1);
               drawArea.graphics.endFill();
            }
            _loc2_++;
         }
      }
      
      internal function UpdateFrame(param1:Event) : void
      {
         frameArea.graphics.clear();
         var _loc2_:* = _world;
         var _loc3_:* = _loc2_.globalToLocal(new Point(0,0));
         framePos.x = _loc3_.x / 12;
         framePos.y = _loc3_.y / 12;
         var _loc4_:* = _loc2_.globalToLocal(new Point(theRoot.globalMask.width,_loc2_.bottomPosition));
         framePos2.x = _loc4_.x / 12;
         framePos2.y = _loc4_.y / 12;
         frameArea.graphics.lineStyle(1,65280);
         frameArea.graphics.moveTo(framePos.x,framePos.y);
         frameArea.graphics.lineTo(framePos2.x,framePos.y);
         frameArea.graphics.lineTo(framePos2.x,framePos2.y);
         frameArea.graphics.lineTo(framePos.x,framePos2.y);
         frameArea.graphics.lineTo(framePos.x,framePos.y);
      }
   }
}

