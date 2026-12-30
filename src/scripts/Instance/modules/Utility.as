package Instance.modules
{
   import fl.motion.*;
   import flash.display.*;
   import flash.geom.*;
   import flash.utils.*;
   
   public class Utility
   {
      
      public function Utility()
      {
         super();
      }
      
      public static function getClass(param1:Object) : Class
      {
         return Class(getDefinitionByName(getQualifiedClassName(param1)));
      }
      
      public static function cloning(param1:Object) : *
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(param1);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      public static function crop(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:Number) : Bitmap
      {
         var _loc6_:Rectangle = new Rectangle(0,0,param4,param5);
         var _loc7_:Bitmap = new Bitmap(new BitmapData(param4,param5,true,0),PixelSnapping.ALWAYS,true);
         _loc7_.bitmapData.draw(param1,new Matrix(1,0,0,1,-param2,-param3),null,null,_loc6_,true);
         return _loc7_;
      }
      
      public static function numberToOrdinal(param1:int) : String
      {
         var _loc2_:* = "";
         if(param1 % 100 > 10 && param1 < 20)
         {
            _loc2_ = param1 + "th";
         }
         else if(param1 % 10 == 1)
         {
            _loc2_ = param1 + "st";
         }
         else if(param1 % 10 == 2)
         {
            _loc2_ = param1 + "nd";
         }
         else if(param1 % 10 == 3)
         {
            _loc2_ = param1 + "rd";
         }
         else
         {
            _loc2_ = param1 + "th";
         }
         return _loc2_;
      }
      
      public static function numberToMoney(param1:Number) : String
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc2_:* = "";
         if(Math.abs(param1) >= 1000)
         {
            _loc3_ = Math.floor(Math.abs(param1) / 1000) * (param1 >= 0 ? 1 : -1);
            _loc4_ = Math.abs(param1) % 1000;
            _loc5_ = numberToMoney(_loc3_);
            _loc6_ = _loc4_ + "";
            while(_loc6_.length < 3)
            {
               _loc6_ = "0" + _loc6_;
            }
            _loc2_ = _loc5_ + "," + _loc6_;
         }
         else
         {
            _loc2_ = param1 + "";
         }
         return _loc2_;
      }
      
      public static function numberToDate(param1:Number) : String
      {
         var _loc2_:* = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
         if(param1 in _loc2_)
         {
            return _loc2_[param1];
         }
         return "???";
      }
      
      public static function timeStringConversion(param1:Number, param2:Number) : String
      {
         var _loc3_:* = "";
         var _loc4_:* = param1 >= 12 ? "pm" : "am";
         var _loc5_:* = "" + (param1 > 12 ? param1 - 12 : param1) + "";
         var _loc6_:* = "" + param2 + "";
         while(_loc5_.length < 2)
         {
            _loc5_ = "0" + _loc5_;
         }
         while(_loc6_.length < 2)
         {
            _loc6_ = "0" + _loc6_;
         }
         return _loc5_ + ":" + _loc6_ + "" + _loc4_;
      }
      
      public static function rotateByPoint(param1:DisplayObject, param2:Number, param3:Point = null) : void
      {
         var _loc4_:* = param1.localToGlobal(param3);
         param1.rotation = param2;
         var _loc5_:* = param1.globalToLocal(_loc4_);
         var _loc6_:* = param3.x - _loc5_.x;
         var _loc7_:* = param3.y - _loc5_.y;
         param1.x -= _loc6_;
         param1.y -= _loc7_;
      }
      
      public static function clearArray(param1:Array) : void
      {
         param1 = [];
      }
      
      public static function getIndexOf(param1:Array, param2:Object) : Object
      {
         var _loc4_:* = undefined;
         var _loc3_:* = null;
         for(_loc4_ in param1)
         {
            if(param1[_loc4_] == param2)
            {
               _loc3_ = _loc4_;
               break;
            }
         }
         return _loc3_;
      }
      
      public static function getMinIndex(param1:Array) : int
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc2_:* = -1;
         if(param1.length > 0)
         {
            _loc3_ = param1[0];
            _loc2_ = 0;
            _loc4_ = 1;
            while(_loc4_ < param1.length)
            {
               if(param1[_loc4_] < _loc3_)
               {
                  _loc3_ = param1[_loc4_];
                  _loc2_ = _loc4_;
               }
               _loc4_++;
            }
         }
         return _loc2_;
      }
      
      public function pointInLine(param1:Point, param2:Point, param3:Point) : Boolean
      {
         return param1.x == (param1.y - param2.y) / (param3.y - param2.y) * (param3.x - param2.x) - param2.x;
      }
   }
}

