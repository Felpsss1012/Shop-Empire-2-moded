package ShopEmpire2_fla
{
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2934")]
   public dynamic class UI_DetailBoxBooth_304 extends MovieClip
   {
      
      public var star0:MovieClip;
      
      public var star1:MovieClip;
      
      public var star2:MovieClip;
      
      public var boothFloor:TextField;
      
      public var boothType:TextField;
      
      public var btnDestroy:SimpleButton;
      
      public var boothIconPosition:MovieClip;
      
      public var upgradeCost:TextField;
      
      public var boothName:TextField;
      
      public var btnUpgrade:SimpleButton;
      
      public var starSymbol:Array;
      
      public var currentRelation:*;
      
      public function UI_DetailBoxBooth_304()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function enterChangeNameMode(param1:Object) : void
      {
         if(boothName.type != TextFieldType.INPUT)
         {
            boothName.type = TextFieldType.INPUT;
            boothName.textColor = 0;
            boothName.background = true;
            boothName.maxChars = 12;
            boothName.setSelection(0,boothName.maxChars);
            currentRelation = param1;
            stage.addEventListener(KeyboardEvent.KEY_UP,confirmNewName);
         }
      }
      
      public function confirmNewName(param1:KeyboardEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = param1.keyCode;
         if(_loc2_ == Keyboard.ENTER)
         {
            if(currentRelation != null)
            {
               currentRelation.boothName = boothName.text;
               _loc3_ = currentRelation.world;
               _loc3_.canScroll = true;
            }
            exitChangeNameMode();
         }
      }
      
      public function exitChangeNameMode() : void
      {
         var _loc1_:* = undefined;
         if(currentRelation != null)
         {
            _loc1_ = currentRelation.world;
         }
         boothName.type = TextFieldType.DYNAMIC;
         boothName.textColor = 16777215;
         boothName.background = false;
         if(stage != null)
         {
            stage.removeEventListener(KeyboardEvent.KEY_UP,confirmNewName);
         }
      }
      
      internal function frame1() : *
      {
         btnUpgrade.tabEnabled = false;
         btnDestroy.tabEnabled = false;
         boothType.mouseEnabled = false;
         boothFloor.mouseEnabled = false;
         upgradeCost.mouseEnabled = false;
         starSymbol = [star0,star1,star2];
         currentRelation = null;
      }
   }
}

