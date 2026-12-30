package Instance.constant
{
   import Instance.modules.*;
   import flash.display.*;
   
   public class FavoriteList
   {
      
      public static const COUNTRY_LIST:* = [ShopText.MAP_INDIA,ShopText.MAP_RUSIA,ShopText.MAP_ARABIAN,ShopText.MAP_ITALY,ShopText.MAP_BRITAIN];
      
      public static const COUNTRY_FAVORITE_LIST:* = [[BoothBurger,BoothBurger,BoothBurger,BoothSupermarket,BoothSupermarket,BoothSupermarket,null,null,null,null],[BoothTattoo,BoothTattoo,BoothCandy,BoothCandy,BoothArcade,BoothArcade,BoothLiquor,null,null],[BoothLiquor,BoothLiquor,BoothSteak,BoothSteak,BoothSteak,BoothCinema,BoothCinema,BoothGadget,null],[BoothSport,BoothSport,BoothSushi,BoothSushi,BoothSteak,BoothLiquor,BoothMusic,BoothMusic,BoothMusic,null],[BoothMusic,BoothMusic,BoothBoutique,BoothBoutique,BoothBoutique,BoothToyStore,BoothToyStore,BoothSalon,BoothSalon,null]];

      // --- Perfis de consumidor (9.1) ---
      // Cada perfil define preferencias de loja, orcamento min/max, duracao da visita e necessidades.
      // Os pesos controlam a probabilidade de um visitante ser desse perfil (60/40 entre os 4).
      public static const CONSUMER_PROFILE_LIST:* = [
         // Familia: prefere lojas de familia,orcamento medio,visita longa,precisa de banheiro/alimentacao
         { PREFERENCES: [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19], BUDGET_MIN: 30, BUDGET_MAX: 60, VISIT_TIME: 45, NEEDS: [0,2] }, // 0=banheiro, 1=fome, 2=diversao
         // Trabalhador: prefere lojas rapidas,orcamento baixo/medio,visita curta,precisa de lanche
         { PREFERENCES: [0,1,2,3,4,5,11,12,13], BUDGET_MIN: 10, BUDGET_MAX: 40, VISIT_TIME: 20, NEEDS: [1] },
         // Turista: prefere lojas de souvenir/foto,orcamento medio/alto,visita longa,precisa de tudo um pouco
         { PREFERENCES: [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17], BUDGET_MIN: 40, BUDGET_MAX: 100, VISIT_TIME: 60, NEEDS: [0,1,2] },
         // Luxo: prefere boutiques/joias,orcamento alto,visita media,busca status/exclusividade
         { PREFERENCES: [6,7,8,15,16,17], BUDGET_MIN: 80, BUDGET_MAX: 200, VISIT_TIME: 35, NEEDS: [2] }
      ];


      
      public static const VISITOR_TYPE_LIST:* = [VisitorAfro,VisitorAfroFemale,VisitorArabian,VisitorAsianFemale,VisitorAsianMale,VisitorAwam,VisitorBlondie,VisitorBrewok,VisitorCheerGirl,VisitorHiphop,VisitorIndiaFemale,VisitorIndiaMale,VisitorKutungan,VisitorNegroFemale,VisitorNegroMale,VisitorNerd,VisitorPunk,VisitorReggae,VisitorTeenGirl,VisitorWenart];
      
      public static const VISITOR_FAVORITE_LIST:* = [[BoothCinema,BoothCinema,BoothCinema,BoothSteak,BoothSteak,BoothSteak,BoothMusic,BoothMusic,null,null],[BoothCafe,BoothCafe,BoothCafe,BoothCafe,BoothBabyShop,BoothBabyShop,BoothBabyShop,BoothSupermarket,BoothSupermarket,null],[BoothJewelry,BoothJewelry,BoothJewelry,BoothJewelry,BoothSteak,BoothSteak,BoothSteak,null,null],[BoothCandy,BoothCandy,BoothCandy,BoothCandy,BoothIceCream,BoothIceCream,BoothIceCream,BoothBabyShop,BoothBabyShop,null],[BoothSushi,BoothSushi,BoothSushi,BoothSushi,BoothToyStore,BoothToyStore,BoothToyStore,BoothToyStore,BoothBoutique,null],[BoothBurger,BoothBurger,BoothBurger,BoothBurger,BoothBookstore,BoothBookstore,BoothGadget,BoothGadget,null,null],[BoothBoutique,BoothBoutique,BoothBoutique,BoothBoutique,BoothSalon,BoothSalon,BoothSalon,BoothSalon,BoothBabyShop,null],[BoothBurger,BoothBurger,BoothBurger,BoothBurger,BoothBurger,BoothIceCream,BoothIceCream,BoothTattoo,null],[BoothBoutique,BoothBoutique,BoothSalon,BoothSalon
      ,BoothJewelry,BoothCafe,BoothCafe,null,null],[BoothTattoo,BoothTattoo,BoothTattoo,BoothLiquor,BoothLiquor,BoothCafe,BoothCafe,BoothCinema,BoothCinema,null],[BoothBoutique,BoothBoutique,BoothBoutique,BoothBoutique,BoothSalon,BoothSalon,BoothSalon,BoothCake,BoothCinema,null],[BoothBookstore,BoothBookstore,BoothBookstore,BoothBookstore,BoothSushi,BoothSushi,BoothSushi,BoothSupermarket,BoothSupermarket,null],[BoothSushi,BoothSushi,BoothSushi,BoothSport,BoothSport,BoothSport,BoothArcade,BoothArcade,BoothBurger,null],[BoothSupermarket,BoothSupermarket,BoothSupermarket,BoothSupermarket,BoothSalon,BoothSalon,BoothIceCream,BoothIceCream,null,null],[BoothSupermarket,BoothSupermarket,BoothSupermarket,BoothSport,BoothSport,BoothSport,BoothSteak,BoothSteak,BoothSteak,null],[BoothBookstore,BoothBookstore,BoothBookstore,BoothBookstore,BoothCake,BoothCake,BoothSushi,BoothSushi,BoothDrugStore,null],[BoothArcade,BoothArcade,BoothArcade,BoothBurger,BoothBurger,BoothBurger,BoothIceCream,BoothIceCream,BoothIceCream
      ,null],[BoothCafe,BoothCafe,BoothCafe,BoothDrugStore,BoothDrugStore,BoothDrugStore,BoothSalon,BoothSalon,BoothSalon,null],[BoothMusic,BoothMusic,BoothMusic,BoothCandy,BoothCandy,BoothCandy,BoothSport,BoothSport,BoothSport,null],[BoothArcade,BoothArcade,BoothArcade,BoothArcade,BoothToyStore,BoothToyStore,BoothToyStore,BoothToyStore,BoothCafe,null]];
      
      public static var SPECIAL_VISITOR_FAVORITE_LIST:Array = new Array();
      
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorAlnord] = [BoothSport,BoothSport,BoothSport,BoothSteak,BoothSteak,BoothDrugStore,BoothDrugStore,BoothCinema,null,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorChuckNourish] = [BoothArcade,BoothArcade,BoothArcade,BoothSport,BoothSport,BoothSport,BoothBurger,BoothBurger,null,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorDustbinBiebir] = [BoothBabyShop,BoothBabyShop,BoothBabyShop,BoothSalon,BoothSalon,BoothSalon,BoothCandy,BoothCandy,null,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorKateCentertown] = [BoothJewelry,BoothJewelry,BoothJewelry,BoothJewelry,BoothCafe,BoothCafe,BoothCafe,BoothBoutique,BoothBoutique,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorKatyBerry] = [BoothSalon,BoothSalon,BoothSalon,BoothSalon,BoothMusic,BoothMusic,BoothDrugStore,BoothDrugStore,null,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorKezya] = [BoothMusic,BoothMusic,BoothMusic,BoothIceCream,BoothIceCream,BoothLiquor,BoothLiquor,BoothBookstore,null,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorLadyGogo] = [BoothArcade,BoothArcade,BoothArcade,BoothSushi,BoothSushi,BoothTattoo,BoothTattoo,BoothCandy,null,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorMeleeCyrus] = [BoothJewelry,BoothJewelry,BoothJewelry,BoothBoutique,BoothBoutique,BoothLiquor,BoothLiquor,BoothCake,BoothCake,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorMrPeanut] = [BoothToyStore,BoothToyStore,BoothSupermarket,BoothSupermarket,BoothCinema,BoothArcade,null,null,null,null];
      SPECIAL_VISITOR_FAVORITE_LIST[VisitorSteveWork] = [BoothGadget,BoothGadget,BoothGadget,BoothBookstore,BoothBookstore,BoothCinema,BoothCinema,null,null,null];
      
      public function FavoriteList()
      {
         super();
      }
      
      public static function getRandomFavorite(param1:MovieClip) : Class
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc2_:* = null;
         var _loc3_:* = VISITOR_TYPE_LIST.indexOf(Utility.getClass(param1));
         if(_loc3_ in VISITOR_FAVORITE_LIST)
         {
            _loc7_ = Math.floor(Math.random() * VISITOR_FAVORITE_LIST[_loc3_].length);
            _loc8_ = VISITOR_FAVORITE_LIST[_loc3_][_loc7_];
         }
         var _loc4_:* = param1.world;
         var _loc5_:* = _loc4_.main;
         var _loc6_:* = COUNTRY_LIST.indexOf(_loc5_.country);
         if(_loc6_ in COUNTRY_FAVORITE_LIST)
         {
            _loc9_ = Math.floor(Math.random() * COUNTRY_FAVORITE_LIST[_loc6_].length);
            _loc10_ = COUNTRY_FAVORITE_LIST[_loc6_][_loc9_];
         }
         if(Calculate.chance(60))
         {
            _loc2_ = _loc8_;
         }
         else
         {
            _loc2_ = _loc10_;
         }
         return _loc2_;
      }
      
      public static function getSpecialFavorite(param1:Class) : Array
      {
         var _loc2_:* = new Array();
         if(param1 in SPECIAL_VISITOR_FAVORITE_LIST)
         {
            _loc2_ = SPECIAL_VISITOR_FAVORITE_LIST[param1].concat();
         }
         return _loc2_;
      }
   }
}
