package
{
   import Instance.StaffElectrician;
   import Instance.events.ShopFrameEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2431")]
   public dynamic class CrewElectrician extends StaffElectrician
   {
      
      public function CrewElectrician()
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

