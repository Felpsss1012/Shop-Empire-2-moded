package
{
   import Instance.Booth;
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1846")]
   public dynamic class FacilityTerrace extends Booth
   {
      
      public var chairList:*;
      
      public var visitorSit:*;
      
      public function FacilityTerrace()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         this.upgradeAble = false;
         chairList = new Array();
         chairList.push(body.chair0);
         chairList.push(body.chair1);
         chairList.push(body.chair2);
         chairList.push(body.chair3);
         chairList.push(body.chair4);
         chairList.push(body.chair5);
         chairList.push(body.chair6);
         chairList.push(body.chair7);
         visitorSit = new Array(8);
      }
   }
}

