package Instance.modules
{
   public class Calculate
   {
      
      public function Calculate()
      {
         super();
      }
      
      public static function chance(param1:Number) : Boolean
      {
         var _loc2_:* = Math.random() * 100;
         return _loc2_ <= param1;
      }
   }
}

