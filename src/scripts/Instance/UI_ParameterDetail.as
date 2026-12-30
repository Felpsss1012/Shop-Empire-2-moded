package Instance
{
   import Instance.events.*;
   import Instance.ui.*;
   import flash.display.*;
   import flash.events.*;
   import flash.text.TextField;
   
   public class UI_ParameterDetail extends MovieClip
   {
      
      public var vComment5:TextField;
      
      public var paramButton7:MovieClip;
      
      public var detailBox3:MovieClip;
      
      public var paramButton6:MovieClip;
      
      public var detailBox0:MovieClip;
      
      public var paramButton5:MovieClip;
      
      public var detailBox1:MovieClip;
      
      public var pageInfo:TextField;
      
      public var tabBarJanitor:TabbarJanitor;
      
      public var detailBox6:MovieClip;
      
      public var paramButton4:MovieClip;
      
      public var prevPageButton:SimpleButton;
      
      public var arrowPos:MovieClip;
      
      public var hallDetail:MovieClip;
      
      public var tabBarHall:Tabbarhall;
      
      public var detailBox7:MovieClip;
      
      public var paramButton3:MovieClip;
      
      public var tabBarSpecialVisitor:Tabbar;
      
      public var tabBarEntertainer:TabbarEntertainer;
      
      public var paramButton2:MovieClip;
      
      public var detailBox4:MovieClip;
      
      public var nextPageButton:SimpleButton;
      
      public var btnClose:SimpleButton;
      
      public var paramButton1:MovieClip;
      
      public var detailBox5:MovieClip;
      
      public var paramButton0:MovieClip;
      
      public var workTimeArea5:MovieClip;
      
      public var workTimeArea4:MovieClip;
      
      public var tabBarFacility:Tabbarfacility;
      
      public var tabBarVillainVisitor:Tabbar;
      
      public var workTimeArea7:MovieClip;
      
      public var tabBarFoodCenter:Tabbarfoodstore;
      
      public var vComment2:TextField;
      
      public var workTimeArea6:MovieClip;
      
      public var tabBarGeneralStore:Tabbargeneralstore;
      
      public var tabBarEntertainment:Tabbarentertainment;
      
      public var vComment3:TextField;
      
      public var workTimeArea1:MovieClip;
      
      public var vComment0:TextField;
      
      public var workTimeArea0:MovieClip;
      
      public var vComment1:TextField;
      
      public var workTimeArea3:MovieClip;
      
      public var vComment6:TextField;
      
      public var workTimeArea2:MovieClip;
      
      public var tabBarNormalVisitor:Tabbar;
      
      public var vComment7:TextField;
      
      public var tabBarElectrician:TabbarElectrician;
      
      public var tabBarSecurity:TabbarSecurity;
      
      public var vComment4:TextField;
      
      public var detailBox2:MovieClip;
      
      internal var tabBarList:Array = new Array();
      
      internal var _detailBoxList:Array = new Array();
      
      internal var _world:MovieClip;
      
      internal var _category:int;
      
      internal var _page:int;
      
      internal var _maxPage:int = 1;
      
      public function UI_ParameterDetail()
      {
         var _loc2_:* = undefined;
         super();
         var _loc1_:* = 0;
         while(_loc1_ < numChildren)
         {
            _loc2_ = getChildAt(_loc1_);
            if(_loc2_ as TabBar)
            {
               if(tabBarList.length <= 0)
               {
                  _loc2_.active = true;
               }
               else
               {
                  _loc2_.active = false;
               }
               _loc2_.addEventListener(MouseEvent.CLICK,tabBarOnClick);
               tabBarList.push(_loc2_);
            }
            if(_loc2_ as SimpleButton)
            {
               _loc2_.tabEnabled = false;
            }
            _loc1_++;
         }
         nextPageButton.addEventListener(MouseEvent.CLICK,nextPageButtonOnClick);
         prevPageButton.addEventListener(MouseEvent.CLICK,prevPageButtonOnClick);
         _category = 0;
         _page = 0;
      }
      
      internal function nextPageButtonOnClick(param1:MouseEvent) : void
      {
         dispatchEvent(new ParameterDetailEvent(ParameterDetailEvent.CHANGE_PAGE,_page + 1));
      }
      
      internal function prevPageButtonOnClick(param1:MouseEvent) : void
      {
         dispatchEvent(new ParameterDetailEvent(ParameterDetailEvent.CHANGE_PAGE,_page - 1));
      }
      
      internal function tabBarOnClick(param1:MouseEvent) : *
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = 0;
         while(_loc3_ < tabBarList.length)
         {
            tabBarList[_loc3_].active = tabBarList[_loc3_] == _loc2_;
            _loc3_++;
         }
         dispatchEvent(new ParameterDetailEvent(ParameterDetailEvent.CHANGE_CATEGORY,tabBarList.indexOf(_loc2_)));
      }
      
      public function set world(param1:MovieClip) : void
      {
         _world = param1;
      }
      
      public function get world() : MovieClip
      {
         return _world;
      }
      
      public function set category(param1:int) : void
      {
         _category = param1;
         var _loc2_:* = 0;
         while(_loc2_ < tabBarList.length)
         {
            if(_loc2_ == _category)
            {
               tabBarList[_loc2_].active = true;
            }
            else
            {
               tabBarList[_loc2_].active = false;
            }
            _loc2_++;
         }
      }
      
      public function get category() : int
      {
         return _category;
      }
      
      public function set page(param1:int) : void
      {
         _page = param1;
      }
      
      public function get page() : int
      {
         return _page;
      }
      
      public function set maxPage(param1:int) : void
      {
         _maxPage = param1;
      }
      
      public function get maxPage() : int
      {
         return _maxPage;
      }
      
      public function set detailBoxList(param1:Array) : void
      {
         _detailBoxList = param1;
      }
      
      public function get detailBoxList() : Array
      {
         return _detailBoxList;
      }
   }
}

