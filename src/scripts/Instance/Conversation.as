package Instance
{
   import Instance.events.*;
   import Instance.ui.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class Conversation
   {
      
      internal var speaker1:MovieClip;
      
      internal var speaker2:MovieClip;
      
      internal var sentenceList:* = new Array();
      
      internal var speakerList:* = new Array();
      
      internal var tipsList:* = new Array();
      
      internal var delayList:* = new Array();
      
      internal var _world:MovieClip;
      
      internal var bubbleText:MovieClip;
      
      internal var _inTerrace:MovieClip;
      
      public function Conversation(param1:MovieClip, param2:MovieClip)
      {
         super();
         speaker1 = param1;
         speaker2 = param2;
         bubbleText = null;
      }
      
      public function addText(param1:String, param2:MovieClip, param3:String = null, param4:Number = 5) : void
      {
         sentenceList.push(param1);
         speakerList.push(param2);
         tipsList.push(param3);
         delayList.push(param4);
      }
      
      public function run() : void
      {
         if(_world != null)
         {
            _world.addEventListener(ShopGameEvent.UPDATE,runConversation);
            _world.addEventListener(Event.REMOVED_FROM_STAGE,worldIsRemove);
         }
      }
      
      internal function worldIsRemove(param1:Event) : void
      {
         var _loc2_:* = speaker1.friendList.indexOf(speaker1.meetFriend);
         if(_loc2_ in speaker1.friendList)
         {
            speaker1.friendList.splice(_loc2_,1);
            if(!speaker1.walk)
            {
               speaker1.walk = true;
            }
         }
         speaker1.meetFriend = null;
         _loc2_ = speaker2.friendList.indexOf(speaker2.meetFriend);
         if(_loc2_ in speaker2.friendList)
         {
            speaker2.friendList.splice(_loc2_,1);
            if(!speaker2.walk)
            {
               speaker2.walk = true;
            }
         }
         speaker2.meetFriend = null;
         if(_inTerrace != null)
         {
            _inTerrace.hasConversation = false;
         }
         _world.removeEventListener(ShopGameEvent.UPDATE,runConversation);
         _world.removeEventListener(Event.REMOVED_FROM_STAGE,worldIsRemove);
      }
      
      internal function createBubbleText() : void
      {
         var _loc1_:* = undefined;
         if(sentenceList.length > 0 && speakerList.length > 0)
         {
            if(_world != null && speakerList[0].parent != null)
            {
               bubbleText = new LegendDialogTextBox();
               _loc1_ = _world.globalToLocal(speakerList[0].parent.localToGlobal(new Point(speakerList[0].x,speakerList[0].y)));
               bubbleText.x = _loc1_.x;
               bubbleText.y = _loc1_.y - speakerList[0].hitBody.height;
               bubbleText.animate = true;
               bubbleText.text = sentenceList[0];
               bubbleText.relation = speakerList[0];
               if(tipsList[0] != null)
               {
                  _world.theRoot.addNewTips(tipsList[0]);
               }
               _world.containerConversation.addChild(bubbleText);
            }
            else
            {
               bubbleText = null;
            }
         }
         else
         {
            bubbleText = null;
         }
      }
      
      internal function runConversation(param1:ShopGameEvent) : void
      {
         var _loc2_:* = undefined;
         if(!(Boolean(speaker1.walk) || Boolean(speaker2.walk)))
         {
            if(bubbleText == null)
            {
               createBubbleText();
               if(bubbleText == null)
               {
                  _loc2_ = speaker1.friendList.indexOf(speaker1.meetFriend);
                  if(_loc2_ in speaker1.friendList)
                  {
                     speaker1.friendList.splice(_loc2_,1);
                     if(!speaker1.insideBooth)
                     {
                        if(!speaker1.walk)
                        {
                           speaker1.walk = true;
                        }
                     }
                  }
                  speaker1.meetFriend = null;
                  _loc2_ = speaker2.friendList.indexOf(speaker2.meetFriend);
                  if(_loc2_ in speaker2.friendList)
                  {
                     speaker2.friendList.splice(_loc2_,1);
                     if(!speaker2.insideBooth)
                     {
                        if(!speaker2.walk)
                        {
                           speaker2.walk = true;
                        }
                     }
                  }
                  speaker2.meetFriend = null;
                  if(_inTerrace != null)
                  {
                     _inTerrace.hasConversation = false;
                  }
                  _world.removeEventListener(ShopGameEvent.UPDATE,runConversation);
               }
            }
            else if(bubbleText.getShownText().length >= bubbleText.text.length)
            {
               if(delayList[0]-- <= 0)
               {
                  sentenceList.shift();
                  speakerList.shift();
                  tipsList.shift();
                  delayList.shift();
                  bubbleText.parent.removeChild(bubbleText);
                  createBubbleText();
               }
            }
         }
      }
      
      public function set world(param1:MovieClip) : void
      {
         _world = param1;
      }
      
      public function set inTerrace(param1:MovieClip) : void
      {
         _inTerrace = param1;
         if(_inTerrace != null)
         {
            _inTerrace.hasConversation = true;
            _inTerrace.addEventListener(BoothEvent.DESTROYED,terraceIsDestroyed);
         }
      }
      
      internal function terraceIsDestroyed(param1:BoothEvent) : void
      {
         var _loc2_:* = speaker1.friendList.indexOf(speaker1.meetFriend);
         if(_loc2_ in speaker1.friendList)
         {
            speaker1.friendList.splice(_loc2_,1);
            if(!speaker1.walk)
            {
               speaker1.walk = true;
            }
         }
         speaker1.meetFriend = null;
         _loc2_ = speaker2.friendList.indexOf(speaker2.meetFriend);
         if(_loc2_ in speaker2.friendList)
         {
            speaker2.friendList.splice(_loc2_,1);
            if(!speaker2.walk)
            {
               speaker2.walk = true;
            }
         }
         speaker2.meetFriend = null;
         if(_inTerrace != null)
         {
            _inTerrace.hasConversation = false;
         }
         _world.removeEventListener(ShopGameEvent.UPDATE,runConversation);
      }
   }
}

