package
{
   import Instance.UI_ParameterDetail;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3037")]
   public dynamic class UI_VisitorDetailInformation extends UI_ParameterDetail
   {
      
      public var currentList:Array;
      
      public var visitorCommentList:*;
      
      public function UI_VisitorDetailInformation()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function disableVisitorListMouseEnabled() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < visitorCommentList.length)
         {
            visitorCommentList[_loc1_].mouseEnabled = false;
            _loc1_++;
         }
      }
      
      public function InitializePage(param1:Event) : void
      {
         readCategory();
         addEventListener(Event.ENTER_FRAME,UpdateFrame);
         addEventListener(Event.REMOVED_FROM_STAGE,removePage);
      }
      
      public function changeCategory(param1:ParameterDetailEvent) : void
      {
         if(this.category != param1.param)
         {
            this.category = param1.param;
            this.page = 0;
            readCategory();
         }
      }
      
      public function changePage(param1:ParameterDetailEvent) : void
      {
         if(this.page != param1.param)
         {
            if(param1.param < 0)
            {
               this.page = this.maxPage - 1;
            }
            else if(param1.param >= this.maxPage)
            {
               this.page = 0;
            }
            else
            {
               this.page = param1.param;
            }
         }
         readCategory();
      }
      
      public function checkPageAndCategory(param1:ShopGameEvent) : void
      {
         readCategory();
      }
      
      public function readCategory() : void
      {
         var _loc3_:* = undefined;
         var _loc1_:Array = new Array();
         if(this.category == 0)
         {
            _loc1_ = world.visitorList.concat();
         }
         else if(this.category == 1)
         {
            _loc1_ = world.visitorSpecialList.concat();
         }
         else if(this.category == 2)
         {
            _loc1_ = world.visitorVillainList.concat();
         }
         this.maxPage = Math.max(Math.ceil(_loc1_.length / detailBoxList.length),1);
         if(this.page >= this.maxPage)
         {
            this.page = this.maxPage - 1;
         }
         currentList = [];
          var _loc2_:* = 0;
          while(_loc2_ < detailBoxList.length)
          {
             detailBoxList[_loc2_].removeEventListener(MouseEvent.CLICK,detailBoxOnClick);
             _loc3_ = _loc2_ + this.page * detailBoxList.length;
             if(_loc3_ < _loc1_.length)
             {
                detailBoxList[_loc2_].visible = true;
                detailBoxList[_loc2_].addEventListener(MouseEvent.CLICK,detailBoxOnClick);
                currentList.push(_loc1_[_loc3_]);
             }
             else
             {
                detailBoxList[_loc2_].visible = false;
                currentList.push(null);
             }
             visitorCommentList[_loc2_].visible = detailBoxList[_loc2_].visible;
             _loc2_++;
          }
         pageInfo.text = this.page + 1 + "/" + this.maxPage;
         nextPageButton.visible = this.maxPage > 1;
         prevPageButton.visible = this.maxPage > 1;
      }
      
      public function detailBoxOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = detailBoxList.indexOf(param1.currentTarget);
         if(_loc2_ in currentList)
         {
            currentList[_loc2_].dispatchEvent(new VisitorEvent(VisitorEvent.VISITOR_CLICK));
         }
      }
      
      public function UpdateFrame(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = 0;
         while(_loc2_ < currentList.length)
         {
            if (currentList[_loc2_] && detailBoxList[_loc2_].visible)
            {
               if(detailBoxList[_loc2_].cropContainer.getChildByName("CroppedImage") != null)
               {
                  detailBoxList[_loc2_].cropContainer.removeChild(detailBoxList[_loc2_].cropContainer.getChildByName("CroppedImage"));
               }
               _loc3_ = Utility.crop(currentList[_loc2_],-45,-60,90,80);
               _loc3_.name = "CroppedImage";
               _loc4_ = currentList[_loc2_].localToGlobal(new Point(-1,0)).x;
               _loc5_ = currentList[_loc2_].localToGlobal(new Point(1,0)).x;
               if(_loc4_ > _loc5_)
               {
                  _loc3_.scaleX = -1;
               }
               else
               {
                  _loc3_.scaleX = 1;
               }
               _loc3_.x = 5 + _loc3_.width * Math.max(-1 * _loc3_.scaleX,0);
               _loc3_.y = 4;
               _loc3_.transform.colorTransform = currentList[_loc2_].transform.colorTransform;
               detailBoxList[_loc2_].cropContainer.addChild(_loc3_);
               detailBoxList[_loc2_].visitorName.text = currentList[_loc2_].visitorName;
               detailBoxList[_loc2_].currentCashText.text = "$" + Utility.numberToMoney(currentList[_loc2_].currentCash);
               if(detailBoxList[_loc2_].statificationMeter.currentFrame != currentList[_loc2_].statification + 1)
               {
                  detailBoxList[_loc2_].statificationMeter.gotoAndStop(currentList[_loc2_].statification + 1);
               }
               visitorCommentList[_loc2_].text = currentList[_loc2_].visitorComment.replace(/&sp/g," ");
               
               
               // 9.1: perfil anexado ao nome (o box nao tem campo proprio para perfil)
               var _profName:String = "";
               if (currentList[_loc2_]._consumerProfile >= 0 && currentList[_loc2_]._consumerProfile < 4)
               {
                  var _profNames:Array = ["Família", "Trabalhador", "Turista", "Luxo"];
                  _profName = " [" + _profNames[currentList[_loc2_]._consumerProfile] + "]";
               }
               detailBoxList[_loc2_].visitorName.text = currentList[_loc2_].visitorName + _profName;
            }
            _loc2_++;
         }
      }
      
      public function closeTheDetail(param1:MouseEvent) : void
      {
         world.main.GameInterface.deactiveAllDetailButton();
         world.main.GameInterface.hideDetail();
      }
      
      public function removePage(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,UpdateFrame);
         removeEventListener(Event.REMOVED_FROM_STAGE,removePage);
      }
      
      internal function frame1() : *
      {
         tabBarNormalVisitor.setText("NORMAL");
         tabBarSpecialVisitor.setText("SPECIAL");
         tabBarVillainVisitor.setText("VILLAIN");
         pageInfo.mouseEnabled = false;
         currentList = new Array();
         detailBoxList.push(detailBox0);
         detailBoxList.push(detailBox1);
         detailBoxList.push(detailBox2);
         detailBoxList.push(detailBox3);
         detailBoxList.push(detailBox4);
         detailBoxList.push(detailBox5);
         detailBoxList.push(detailBox6);
         detailBoxList.push(detailBox7);
         visitorCommentList = new Array();
         visitorCommentList.push(vComment0);
         visitorCommentList.push(vComment1);
         visitorCommentList.push(vComment2);
         visitorCommentList.push(vComment3);
         visitorCommentList.push(vComment4);
         visitorCommentList.push(vComment5);
         visitorCommentList.push(vComment6);
         visitorCommentList.push(vComment7);
         disableVisitorListMouseEnabled();
         addEventListener(Event.ADDED_TO_STAGE,InitializePage);
         addEventListener(ParameterDetailEvent.CHANGE_CATEGORY,changeCategory);
         addEventListener(ParameterDetailEvent.CHANGE_PAGE,changePage);
         this.world.addEventListener(ShopGameEvent.VISITOR_ARRIVE,checkPageAndCategory);
         this.world.addEventListener(ShopGameEvent.VISITOR_LEAVE,checkPageAndCategory);
         btnClose.addEventListener(MouseEvent.CLICK,closeTheDetail);
      }
   }
}