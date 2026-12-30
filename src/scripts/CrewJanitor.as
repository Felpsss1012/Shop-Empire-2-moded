package
{
   import Instance.StaffJanitor;
   import Instance.events.ShopFrameEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2314")]
   public dynamic class CrewJanitor extends StaffJanitor
   {
      
      public function CrewJanitor()
      {
         super();
         addFrameScript(0,frame1,1,frame2,2,frame3);
      }
      
      internal function frame1() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame2() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame3() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
   }
}

