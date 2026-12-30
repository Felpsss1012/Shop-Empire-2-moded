package Instance.constant
{
   import flash.display.StageQuality;
   
   public class DefaultSetting
   {
      
      public static const QUALITY:* = StageQuality.HIGH;
      
      public static const VOLUME:* = 0.8;
      
      public static const TUTORIAL_SHOWN:* = true;
      
      public static const CAMERA_SHOWN:* = true;

      // Horário de funcionamento do shopping (8h às 22h).
      public static const HOUR_OPEN:* = 8;

      public static const HOUR_CLOSE:* = 22;

      // Peso de movimento por hora (0..23), equivalente ao centro da faixa
      // usada em Gameplay.UpdateGameTime. 08-09 e 21-22 ficam fracos;
      // o pico fica no fim da tarde (14-18).
      public static const VISITOR_WEIGHT_BY_HOUR:* = [
         0, 0, 0, 0, 0, 0, 0, 0,
         0.8, 1.2,
         1.6, 2,
         2.6, 2.8,
         3.2, 3.2,
         3.4, 3.6,
         3.8, 3.2,
         2.2, 1.2,
         0, 0
      ];

      // 24 fps / 12 = 2 minutos de jogo por segundo real em 1x.
      // Em 2x e 3x o Gameplay soma _gameSpeed, então a escala continua 2x/3x.
      public static const FRAMES_PER_GAME_MINUTE:* = 12;

      // Mantém a pressão média diária de visitantes próxima à fórmula antiga:
      // soma dos pesos (34.8) * 0.3125 = 10.875 (mesmo total médio de antes).
      public static const VISITOR_CHANCE_FACTOR:* = 0.3125;
      

      // 9.2 Demanda: balanceamento de demanda por loja
      public static const DEMAND_BASE:Number = 1.0;
      public static const DEMAND_COMPETITION_PENALTY:Number = 0.15;  // penalidade por loja concorrente mesma categoria no mesmo andar
      public static const DEMAND_FLOOR_PENALTY:Number = 0.10;      // penalidade por andar (andares superiores menos acessíveis)
      public static const DEMAND_DISTANCE_FACTOR:Number = 0.05;    // fator de distância (lojas mais longe menos atrativas)
      public static const DEMAND_TIME_PEAK_BOOST:Number = 0.25;    // boost em horário de pico (14-18h)
      public static const DEMAND_PROFILE_MATCH_BOOST:Number = 0.30; // boost se loja bate com perfil do consumidor (9.1)
      public static const DEMAND_SEASONAL_BOOST:Number = 0.20;     // boost sazonal (estação/categoria)
      public static const DEMAND_HISTORY_WEIGHT:Number = 0.10;     // peso do histórico (revenue/visitorVisit de _lastBoothReport)
      public static const DEMAND_AFFORD_PENALTY:Number = 0.5;   // multiplicador quando o visitante nao pode pagar
      public static const DEMAND_MIN_WEIGHT:Number = 0.35;        // piso do peso (ninguem e totalmente ignorado)
      public static const DEMAND_MAX_WEIGHT:Number = 2.0;         // teto do peso (ninguem domina)
      public static const BUY_COMPETITION_FLOOR:Number = 0.5;   // piso do fator de concorrencia na chance de compra (9.10 et.5)
      // 9.10 et.3: elasticidade de preco (priceModifier)
      public static const PRICE_ELASTICITY_MIN:Number = 0.3;      // multiplicador maximo de queda na chance (preco caro)
      public static const PRICE_ELASTICITY_MAX:Number = 1.3;      // multiplicador maximo de alta na chance (preco barato)
      
      // 9.10 Economia: despesas fixas diarias (cobradas no fim do dia)
      public static const ECONOMY_RENT_PER_LEVEL:Number = 6;         // aluguel diario por nivel de loja
      public static const ECONOMY_ELECTRICITY_PER_BOOTH:Number = 3;  // energia diaria por loja
      public static const ECONOMY_WATER_PER_BOOTH:Number = 2;        // agua/limpeza diaria por loja
      public static const ECONOMY_MAINTENANCE_PER_LEVEL:Number = 2;  // manutencao diaria por nivel de loja

      public function DefaultSetting()
      {
         super();
      }
   }
}