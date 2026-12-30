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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3614")]
   public dynamic class UI_GraphicToggle_144 extends MovieClip
   {
      
      public var graphicLow:TextField;
      
      public var graphicMed:TextField;
      
      public var btnGraphicLow:MovieClip;
      
      public var btnGraphicHigh:MovieClip;
      
      public var btnGraphicMed:MovieClip;
      
      public var graphicHigh:TextField;
      
      public function UI_GraphicToggle_144()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function btnQualityOnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            graphicLow.textColor = _loc2_ == btnGraphicLow ? 16711680 : 9671571;
            graphicMed.textColor = _loc2_ == btnGraphicMed ? 16711680 : 9671571;
            graphicHigh.textColor = _loc2_ == btnGraphicHigh ? 16711680 : 9671571;
            btnGraphicLow.enabled = btnGraphicLow != _loc2_;
            btnGraphicMed.enabled = btnGraphicMed != _loc2_;
            btnGraphicHigh.enabled = btnGraphicHigh != _loc2_;
            stage.quality = getQualityActive();
         }
      }
      
      public function btnQualityOnOver(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            if(_loc2_ == btnGraphicLow)
            {
               graphicLow.textColor = 0;
            }
            else if(_loc2_ == btnGraphicMed)
            {
               graphicMed.textColor = 0;
            }
            else if(_loc2_ == btnGraphicHigh)
            {
               graphicHigh.textColor = 0;
            }
            _loc2_.addEventListener(MouseEvent.MOUSE_OUT,btnQualityOnOut);
         }
      }
      
      public function btnQualityOnOut(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget;
         if(_loc2_.enabled)
         {
            if(_loc2_ == btnGraphicLow)
            {
               graphicLow.textColor = 9671571;
            }
            else if(_loc2_ == btnGraphicMed)
            {
               graphicMed.textColor = 9671571;
            }
            else if(_loc2_ == btnGraphicHigh)
            {
               graphicHigh.textColor = 9671571;
            }
            _loc2_.removeEventListener(MouseEvent.MOUSE_OUT,btnQualityOnOut);
         }
      }
      
      public function getQualityActive() : String
      {
         return !btnGraphicLow.enabled ? StageQuality.LOW : (!btnGraphicMed.enabled ? StageQuality.MEDIUM : (!btnGraphicHigh.enabled ? StageQuality.HIGH : StageQuality.HIGH));
      }
      
      public function setQualitySelection() : void
      {
         graphicLow.textColor = stage.quality == "LOW" ? 16711680 : 9671571;
         graphicMed.textColor = stage.quality == "MEDIUM" ? 16711680 : 9671571;
         graphicHigh.textColor = stage.quality == "HIGH" ? 16711680 : 9671571;
         btnGraphicLow.enabled = stage.quality != "LOW";
         btnGraphicMed.enabled = stage.quality != "MEDIUM";
         btnGraphicHigh.enabled = stage.quality != "HIGH";
      }
      
      internal function frame1() : *
      {
         graphicLow.mouseEnabled = false;
         graphicMed.mouseEnabled = false;
         graphicHigh.mouseEnabled = false;
         btnGraphicLow.buttonMode = true;
         btnGraphicLow.tabEnabled = false;
         btnGraphicMed.buttonMode = true;
         btnGraphicMed.tabEnabled = false;
         btnGraphicHigh.buttonMode = true;
         btnGraphicHigh.tabEnabled = false;
         btnGraphicLow.addEventListener(MouseEvent.CLICK,btnQualityOnClick);
         btnGraphicMed.addEventListener(MouseEvent.CLICK,btnQualityOnClick);
         btnGraphicHigh.addEventListener(MouseEvent.CLICK,btnQualityOnClick);
         btnGraphicLow.addEventListener(MouseEvent.MOUSE_OVER,btnQualityOnOver);
         btnGraphicMed.addEventListener(MouseEvent.MOUSE_OVER,btnQualityOnOver);
         btnGraphicHigh.addEventListener(MouseEvent.MOUSE_OVER,btnQualityOnOver);
         setQualitySelection();
      }
   }
}

