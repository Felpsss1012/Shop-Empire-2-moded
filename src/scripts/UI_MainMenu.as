package
{
   import Instance.UI_MainMenu;
   import Instance.events.*;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3765")]
   public dynamic class UI_MainMenu extends Instance.UI_MainMenu
   {
      
      public function UI_MainMenu()
      {
         super();
         addFrameScript(16,frame17,18,frame19,20,frame21,22,frame23,24,frame25,30,frame31,31,frame32,32,frame33,33,frame34);
      }
      
      internal function frame17() : *
      {
         btnPlay.tabEnabled = false;
         theRoot.playSound(SFXButtonAppear);
      }
      
      internal function frame19() : *
      {
         btnOption.tabEnabled = false;
         theRoot.playSound(SFXButtonAppear);
      }
      
      internal function frame21() : *
      {
         btnCredit.tabEnabled = false;
         theRoot.playSound(SFXButtonAppear);
      }
      
      internal function frame23() : *
      {
         btnShopEmpire1.tabEnabled = false;
         theRoot.playSound(SFXButtonAppear);
      }
      
      internal function frame25() : *
      {
         btnMoreGames.tabEnabled = false;
         theRoot.playSound(SFXButtonAppear);
      }
      
      internal function frame31() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame32() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame33() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame34() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
   }
}

