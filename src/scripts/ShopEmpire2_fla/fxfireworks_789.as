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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1518")]
   public dynamic class fxfireworks_789 extends MovieClip
   {
      
      public var tRoot:*;
      
      public var theRoot:*;
      
      public function fxfireworks_789()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         tRoot = root;
         if(tRoot != null)
         {
            theRoot = tRoot.mainProgram;
            theRoot.playSound(SFXFirework);
         }
      }
   }
}

