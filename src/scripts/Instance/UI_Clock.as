package Instance
{
   import flash.display.MovieClip;
   
   public class UI_Clock extends MovieClip
   {
      
      public var nightSymbol:MovieClip;
      
      public var shortNeedle:MovieClip;
      
      public var daySymbol:MovieClip;
      
      public var longNeedle:MovieClip;
      
      internal var _hour:int;
      
      internal var _minute:int;
      
      public function UI_Clock()
      {
         super();
      }
      
      internal function set hour(param1:int) : void
      {
         while(param1 >= 24)
         {
            param1 -= 24;
         }
         _hour = param1;
         shortNeedle.rotation = _hour * 30 + _minute * 0.5;
         if(daySymbol != null)
         {
            if(_hour >= 17 && _hour < 19)
            {
               daySymbol.alpha = 1 - ((_hour - 17) / 2 + _minute * 1 / 120);
            }
            else if(_hour >= 5 && _hour < 7)
            {
               daySymbol.alpha = (_hour - 5) / 2 + _minute * 1 / 120;
            }
            else if(_hour >= 19 || _hour < 5)
            {
               daySymbol.alpha = 0;
            }
            else
            {
               daySymbol.alpha = 1;
            }
         }
      }
      
      internal function set minute(param1:int) : void
      {
         while(param1 >= 60)
         {
            param1 -= 60;
         }
         _minute = param1;
         shortNeedle.rotation = _hour * 30 + _minute * 0.5;
         longNeedle.rotation = _minute * 6;
         if(daySymbol != null)
         {
            if(_hour >= 17 && _hour < 19)
            {
               daySymbol.alpha = 1 - ((_hour - 17) / 2 + _minute * 1 / 120);
            }
            else if(_hour >= 5 && _hour < 7)
            {
               daySymbol.alpha = (_hour - 5) / 2 + _minute * 1 / 120;
            }
            else if(_hour >= 19 || _hour < 5)
            {
               daySymbol.alpha = 0;
            }
            else
            {
               daySymbol.alpha = 1;
            }
         }
      }
      
      internal function get hour() : int
      {
         return _hour;
      }
      
      internal function get minute() : int
      {
         return _minute;
      }
   }
}

