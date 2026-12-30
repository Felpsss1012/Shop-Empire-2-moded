package Instance
{
   import Instance.constant.*;
   import Instance.events.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import greensock.TweenLite;
   
   public class AchievementPage extends MovieClip
   {
      
      public var achieve_mall_rulers:MovieClip;
      
      public var achieve_cool_janitors:MovieClip;
      
      public var achieve_punish_indiscipliner:MovieClip;
      
      public var achieve_the_billionaire:MovieClip;
      
      public var achieve_entrepreneur:MovieClip;
      
      public var achieve_the_director:MovieClip;
      
      public var achieve_your_highness:MovieClip;
      
      public var achievementNotice:TextField;
      
      public var achieve_super_mall:MovieClip;
      
      public var btnClose:SimpleButton;
      
      public var achieve_the_dream_team:MovieClip;
      
      public var cloneNotice:TextField;
      
      public var achieve_super_developer:MovieClip;
      
      public var achieve_awesome_security:MovieClip;
      
      public var achieve_celebration:MovieClip;
      
      public var achieve_independent_mall:MovieClip;
      
      public var achieve_the_shiek:MovieClip;
      
      public var achieve_ultimate_restaurant:MovieClip;
      
      public var achieve_on_the_spot:MovieClip;
      
      public var achieve_my_favorite_mall:MovieClip;
      
      public var achieve_what_have_you_done:MovieClip;
      
      public var achieve_nice_to_meet_you:MovieClip;
      
      public var achieve_i_like_being_here:MovieClip;
      
      public var achieve_mall_of_the_month:MovieClip;
      
      public var achieve_perfect_technician:MovieClip;
      
      public var achieve_secret_achievement:MovieClip;
      
      public var maskNotice:MovieClip;
      
      public var achieve_the_romans:MovieClip;
      
      public var achieve_the_millionaire:MovieClip;
      
      public var achieve_trouble_coming:MovieClip;
      
      public var achieve_loser_of_the_years:MovieClip;
      
      public var achieve_thanks_to_segway:MovieClip;
      
      public var achieve_ultimate_mall:MovieClip;
      
      public var achieve_special_mall:MovieClip;
      
      internal var theRoot:Object;
      
      internal var achievementList:Array = new Array();
      
      internal var noticePos:Point = new Point();
      
      public function AchievementPage()
      {
         var _loc2_:* = undefined;
         super();
         var _loc1_:* = 0;
         while(_loc1_ < numChildren)
         {
            _loc2_ = getChildAt(_loc1_);
            if(Boolean(_loc2_ as MovieClip) && _loc2_.name.substr(0,"achieve".length) == "achieve")
            {
               achievementList.push(_loc2_);
               _loc2_.stop();
            }
            _loc1_++;
         }
         cloneNotice.autoSize = TextFieldAutoSize.LEFT;
         cloneNotice.visible = false;
         achievementNotice.autoSize = TextFieldAutoSize.LEFT;
         noticePos = new Point(achievementNotice.x,achievementNotice.y);
         addEventListener(Event.ADDED_TO_STAGE,Initialize);
      }
      
      internal function Initialize(param1:Event) : void
      {
         var _loc2_:* = root;
         theRoot = _loc2_.mainProgram;
         checkAchievementUnlocked();
         theRoot.addEventListener(ShopGameEvent.ACHIEVEMENT_UNLOCKED,updateAchievement);
         TweenLite.from(this,0.5,{
            "alpha":0,
            "scaleX":0,
            "scaleY":0
         });
         addEventListener(Event.REMOVED_FROM_STAGE,removed);
      }
      
      internal function removed(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = 0;
         while(_loc2_ < achievementList.length)
         {
            _loc3_ = achievementList[_loc2_];
            _loc3_.removeEventListener(MouseEvent.MOUSE_OVER,showUnlockedNotification);
            _loc3_.removeEventListener(MouseEvent.MOUSE_OVER,showLockedNotification);
            _loc3_.removeEventListener(MouseEvent.MOUSE_OUT,hideUnlockedNotification);
            _loc3_.removeEventListener(MouseEvent.MOUSE_OUT,hideLockedNotification);
            _loc2_++;
         }
         theRoot.removeEventListener(ShopGameEvent.ACHIEVEMENT_UNLOCKED,updateAchievement);
      }
      
      internal function updateAchievement(param1:ShopGameEvent) : void
      {
         checkAchievementUnlocked();
      }
      
      internal function checkAchievementUnlocked() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(theRoot.achievementData.data.completeAchievement)
         {
            _loc1_ = 0;
            while(_loc1_ < achievementList.length)
            {
               _loc2_ = achievementList[_loc1_];
               _loc3_ = _loc2_.name.substr("achieve_".length).replace(/_/g," ");
               if(theRoot.achievementData.data.completeAchievement.indexOf(_loc3_) >= 0)
               {
                  if(_loc2_.currentFrame != 2)
                  {
                     _loc2_.removeEventListener(MouseEvent.MOUSE_OVER,showLockedNotification);
                     _loc2_.gotoAndStop(2);
                     _loc2_.addEventListener(MouseEvent.MOUSE_OVER,showUnlockedNotification);
                  }
               }
               else
               {
                  _loc2_.gotoAndStop(1);
                  _loc2_.addEventListener(MouseEvent.MOUSE_OVER,showLockedNotification);
               }
               _loc1_++;
            }
         }
      }
      
      internal function showUnlockedNotification(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = _loc2_.name.substr("achieve_".length).replace(/_/g," ");
         var _loc4_:* = AchievementList.getAchievementByName(_loc3_);
         if(_loc4_ != null)
         {
            if(_loc4_.unlockedNotice != null)
            {
               achievementNotice.text = _loc4_.unlockedNotice;
            }
            else
            {
               achievementNotice.text = _loc4_.notice + " (unlocked)";
            }
         }
         checkNoticeWidth();
         _loc2_.transform.colorTransform = new ColorTransform(1,1,1,1,40,40,40,0);
         _loc2_.addEventListener(MouseEvent.MOUSE_OUT,hideUnlockedNotification);
      }
      
      internal function showLockedNotification(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         var _loc3_:* = _loc2_.name.substr("achieve_".length).replace(/_/g," ");
         var _loc4_:* = AchievementList.getAchievementByName(_loc3_);
         if(_loc4_ != null)
         {
            achievementNotice.text = _loc4_.notice;
         }
         checkNoticeWidth();
         _loc2_.addEventListener(MouseEvent.MOUSE_OUT,hideLockedNotification);
      }
      
      internal function hideUnlockedNotification(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         achievementNotice.text = "";
         checkNoticeWidth();
         _loc2_.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         _loc2_.removeEventListener(MouseEvent.MOUSE_OUT,hideUnlockedNotification);
      }
      
      internal function hideLockedNotification(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         achievementNotice.text = "";
         checkNoticeWidth();
         _loc2_.removeEventListener(MouseEvent.MOUSE_OUT,hideLockedNotification);
      }
      
      internal function checkNoticeWidth() : void
      {
         TweenLite.killTweensOf(achievementNotice);
         removeEventListener(Event.ENTER_FRAME,moveNotice);
         achievementNotice.x = noticePos.x;
         achievementNotice.y = noticePos.y;
         if(achievementNotice.width > maskNotice.width)
         {
            cloneNotice.text = achievementNotice.text;
            cloneNotice.visible = true;
            cloneNotice.x = achievementNotice.x + achievementNotice.width + maskNotice.width / 2;
            cloneNotice.y = noticePos.y;
            TweenLite.to(achievementNotice,1.2,{
               "onComplete":addEventListener,
               "onCompleteParams":[Event.ENTER_FRAME,moveNotice]
            });
         }
         else
         {
            cloneNotice.visible = false;
         }
      }
      
      internal function moveNotice(param1:Event) : void
      {
         achievementNotice.x -= 2;
         cloneNotice.x -= 2;
         if(achievementNotice.x + achievementNotice.width <= maskNotice.x)
         {
            achievementNotice.x = cloneNotice.x + cloneNotice.width + maskNotice.width / 2;
         }
         if(cloneNotice.x + cloneNotice.width <= maskNotice.x)
         {
            cloneNotice.x = achievementNotice.x + achievementNotice.width + maskNotice.width / 2;
         }
      }
   }
}

