package ShopEmpire2_fla
{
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol681")]
   public dynamic class Menu_137 extends MovieClip
   {
      
      public var gameTime:TextField;
      
      public var shineSlot:MovieClip;
      
      public var slotNotice:TextField;
      
      public var saveTime:TextField;
      
      public var saveDate:TextField;
      
      public var playerName:TextField;
      
      public var i:*;
      
      public var temp:*;
      
      public function Menu_137()
      {
         super();
         addFrameScript(0,frame1,1,frame2);
      }
      
      public function setTextSlot(param1:*) : Boolean
      {
         var saveDateTime:* = undefined;
         var saveData:* = param1;
         var temp:* = true;
         try
         {
            playerName.text = saveData.data.playerName;
            gameTime.text = Utility.timeStringConversion(saveData.data.gameHour,saveData.data.gameMinute) + "\nDay(" + saveData.data.dayPass + ")";
            saveDateTime = saveData.data.saveTime;
            saveDate.text = saveDateTime.date + "-" + Utility.numberToDate(saveDateTime.month) + "-" + saveDateTime.fullYear;
            saveTime.text = Utility.timeStringConversion(saveDateTime.hours,saveDateTime.minutes);
         }
         catch(e:Error)
         {
            temp = false;
         }
         return temp;
      }
      
      internal function frame1() : *
      {
         this.buttonMode = true;
         this.tabEnabled = false;
         shineSlot.mouseEnabled = false;
         shineSlot.stop();
         i = 0;
         while(i < numChildren)
         {
            temp = getChildAt(i);
            if(temp as TextField)
            {
               temp.mouseEnabled = false;
            }
            var _loc2_:Number = i + 1;
            i = _loc2_;
         }
      }
      
      internal function frame2() : *
      {
         this.buttonMode = true;
         this.tabEnabled = false;
         shineSlot.mouseEnabled = false;
         shineSlot.stop();
      }
   }
}

