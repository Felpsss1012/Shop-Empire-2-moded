package
{
   import Instance.StaffSecurity;
   import Instance.events.ShopFrameEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2263")]
   public dynamic class CrewSecurity extends StaffSecurity
   {
      
      public function CrewSecurity()
      {
         super();
         addFrameScript(0,frame1,1,frame2,2,frame3,3,frame4,4,frame5,5,frame6);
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
      
      internal function frame4() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame5() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
      
      internal function frame6() : *
      {
         dispatchEvent(new ShopFrameEvent(ShopFrameEvent.ENTER_SOME_FRAME,this.currentFrame,this.currentLabel));
      }
   }
}

