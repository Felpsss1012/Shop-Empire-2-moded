package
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol944")]
   public dynamic class UI_BarInputDialog extends MovieClip
   {
      
      public var playerNameInput:TextField;
      
      public var btnOK:SimpleButton;
      
      public var btnCancel:SimpleButton;
      
      public var tRoot:*;
      
      public var theRoot:*;
      
      public function UI_BarInputDialog()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      public function updateText(param1:Event) : void
      {
         var _loc2_:* = param1.currentTarget;
         theRoot.playerName = playerNameInput.text;
         checkValidationName();
      }
      
      public function checkValidationName() : void
      {
         if(theRoot.playerName.length > 0)
         {
            btnOK.enabled = true;
            btnOK.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
         }
         else
         {
            btnOK.enabled = false;
            btnOK.transform.colorTransform = new ColorTransform(0.6,0.6,0.6,1,0,0,0,0);
         }
      }
      
      internal function frame1() : *
      {
         btnCancel.tabEnabled = false;
         btnOK.tabEnabled = false;
         tRoot = root;
         theRoot = tRoot.mainProgram;
         stage.focus = playerNameInput;
         checkValidationName();
         playerNameInput.text = theRoot.playerName;
         playerNameInput.setSelection(0,playerNameInput.maxChars);
         playerNameInput.addEventListener(Event.CHANGE,updateText);
      }
   }
}

