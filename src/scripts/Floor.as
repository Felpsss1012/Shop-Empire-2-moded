package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1799")]
   public dynamic class Floor extends MovieClip
   {
      
      public var rightFloor:MovieClip;
      
      public var leftFloor:MovieClip;
      
      public var middleFloor:MovieClip;
      
      public function Floor()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function setWidth(param1:Number) : void
      {
         middleFloor.width = param1 - (leftFloor.width + rightFloor.width);
         leftFloor.x = -middleFloor.width / 2 - leftFloor.width;
         rightFloor.x = middleFloor.width / 2 + rightFloor.width;
      }
      
      internal function frame1() : *
      {
      }
   }
}

