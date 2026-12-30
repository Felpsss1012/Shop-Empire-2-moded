package
{
   import Instance.BonusObject;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2221")]
   public dynamic class BanditDropBundle extends BonusObject
   {
      
      public function BanditDropBundle()
      {
         super();
         addFrameScript(1,frame2);
      }
      
      public function checkCurrentItem(param1:Event) : void
      {
         if(coinBody.numChildren <= 0)
         {
            this.parent.removeChild(this);
         }
      }
      
      public function removedFromStage(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,checkCurrentItem);
         removeEventListener(Event.REMOVED_FROM_STAGE,removedFromStage);
      }
      
      internal function frame2() : *
      {
         addEventListener(Event.ENTER_FRAME,checkCurrentItem);
         addEventListener(Event.REMOVED_FROM_STAGE,removedFromStage);
      }
   }
}

