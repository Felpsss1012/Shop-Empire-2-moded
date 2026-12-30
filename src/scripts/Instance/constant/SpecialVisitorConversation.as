package Instance.constant
{
   import Instance.*;
   import Instance.modules.*;
   
   public class SpecialVisitorConversation
   {
      
      public static var TRANSPORT_PROBLEM:Array = new Array();
      
      public static var CANT_GO_HOME:Array = new Array();
      
      public static var SEARCH_TOILET:Array = new Array();
      
      public static var NO_TOILET:Array = new Array();
      
      public static var NO_ATM:Array = new Array();
      
      public static var SEARCH_ATM:Array = new Array();
      
      public static var WANT_GO_HOME:Array = new Array();
      
      public static var SEARCH_DESTINATION:Array = new Array();
      
      public static var SEARCH_HALL:Array = new Array();
      
      public static var WALKING_AROUND:Array = new Array();
      
      TRANSPORT_PROBLEM[VisitorDustbinBiebir] = ["My destination yet at &fn.","Tragedy I can\'t visit my destination","I can\'t reach my destination yet."];
      TRANSPORT_PROBLEM[VisitorAlnord] = ["Need to go &go."];
      TRANSPORT_PROBLEM[VisitorLadyGogo] = ["Cannot find the way","I think I`m lost here"];
      TRANSPORT_PROBLEM[VisitorKatyBerry] = ["Where is the way?","I`m lost!"];
      TRANSPORT_PROBLEM[VisitorChuckNourish] = ["No one mess with Chuck,&spshow me the way!","Chuck Nourish was lost."];
      TRANSPORT_PROBLEM[VisitorMeleeCyrus] = ["Cannot find my way.","Silly,&spcannot visit my destination."];
      TRANSPORT_PROBLEM[VisitorKezya] = ["Go insane go insane,&spcannot find the way!","Where we are?"];
      TRANSPORT_PROBLEM[VisitorKateCentertown] = ["By the order of the future queen,&spshow me the way!","I demand thou to show me the way"];
      TRANSPORT_PROBLEM[VisitorMrPeanut] = ["*mumble mumble*","*gibberish gibberish*","????"];
      TRANSPORT_PROBLEM[VisitorSteveWork] = ["Destination error","I need a GPS"];
      CANT_GO_HOME[VisitorDustbinBiebir] = ["Mommy! I scared!","I want to go home.","I miss my home.","Baby! If I die here,\nplease blame this mall."];
      CANT_GO_HOME[VisitorAlnord] = ["Can\'t go home","I\'ll terminate this mall&spimmediatelly"];
      CANT_GO_HOME[VisitorLadyGogo] = ["I was born this way, not was born&spin this mall, I wanna go home"];
      CANT_GO_HOME[VisitorKatyBerry] = ["Where is the&spway to go home?","I`m lost!&spI missed my home."];
      CANT_GO_HOME[VisitorChuckNourish] = ["Let me home,&spor I`ll use my mighty chop!","Chuck want to go home!"];
      CANT_GO_HOME[VisitorMeleeCyrus] = ["Cannot find my way to home.","Silly,&spcannot go home."];
      TRANSPORT_PROBLEM[VisitorKezya] = ["Go insane go insane,&spcannot find the way back!","Where the exit?"];
      TRANSPORT_PROBLEM[VisitorKateCentertown] = ["Trap here?&spHow can it be?"];
      CANT_GO_HOME[VisitorMrPeanut] = ["*panicking*","@#$%!@&*?!!"];
      CANT_GO_HOME[VisitorSteveWork] = ["I cannot go home,&spI stil have to work on my iPhone 5s","Even my path finding algorithm&spcan\'t find way back."];
      SEARCH_TOILET[VisitorDustbinBiebir] = ["Baby! I need private time."];
      SEARCH_TOILET[VisitorAlnord] = ["Nature\'s call."];
      SEARCH_TOILET[VisitorMrPeanut] = ["Toilet..."];
      SEARCH_TOILET[VisitorSteveWork] = ["iPoo!! iPiss!! iToilet!!"];
      NO_TOILET[VisitorDustbinBiebir] = [["I enjoyed here but I need a private time."],["Private time. But I have to go home."],["This mall is suck&speven even toilet is not exist.","Wierd!mall without restroom."],["Damn! How could they&spforgot to build a restroom.","I never visited worst place like this before&speven toilet is not exist."]];
      NO_TOILET[VisitorAlnord] = [["Nature\'s call.&spI\'ll be back."],["Nature\'s call.&spI\'ll be back."],["Nature\'s call.&spHasta la vista baby."],["Nature\'s call.&spHasta la vista baby."]];
      NO_TOILET[VisitorMrPeanut] = [["Pee..."],["Pee..."],["*mumble mumble*"],["P@#$%ee..."]];
      NO_TOILET[VisitorSteveWork] = [["I`ll use my iToilet at&spmy office then, bye"],["I`ll use my iToilet at&spmy office then, bye"],["I`ll use my iToilet at&spmy office then, bye"],["I`ll use my iToilet at&spmy office then, bye"]];
      NO_ATM[VisitorDustbinBiebir] = ["My money is runs out.&spHow can it be..!?","I forgot to bring more money.","I spent my money too much.&spBetter go home now."];
      NO_ATM[VisitorAlnord] = ["Cash is run out."];
      NO_ATM[VisitorKateCentertown] = ["Looks like I spent&spto much money today."];
      NO_ATM[VisitorMrPeanut] = ["$$$ ??"];
      NO_ATM[VisitorSteveWork] = ["Cannot find ATM, Cannot sell&spmy iPad5 prototype for bucks either"];
      SEARCH_ATM[VisitorDustbinBiebir] = ["Oh baby! My money is run out.","My money is run out&spbut no problem just take from ATM."];
      SEARCH_ATM[VisitorAlnord] = ["Need more cash."];
      SEARCH_ATM[VisitorKateCentertown] = ["Looks like an ATM exist here."];
      SEARCH_ATM[VisitorMrPeanut] = ["No $$ More $$"];
      SEARCH_ATM[VisitorSteveWork] = ["Even rich man&spruns out money sometime."];
      WANT_GO_HOME[VisitorDustbinBiebir] = [["I enjoy here.&spI\'ll come back here latter baby."],["Time to go home baby."],["If I stay here bit longer it&spwill be bad for my reputation."],["I never visited worst place like this before"]];
      WANT_GO_HOME[VisitorAlnord] = [["I\'ll be back."],["I\'ll be back.","Now.. This is time.."],["Hasta la vista baby."],["Hasta la vista baby."]];
      WANT_GO_HOME[VisitorChuckNourish] = [["I`m pleased,&spChuck approved."],["I`m pleased."],["Chuck disapproved."],["I`ll destroy this crappy mall&spsomeday with my karate kick."]];
      WANT_GO_HOME[VisitorMrPeanut] = [["^_^"],["*happy*"],["*mumbling*"],["@#$%"]];
      WANT_GO_HOME[VisitorSteveWork] = [["iHappy,&sptime to go home"],["Time to go home"],["iGohome!"],["iGohome!"]];
      SEARCH_DESTINATION[VisitorDustbinBiebir] = new Array();
      SEARCH_DESTINATION[VisitorDustbinBiebir][BoothBabyShop] = ["Nostalgia. I want to&spwear diaper again.","I want to buy pacifier.","Wow Baby Baby Baby WoW.&spI have to go to baby shop"];
      SEARCH_DESTINATION[VisitorDustbinBiebir][BoothSalon] = ["Need new model for my hair&spso more girls will be attracted by me","My nails need some treatment."];
      SEARCH_DESTINATION[VisitorDustbinBiebir][BoothCandy] = ["I want candy.","I want to chew a gum"];
      SEARCH_DESTINATION[VisitorDustbinBiebir]["other"] = ["Looks like something good there."];
      SEARCH_DESTINATION[VisitorAlnord] = new Array();
      SEARCH_DESTINATION[VisitorAlnord][BoothSport] = ["Need more weight."];
      SEARCH_DESTINATION[VisitorAlnord][BoothSteak] = ["Need more meat."];
      SEARCH_DESTINATION[VisitorAlnord][BoothDrugStore] = ["Need more pill."];
      SEARCH_DESTINATION[VisitorAlnord][BoothCinema] = ["I want watch my movie."];
      SEARCH_DESTINATION[VisitorAlnord][BoothSupermarket] = ["My home supply is run out."];
      SEARCH_DESTINATION[VisitorAlnord][BoothIceCream] = ["Need to cool my body."];
      SEARCH_DESTINATION[VisitorAlnord][BoothArcade] = ["This is play time."];
      SEARCH_DESTINATION[VisitorAlnord][BoothBoutique] = ["New clothes,&spgive it to me now."];
      SEARCH_DESTINATION[VisitorAlnord]["other"] = ["Destination confirmed."];
      SEARCH_DESTINATION[VisitorLadyGogo] = new Array();
      SEARCH_DESTINATION[VisitorLadyGogo][BoothArcade] = ["I just wanna dance."];
      SEARCH_DESTINATION[VisitorLadyGogo][BoothSushi] = ["I want something&spraw raw aw-aw-awww!!!!"];
      SEARCH_DESTINATION[VisitorLadyGogo][BoothTattoo] = ["My left arm already have tattoo&spmay be now is my right arm\'s turn."];
      SEARCH_DESTINATION[VisitorLadyGogo][BoothLiquor] = ["Happy in the club&spwith a bottle of red wine."];
      SEARCH_DESTINATION[VisitorKatyBerry] = new Array();
      SEARCH_DESTINATION[VisitorKatyBerry][BoothSalon] = ["My hair need some treatment."];
      SEARCH_DESTINATION[VisitorKatyBerry][BoothMusic] = ["Need new instrument for my new song."];
      SEARCH_DESTINATION[VisitorKatyBerry][BoothDrugStore] = ["Had a throat problem.&spNot good for my voice."];
      SEARCH_DESTINATION[VisitorChuckNourish] = new Array();
      SEARCH_DESTINATION[VisitorChuckNourish][BoothSport] = ["My training tools has broken.&spNeed the new one."];
      SEARCH_DESTINATION[VisitorChuckNourish][BoothArcade] = ["Chuck needs to practice&spshoting skill."];
      SEARCH_DESTINATION[VisitorChuckNourish][BoothBurger] = ["I like fast food.&spMaybe I\'ll get some."];
      SEARCH_DESTINATION[VisitorMeleeCyrus] = new Array();
      SEARCH_DESTINATION[VisitorMeleeCyrus][BoothJewelry] = ["New diamond will&spbe good for me."];
      SEARCH_DESTINATION[VisitorMeleeCyrus][BoothMusic] = ["Need new instrument for my new song."];
      SEARCH_DESTINATION[VisitorMrPeanut] = new Array();
      SEARCH_DESTINATION[VisitorMrPeanut][BoothSupermarket] = ["Shop..Shop..Shop.."];
      SEARCH_DESTINATION[VisitorMrPeanut][BoothCafe] = ["Coffee BEAN.."];
      SEARCH_DESTINATION[VisitorMrPeanut][BoothArcade] = ["Play..."];
      SEARCH_DESTINATION[VisitorMrPeanut][BoothCinema] = ["Movie..."];
      SEARCH_DESTINATION[VisitorMrPeanut][BoothToyStore] = ["Toy..."];
      SEARCH_DESTINATION[VisitorMrPeanut][BoothBabyShop] = ["Baby..."];
      SEARCH_DESTINATION[VisitorMrPeanut][BoothBookstore] = ["Reading..."];
      SEARCH_DESTINATION[VisitorMrPeanut][BoothCandy] = ["Candy..."];
      SEARCH_DESTINATION[VisitorMrPeanut][BoothSteak] = ["Steak..."];
      SEARCH_DESTINATION[VisitorMrPeanut]["other"] = ["&cd..."];
      SEARCH_DESTINATION[VisitorSteveWork] = new Array();
      SEARCH_DESTINATION[VisitorSteveWork][BoothGadget] = ["Let see if my new product&sphas been release.","There are new technologies&spthat can compete my product."];
      SEARCH_DESTINATION[VisitorSteveWork][BoothCinema] = ["Bixar studio release new CG movie.","Maybe I\'ll get inspiration&spby watching movie."];
      SEARCH_DESTINATION[VisitorSteveWork][BoothBookstore] = ["Reading book to reasearch new technology.","I hear my new iProduct appeard&spin TechnoBest Magazine."];
      SEARCH_DESTINATION[VisitorSteveWork][BoothToyStore] = ["New Figure Bizz Darkyear release."];
      SEARCH_HALL[VisitorDustbinBiebir] = new Array();
      SEARCH_HALL[VisitorDustbinBiebir]["Live Concert"] = ["I want to sing \'My Baby Baby\' song."];
      SEARCH_HALL[VisitorAlnord] = new Array();
      SEARCH_HALL[VisitorAlnord]["Car Show"] = ["New car model released."];
      SEARCH_HALL[VisitorAlnord]["other"] = ["Destination Confirmed"];
      SEARCH_HALL[VisitorLadyGogo] = new Array();
      SEARCH_HALL[VisitorLadyGogo]["Live Concert"] = ["Live concert? I want to sing too."];
      SEARCH_HALL[VisitorKatyBerry] = new Array();
      SEARCH_HALL[VisitorKatyBerry]["Live Concert"] = ["We can dance until we die.&spWe\'ll be young forever!"];
      SEARCH_HALL[VisitorChuckNourish] = new Array();
      SEARCH_HALL[VisitorAlnord]["Car Show"] = ["I want new car for the&spreplacement at my next movie."];
      SEARCH_HALL[VisitorMeleeCyrus] = new Array();
      SEARCH_HALL[VisitorMeleeCyrus]["Live Concert"] = ["When I look at Live Concert&spsuddenly I want to sing."];
      SEARCH_HALL[VisitorKezya] = new Array();
      SEARCH_HALL[VisitorKezya]["Live Concert"] = ["I can dance and I can really, really sing.&spSo I want show in Live Concert"];
      SEARCH_HALL[VisitorKateCentertown] = new Array();
      SEARCH_HALL[VisitorKateCentertown]["Orchestra"] = ["I heard a classical music.&spThey must be hold Orchestra."];
      SEARCH_HALL[VisitorMrPeanut] = new Array();
      SEARCH_HALL[VisitorMrPeanut]["other"] = ["Hall..???"];
      SEARCH_HALL[VisitorSteveWork] = new Array();
      SEARCH_HALL[VisitorSteveWork]["Electronic Expo"] = ["My product iDevice in show&spI want to see it."];
      WALKING_AROUND[VisitorAlnord] = ["Confirm new target."];
      WALKING_AROUND[VisitorLadyGogo] = ["I will go anywhere&spas long as it\'s free."];
      WALKING_AROUND[VisitorChuckNourish] = ["Chuck will walk a little bit."];
      WALKING_AROUND[VisitorKateCentertown] = ["Walking around is good&spfor the princess"];
      WALKING_AROUND[VisitorMrPeanut] = ["...."];
      WALKING_AROUND[VisitorSteveWork] = ["Still searching new destination."];
      
      public function SpecialVisitorConversation()
      {
         super();
      }
      
      public static function getSingleConversation(param1:Object, param2:Array) : String
      {
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc3_:* = param1.world;
         var _loc4_:* = "";
         var _loc5_:* = Utility.getClass(param1);
         var _loc6_:* = new Array();
         switch(param2)
         {
            case ConversationList.TRANSPORT_PROBLEM:
               if(_loc5_ in TRANSPORT_PROBLEM)
               {
                  _loc6_ = TRANSPORT_PROBLEM[_loc5_];
               }
               break;
            case ConversationList.CANT_GO_HOME:
               if(_loc5_ in CANT_GO_HOME)
               {
                  _loc6_ = CANT_GO_HOME[_loc5_];
               }
               break;
            case ConversationList.SEARCH_TOILET:
               if(_loc5_ in SEARCH_TOILET)
               {
                  _loc6_ = SEARCH_TOILET[_loc5_];
               }
               break;
            case ConversationList.NO_ATM:
               if(_loc5_ in NO_ATM)
               {
                  _loc6_ = NO_ATM[_loc5_];
               }
               break;
            case ConversationList.SEARCH_ATM:
               if(_loc5_ in SEARCH_ATM)
               {
                  _loc6_ = SEARCH_ATM[_loc5_];
               }
               break;
            default:
               _loc6_ = param2;
         }
         _loc4_ = _loc6_.length > 0 ? _loc6_[Math.floor(Math.random() * _loc6_.length)] : "";
         if(param2 == ConversationList.TRANSPORT_PROBLEM)
         {
            _loc8_ = param1.restRoomTarget != null ? param1.restRoomTarget.onFloor : (param1.currentDestination != null ? param1.currentDestination.onFloor : null);
            _loc9_ = _loc8_ == null ? "ground floor" : "floor " + (_loc3_.floorList.indexOf(_loc8_) + 1);
            _loc4_ = _loc4_.replace(/&fn/g,_loc9_);
            _loc10_ = _loc3_.floorList.indexOf(_loc8_);
            _loc11_ = _loc3_.floorList.indexOf(param1.onFloor);
            _loc9_ = _loc10_ > _loc11_ ? "up" : "down";
            _loc4_ = _loc4_.replace(/&go/g,_loc9_);
         }
         else if(ConversationList.SEARCH_DESTINATION.indexOf(param2) >= 0)
         {
            _loc4_ = _loc4_.replace(/&btqgen/g,param1.gender ? "tuxedo" : "gown");
            _loc4_ = _loc4_.replace(/&jwlgen/g,param1.gender ? "her" : "him");
         }
         var _loc7_:* = "";
         if(param1.destinationTargetList.length > 0)
         {
            _loc7_ = BoothList.compareShowNameByType(param1.destinationTargetList[0]);
         }
         else if(param1.currentDestination != null)
         {
            _loc7_ = BoothList.compareShowNameByType(Utility.getClass(param1.currentDestination));
         }
         return _loc4_.replace(/&cd/g,_loc7_);
      }
      
      public static function getConversationDestinationArray(param1:Object) : Array
      {
         var _loc4_:* = undefined;
         var _loc2_:* = new Array();
         var _loc3_:* = Utility.getClass(param1);
         if(param1.currentDestination is Hall && param1.currentDestination.currentEvent != BoothHall.NONE)
         {
            if(_loc3_ in SEARCH_HALL)
            {
               if(param1.currentDestination.currentEvent in SEARCH_HALL[_loc3_])
               {
                  _loc2_ = SEARCH_HALL[_loc3_][param1.currentDestination.currentEvent];
               }
               else if("other" in SEARCH_HALL[_loc3_])
               {
                  _loc2_ = SEARCH_HALL[_loc3_]["other"];
               }
               else
               {
                  _loc2_ = ConversationList.getDestinationArray(param1);
               }
            }
         }
         else if(_loc3_ in SEARCH_DESTINATION)
         {
            if(param1.destinationTargetList.length > 0)
            {
               if(param1.destinationTargetList[0] in SEARCH_DESTINATION[_loc3_])
               {
                  _loc2_ = SEARCH_DESTINATION[_loc3_][param1.destinationTargetList[0]];
               }
               else if("other" in SEARCH_DESTINATION[_loc3_])
               {
                  _loc2_ = SEARCH_DESTINATION[_loc3_]["other"];
               }
               else
               {
                  _loc2_ = ConversationList.getDestinationArray(param1);
               }
            }
            else if(param1.currentDestination != null)
            {
               _loc4_ = Utility.getClass(param1.currentDestination);
               if(_loc4_ in SEARCH_DESTINATION[_loc3_])
               {
                  _loc2_ = SEARCH_DESTINATION[_loc3_][_loc4_];
               }
               else if("other" in SEARCH_DESTINATION[_loc3_])
               {
                  _loc2_ = SEARCH_DESTINATION[_loc3_]["other"];
               }
               else
               {
                  ConversationList.getDestinationArray(param1);
               }
            }
            else if(_loc3_ in WALKING_AROUND)
            {
               _loc2_ = WALKING_AROUND[_loc3_];
            }
            else
            {
               _loc2_ = ConversationList.WALKING_AROUND;
            }
         }
         else
         {
            _loc2_ = ConversationList.getDestinationArray(param1);
         }
         return _loc2_;
      }
      
      public static function getHomeConversationArray(param1:Object) : Array
      {
         var _loc2_:* = new Array();
         var _loc3_:* = Utility.getClass(param1);
         if(_loc3_ in WANT_GO_HOME)
         {
            _loc2_ = WANT_GO_HOME[_loc3_][3 - param1.statification];
         }
         else
         {
            _loc2_ = ConversationList.WANT_GO_HOME[3 - param1.statification];
         }
         return _loc2_;
      }
      
      public static function getNotFoundRestroomArray(param1:Object) : Array
      {
         var _loc2_:* = new Array();
         var _loc3_:* = Utility.getClass(param1);
         if(_loc3_ in NO_TOILET)
         {
            _loc2_ = NO_TOILET[_loc3_][3 - param1.statification];
         }
         else
         {
            _loc2_ = ConversationList.NO_TOILET[3 - param1.statification];
         }
         return _loc2_;
      }
   }
}

