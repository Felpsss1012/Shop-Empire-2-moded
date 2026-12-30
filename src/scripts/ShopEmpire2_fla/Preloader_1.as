package ShopEmpire2_fla
{
   import adobe.utils.*;
   import fl.motion.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol157")]
   public dynamic class Preloader_1 extends MovieClip
   {
      
      public var satpam:MovieClip;
      
      public var drawArea:MovieClip;
      
      public var people1:MovieClip;
      
      public var people2:MovieClip;
      
      public var people3:MovieClip;
      
      public var people4:MovieClip;
      
      public var people5:MovieClip;
      
      public var people6:MovieClip;
      
      public var people7:MovieClip;
      
      public var bandit:MovieClip;
      
      public var people8:MovieClip;
      
      public var people9:MovieClip;
      
      public var sky:MovieClip;
      
      public var people10:MovieClip;
      
      public var gamesfreeLogo:MovieClip;
      
      public var preloadPercent:*;
      
      public var peopleList:*;
      
      public var peopleInQueue:Array;
      
      public var peoplePos:Array;
      
      public var exitPeople:Object;
      
      public var date:*;
      
      public var skyPercent:*;
      
      public var skyColor:*;
      
      public var cTrans:*;
      
      public function Preloader_1()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function peopleModel() : void
      {
         var _loc1_:* = 0;
         while(_loc1_ < peopleList.length)
         {
            peopleList[_loc1_].gotoAndStop((_loc1_ + 1) * 2 - 1);
            peoplePos.push(peopleList[_loc1_].x);
            _loc1_++;
         }
         peoplePos.push(bandit.x);
      }
      
      public function shufflePeople() : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = peopleList.concat();
         while(_loc1_.length > 0)
         {
            _loc3_ = Math.floor(Math.random() * _loc1_.length);
            _loc4_ = _loc1_.splice(_loc3_,1);
            peopleInQueue.push(_loc4_[0]);
         }
         peopleInQueue.push(bandit);
         var _loc2_:* = 0;
         while(_loc2_ < peopleInQueue.length)
         {
            peopleInQueue[_loc2_].x = peoplePos[_loc2_];
            _loc2_++;
         }
      }
      
      public function checkPercent(param1:Event) : void
      {
         var _loc3_:* = undefined;
         if(exitPeople == null)
         {
            if(100 - (peopleInQueue.length - 2) * 10 <= preloadPercent)
            {
               _loc3_ = peopleInQueue.shift();
               if(_loc3_.currentFrame % 2 != 0)
               {
                  _loc3_.gotoAndStop(_loc3_.currentFrame + 1);
               }
               exitPeople = _loc3_;
               exitPeople.addEventListener(Event.ENTER_FRAME,removeFromQueue);
               satpam.gotoAndStop(3);
            }
         }
         var _loc2_:* = 0;
         while(_loc2_ < peopleInQueue.length)
         {
            if(peopleInQueue[_loc2_].x < peoplePos[_loc2_])
            {
               peopleInQueue[_loc2_].x += 2;
               if(peopleInQueue[_loc2_].currentFrame % 2 != 0)
               {
                  peopleInQueue[_loc2_].gotoAndStop(peopleInQueue[_loc2_].currentFrame + 1);
               }
            }
            else if(peopleInQueue[_loc2_].currentFrame % 2 == 0)
            {
               peopleInQueue[_loc2_].gotoAndStop(peopleInQueue[_loc2_].currentFrame - 1);
            }
            _loc2_++;
         }
         if(bandit.x >= peoplePos[0])
         {
            removeEventListener(Event.ENTER_FRAME,checkPercent);
            bandit.scaleX = -1;
            bandit.gotoAndStop(2);
            satpam.gotoAndStop(2);
            addEventListener(Event.ENTER_FRAME,beginingStartGame);
         }
      }
      
      public function beginingStartGame(param1:Event) : void
      {
         var _loc2_:* = undefined;
         if(bandit.parent != null)
         {
            bandit.x -= 6;
            if(bandit.x <= -20)
            {
               bandit.parent.removeChild(bandit);
            }
         }
         if(satpam.parent != null)
         {
            satpam.x -= 6;
            if(satpam.x <= -20)
            {
               satpam.parent.removeChild(satpam);
            }
         }
         if(bandit.parent == null && satpam.parent == null)
         {
            removeEventListener(Event.ENTER_FRAME,beginingStartGame);
            _loc2_ = this.parent;
            _loc2_.nextFrame();
         }
      }
      
      public function removeFromQueue(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         _loc2_.x += 3;
         if(_loc2_.x >= drawArea.width - 90 && peopleInQueue.length >= 0 && peopleInQueue[0].currentFrame % 2 != 0)
         {
            if(_loc2_ == exitPeople)
            {
               exitPeople = null;
            }
         }
         if(_loc2_.x >= drawArea.width + 5)
         {
            _loc2_.removeEventListener(Event.ENTER_FRAME,removeFromQueue);
            _loc2_.parent.removeChild(_loc2_);
         }
      }
      
      public function linkToGamesfree(param1:MouseEvent) : void
      {
         var _loc2_:URLRequest = new URLRequest("http://www.gamesfree.com");
         navigateToURL(_loc2_,"_blank");
      }
      
      internal function frame1() : *
      {
         preloadPercent = 0;
         peopleList = new Array();
         peopleList.push(people1);
         peopleList.push(people2);
         peopleList.push(people3);
         peopleList.push(people4);
         peopleList.push(people5);
         peopleList.push(people6);
         peopleList.push(people7);
         peopleList.push(people8);
         peopleList.push(people9);
         peopleList.push(people10);
         peopleInQueue = new Array();
         peoplePos = new Array();
         bandit.gotoAndStop(1);
         satpam.gotoAndStop(1);
         peopleModel();
         shufflePeople();
         date = new Date();
         skyPercent = 1;
         if(date.hours >= 7 && date.hours < 17)
         {
            skyPercent = 1;
         }
         else if(date.hours >= 19 && date.hours < 5)
         {
            skyPercent = 0;
         }
         else if(date.hours >= 5 && date.hours < 7)
         {
            if(date.hours == 5)
            {
               skyPercent = date.minutes / 120;
            }
            else
            {
               skyPercent = (date.minutes + 60) / 120;
            }
         }
         else if(date.hours >= 17 && date.hours < 19)
         {
            if(date.hours == 17)
            {
               skyPercent = (120 - date.minutes) / 120;
            }
            else
            {
               skyPercent = (60 - date.minutes) / 120;
            }
         }
         skyColor = Color.interpolateColor(1975592,9884669,skyPercent);
         cTrans = new ColorTransform();
         cTrans.color = skyColor;
         sky.transform.colorTransform = cTrans;
         gamesfreeLogo.buttonMode = true;
         gamesfreeLogo.addEventListener(MouseEvent.CLICK,linkToGamesfree);
         addEventListener(Event.ENTER_FRAME,checkPercent);
      }
   }
}

