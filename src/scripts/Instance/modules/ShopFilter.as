package Instance.modules
{
   import flash.display.*;
   import flash.filters.*;
   import flash.geom.*;
   import greensock.*;
   import greensock.plugins.*;
   
   public class ShopFilter
   {
      
      public function ShopFilter()
      {
         super();
      }
      
      public static function setGrayScale(param1:DisplayObject) : void
      {
         var _loc9_:Array = null;
         var _loc2_:Number = 0.2225;
         var _loc3_:Number = 0.7169;
         var _loc4_:Number = 0.0606;
         var _loc5_:Array = [_loc2_,_loc3_,_loc4_,0,0,_loc2_,_loc3_,_loc4_,0,0,_loc2_,_loc3_,_loc4_,0,0,0,0,0,1,0];
         var _loc6_:ColorMatrixFilter = new ColorMatrixFilter(_loc5_);
         var _loc7_:* = false;
         var _loc8_:* = 0;
         while(_loc8_ < param1.filters.length)
         {
            if(param1.filters[_loc8_] is ColorMatrixFilter)
            {
               _loc7_ = true;
               break;
            }
            _loc8_++;
         }
         if(!_loc7_)
         {
            _loc9_ = param1.filters.concat();
            _loc9_.push(_loc6_);
            param1.filters = _loc9_.concat();
         }
      }
      
      public static function removeGrayScale(param1:DisplayObject) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = 0;
         while(_loc2_ < param1.filters.length)
         {
            if(param1.filters[_loc2_] is ColorMatrixFilter)
            {
               _loc3_ = param1.filters[_loc2_];
               _loc4_ = param1.filters.concat();
               _loc4_.splice(_loc2_,1);
               param1.filters = _loc4_.concat();
               break;
            }
            _loc2_++;
         }
      }
      
      public static function setGlowing(param1:DisplayObject, param2:uint = 16711680, param3:Number = 1, param4:Number = 6, param5:Number = 2) : *
      {
         var _loc6_:GlowFilter = new GlowFilter(param2,param3,param4,param4,param5);
         var _loc7_:* = null;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         while(_loc9_ < param1.filters.length)
         {
            if(param1.filters[_loc9_] is GlowFilter)
            {
               _loc7_ = param1.filters[_loc9_];
               _loc8_ = _loc9_;
               break;
            }
            _loc9_++;
         }
         var _loc10_:* = param1.filters.concat();
         if(_loc7_ != null)
         {
            if(_loc7_.color != param2 || _loc7_.alpha != param3 || _loc7_.blurX != param4 || _loc7_.blurY != param4 || _loc7_.strength != param5)
            {
               _loc10_[_loc8_] = _loc6_;
            }
         }
         else
         {
            _loc10_.push(_loc6_);
         }
         param1.filters = _loc10_.concat();
      }
      
      public static function removeGlowing(param1:DisplayObject, param2:uint = 16711680, param3:Number = 1, param4:Number = 6, param5:Number = 2) : *
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc6_:* = 0;
         while(_loc6_ < param1.filters.length)
         {
            if(param1.filters[_loc6_] is GlowFilter)
            {
               _loc7_ = param1.filters[_loc6_];
               _loc8_ = param1.filters.concat();
               _loc8_.splice(_loc6_,1);
               param1.filters = _loc8_.concat();
               break;
            }
            _loc6_++;
         }
      }
      
      public static function flashing(param1:DisplayObject, param2:uint = 16711680, param3:Number = 0.5, param4:Number = 0.5) : void
      {
         TweenPlugin.activate([ColorTransformPlugin]);
         TweenLite.to(param1,param4,{
            "colorTransform":{
               "tint":param2,
               "tintAmount":param3
            },
            "onComplete":deflashing,
            "onCompleteParams":[param1,param2,param3,param4]
         });
      }
      
      public static function deflashing(param1:DisplayObject, param2:uint = 16711680, param3:Number = 0.5, param4:Number = 0.5) : void
      {
         TweenPlugin.activate([ColorTransformPlugin]);
         TweenLite.to(param1,param4,{
            "colorTransform":{
               "tint":null,
               "tintAmount":0
            },
            "onComplete":flashing,
            "onCompleteParams":[param1,param2,param3,param4]
         });
      }
      
      public static function stopFlashing(param1:*) : void
      {
         TweenLite.killTweensOf(param1);
         param1.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0,0);
      }
   }
}

