package Instance.constant
{
   import Instance.*;
   import Instance.modules.*;
   
   public class ConversationList
   {
      
      public static const TRANSPORT_PROBLEM:* = ["How I can reach &fn.","I can\'t reach my destination yet.","Wierd! There is no elevator\nnor escalator to access &fn."];
      
      public static const CANT_GO_HOME:* = ["Help me! I was trapped here!","Where the way to go home.","I miss my home.","Please help me to get out\nfrom this wierd mall!"];
      
      public static const SEARCH_TOILET:* = ["I need to wash my hand.","Nature\'s call. Have to hurry.","I have to go to restroom."];
      
      public static const NO_TOILET:* = [["No more restroom here? Too Bad.","It\'s a great mall&spbut lack of restrooms."],["I\'ll just go home&spand pee there.","This mall will be good&spif more restrooms exist."],["This mall is suck,&speven toilets are too little.","Weird mall with less restroom."],["Damn! Idiot architect has&spforgot to build more restroom.","This is a suck mall that does not&spconsider the needs of visitor\'s sanitation."]];
      
      public static const NO_ATM:* = ["Enough for today.&spI ran out of money.","I wish I brought more money.","I have to save my money.&spBetter go home now."];
      
      public static const SEARCH_ATM:* = ["My money has runs out.","I\'ll take my money from ATM&spso I can shop more","Need to take money immediately!"];
      
      public static const WANT_GO_HOME:* = [["Great mall but&spI have to go home now.","Wonderful. I\'ll come&spback here next time."],["Enough for today.","I\'d better to go home now."],["This mall is suck.","Maybe I won\'t come here again&spfor long time."],["This is the worst place&spI have ever visited","I will never come here anymore&spfor the entire of my life."]];
      
      public static const SEARCH_DESTINATION:* = [["I think I got cold.","I need lots of pills.","Have to buy antibiotics&spfor my niece.","Have to buy antibiotics&spfor my nephew.","Have to buy antibiotics&spfor my daughter.","Have to buy antibiotics&spfor my son.","Have to buy medicine&spfor my niece.","Have to buy medicine&spfor my nephew.","Have to buy medicine&spfor my daughter.","Have to buy medicine&spfor my son.","Have to buy vitamin&spfor my niece.","Have to buy vitamin&spfor my nephew.","Have to buy vitamin&spfor my daughter.","Have to buy vitamin&spfor my son.","*coughing*","*sneezing*"],["Tribal tattoo would&splook nice on mine.","I want a new tattoo&spon my back.","Desperately want&spa tattoo on my neck.","Body painting....&spSeems good."],["New cloth for my child&spwill be nice.","I want to buy pacifier.","My baby diapers&spare running out."],["My phone has broken.","A new tablet would be cool.","I think I need to&spbuy few battery for my phone."],["Going to be a book-o-holic today."
      ,"On the mood of reading romance story.","Got to buy cooking magazines.","New novel has been released."],["Need &btqgen for tonight.","Victoria\'s dress looks beautiful.","My suit have just torn."],["Need a haircut immediately!","My nails need some treatment.","Desperately want to dye my hair."],["I want to buy a guitar.","We need a new drum for our band.","I want to practice violin&spbut I don\'t have violin.","My trumpet has broken. Need to repair this."],["My daughter wants a teddy bear.","Need new toys for my son.","New robot models have been launched.","I need to complete&spthe 35th Super Ranger collection figure."],["Need a new soccer ball.","My baseball bat has broken.&spNeed a new one.","I need a basket ball.","I want a pair of shoes&splike David Backem\'s."],["I want to buy a golden necklace.","I\'m searching for a pair&spof earrings for her gift.","Need a diamond ring to propose &jwlgen.","New bracelet will look good on me."],["I want to buy fruits.","I need spices.","Today\'s menu is salad."
      ,"I had to shop for household monthly."],["Strawberry cake sounds yummy.","My sister loves cakes.","My brother loves cakes.","Cream Cake... hmm."],["I want a cup of&spvanilla sundae.","I want a cup of&spchoco sundae.","I want a cup of&spstrawberry sundae.","Gelato ice cream...hmm.","I want something&spsweet and cool."],["A bite of delicious burger..hmmm.","Cheese burger wanted!","I miss american hotdog.","I want french fries."],["My child loves sweets.","Some candies for&spher would be nice.","Some candies for&sphim would be nice.","Buy some milky candies for my grandma.","I want something sweet."],["Japanese food sounds good.","I want a sushi!!!","Salmon sushi looks tasty."],["Need to satisfy&spmy stomach with some meat.","Grill ribs sounds good.","Black pepper steak wanted!","Steak..steak..steak..."],["Hmm.. Suddenly want&spsome caramel macchiato.","Time to hang out..and&spa cup of capuccino.","I\'ll just enjoy a glass of frapuccino."],["Beer...Beer...Beer...","Need some liquors for&sptonight\'s celebration."
      ,"My babe would like a&spbottle of wine for dinner."],["I want to play all day.","Play a shooting game sounds great.","Heard that they\'ve opened&spa new arcade machine.","I\'ll improve my Dance Dance Restoration&spskill today and beat my last score."],["Tom Crush is starring on James Blonde.","Hairy Potter is on the cinema.","Transformen the movie in 3D now.","Here comes AveRangers movie!!&spAsemble!!"]];
      
      public static var SEARCH_HALL:* = new Array();
      
      public static const WALKING_AROUND:* = ["I still have no destination yet.","Maybe I\'ll just walking around&spbefore decide my next destination.","Let see what available in this mall."];
      
      public static var ANSWER_GREETING_1:* = [[{
         "comment":"Perfect!",
         "nextComment":null
      },{
         "comment":"Great!",
         "nextComment":null
      }],[{
         "comment":"I\'m fine!",
         "nextComment":null
      },{
         "comment":"Not bad.",
         "nextComment":null
      }],[{
         "comment":"I\'m not good today.",
         "nextComment":null
      },{
         "comment":"I feel sick!",
         "nextComment":null
      }],[{
         "comment":"Don\'t talk with me now!\nI\'m in bad mood!",
         "nextComment":null
      }]];
      
      public static var ANSWER_GREETING_2:* = [[{
         "comment":"Shoping of course.",
         "nextComment":null
      }],[{
         "comment":"I\'m looking something tasty.",
         "nextComment":null
      }],[{
         "comment":"I was stress in home.\nMaybe I can enjoy somewhere else.",
         "nextComment":null
      }],[{
         "comment":"I don\'t know what\nI\'m doing here.",
         "nextComment":null
      }],[{
         "comment":"Just walking around.",
         "nextComment":null
      }]];
      
      public static var ANSWER_GREETING_3:* = [[{
         "comment":"I wish to go &ds.&cn",
         "nextComment":null
      }],[{
         "comment":"Nowhere. I just walking around",
         "nextComment":null
      }],[{"comment":"I have to go home now."}]];
      
      public static var TOILET_HURRY:* = [{
         "comment":"Sorry! I\'m in urgent.",
         "nextComment":null
      },{
         "comment":"Nature\'s call. Sorry!",
         "nextComment":null
      }];
      
      public static var GREETING:* = [{
         "comment":"Hi! How are you?",
         "nextComment":ANSWER_GREETING_1
      },{
         "comment":"Hi pal!\nWhat are you doing here?",
         "nextComment":ANSWER_GREETING_2
      },{
         "comment":"Hello!\nWhere are you going?",
         "nextComment":ANSWER_GREETING_3
      }];
      
      public static var ANSWER_TERRACE_1_1:* = [{
         "comment":"That\'s right.",
         "nextComment":[{
            "comment":"When they\'re suitable,\npopularity will be increased.",
            "nextComment":[{
               "comment":"But if they\'re not suitable,\npopularity will be decreased.",
               "nextComment":null
            }]
         }],
         "sameSpeaker":true
      }];
      
      public static var ANSWER_TERRACE_1_2:* = [{
         "comment":"Oh really?",
         "nextComment":[{
            "comment":"I wish I can met anyone here",
            "nextComment":null
         }],
         "sameSpeaker":true
      }];
      
      public static var ANSWER_TERRACE_1_3_1:* = [{
         "comment":"Don\'t worry about it.",
         "nextComment":[{
            "comment":"They can be neutralized\nby security.",
            "nextComment":null,
            "tipsCode":"antiVillain"
         }],
         "sameSpeaker":true
      }];
      
      public static var ANSWER_TERRACE_1_3:* = [{
         "comment":"I often see them throw dump anywhere.",
         "nextComment":ANSWER_TERRACE_1_3_1
      }];
      
      public static var ANSWER_TERRACE_1_4:* = [{
         "comment":"Don\'t worry.\nYou can use ATM.",
         "nextComment":null,
         "tipsCode":"atmFunction"
      }];
      
      public static var ANSWER_TERRACE_1_5:* = [{
         "comment":"That\'s right. But when hiring staff their\nwork area will be set at the spesific floor.",
         "nextComment":null,
         "tipsCode":"shiftKey"
      }];
      
      public static var ANSWER_TERRACE_1:* = [{
         "comment":"Each booth has compatibility one to another.",
         "nextComment":ANSWER_TERRACE_1_1,
         "tipsCode":"boothCompatibility"
      },{
         "comment":"Any celebrities will come this mall\nif several conditions are fulfilled.",
         "nextComment":ANSWER_TERRACE_1_2,
         "tipsCode":"specialVisitorArrival"
      },{
         "comment":"Someone with red bandanda is a bad person.",
         "nextComment":ANSWER_TERRACE_1_3,
         "sameSpeaker":true
      },{
         "comment":"If I bring more money I can spend more.",
         "nextComment":[{
            "comment":"But I\'m afraid to bring too much.",
            "nextComment":ANSWER_TERRACE_1_4
         }],
         "sameSpeaker":true
      },{
         "comment":"By hold SHIFT key when when building or hiring staff\ncan make duplicate repeat the action quickly",
         "nextComment":ANSWER_TERRACE_1_5
      }];
      
      public static var ANSWER_TERRACE_2_1:* = [{
         "comment":"Because we can find restroom faster.",
         "nextComment":[{
            "comment":"It\'s waste time if have to go up and down\njust to find a restroom.",
            "nextComment":[{
               "comment":"Hey! You\'re right!",
               "nextComment":null
            }]
         }],
         "sameSpeaker":true,
         "tipsCode":"restroomEffectiveity"
      }];
      
      public static var ANSWER_TERRACE_2_2:* = [{
         "comment":"Restroom and food booth is not\nsuitable because of stink or something.",
         "nextComment":[{
            "comment":"Oh.. I see",
            "nextComment":null
         }],
         "tipsCode":"restroomNotCompatible"
      }];
      
      public static var ANSWER_TERRACE_2_3:* = [{
         "comment":"They are people you know. They\'re entertainers.\nThey\'re hired to make us happy.",
         "nextComment":[{
            "comment":"Hmmm. I think there are\npeople like that too here.",
            "nextComment":null
         }],
         "tipsCode":"entertainer"
      }];
      
      public static var ANSWER_TERRACE_2:* = [{
         "comment":"They build restroom at each floor.\nWhy they\'re doing that?",
         "nextComment":ANSWER_TERRACE_2_1
      },{
         "comment":"They never build restroom and\nfood booth in the adjacent.",
         "nextComment":ANSWER_TERRACE_2_2
      },{
         "comment":"They have many stuffed animals.\nWhat are they anyway?",
         "nextComment":ANSWER_TERRACE_2_3
      }];
      
      public static var ANSWER_TERRACE_3_FIN:* = [{
         "comment":"Everything has adventage\nand disadventage.",
         "nextComment":null,
         "tipsCode":"elevatorAndEscalator"
      }];
      
      public static var ANSWER_TERRACE_3_1:* = [{
         "comment":"But it has limited capacity.",
         "nextComment":ANSWER_TERRACE_3_FIN
      }];
      
      public static var ANSWER_TERRACE_3_2:* = [{
         "comment":"But it moves slowly.",
         "nextComment":ANSWER_TERRACE_3_FIN
      }];
      
      public static var ANSWER_TERRACE_3:* = [{
         "comment":"Elevator. Because it moves faster.",
         "nextComment":ANSWER_TERRACE_3_1
      },{
         "comment":"Escalator. Because I don\'t need to wait.",
         "nextComment":ANSWER_TERRACE_3_2
      }];
      
      public static var TERRACE:* = [{
         "comment":"Hey do you know about this?",
         "nextComment":ANSWER_TERRACE_1,
         "sameSpeaker":true
      },{
         "comment":"I heard rumor about\nnext town mall.",
         "nextComment":ANSWER_TERRACE_2,
         "sameSpeaker":true
      },{
         "comment":"Which one do you like better?\nElevator or Escalator?",
         "nextComment":ANSWER_TERRACE_3
      }];
      
      SEARCH_HALL["Car Show"] = ["I love car stuffs","Car exhibition is the&spreason why I came here today","I want to see the cars,&spI think they\'re cool"];
      SEARCH_HALL["Electronic Expo"] = ["I heard that there is electronic sale here","The New OhPad5 has been released.&spI should check it on the exhibition","Need new LCD TV","My speaker has just broken"];
      SEARCH_HALL["Live Concert"] = ["I hope I can make it to the live concert","Sinking Park is on stage, man!","I heard the live was cool,&spI need to see them myself"];
      SEARCH_HALL["Orchestra"] = ["Hurry, hurry,&spI can\'t miss the glamorous orchestra","The conductor is a famous one,&spI have to see the concert","The harmony sounds so elegant"];
      
      public function ConversationList()
      {
         super();
      }
      
      public static function getRandomConversation(param1:Object, param2:Object) : Object
      {
         var _loc3_:* = null;
         var _loc4_:* = null;
         if(param2 == GREETING)
         {
            _loc4_ = param2;
         }
         else if(param2 == ANSWER_GREETING_1)
         {
            if(param1.needToGo())
            {
               _loc4_ = TOILET_HURRY;
            }
            else
            {
               _loc4_ = param2[3 - param1.statification];
            }
         }
         else if(param2 == ANSWER_GREETING_2)
         {
            if(param1.needToGo())
            {
               _loc4_ = TOILET_HURRY;
            }
            else if(BoothList.GENERAL_STORE_LIST.indexOf(param1.currentDestination) >= 0)
            {
               _loc4_ = param2[0];
            }
            else if(BoothList.FOOD_CENTER_LIST.indexOf(param1.currentDestination) >= 0)
            {
               _loc4_ = param2[1];
            }
            else if(BoothList.ENTERTAINMENT_LIST.indexOf(param1.currentDestination) >= 0)
            {
               _loc4_ = param2[2];
            }
            else if(param1.destinationTargetList.length > 0)
            {
               _loc4_ = param2[3];
            }
            else
            {
               _loc4_ = param2[4];
            }
         }
         else if(param2 == ANSWER_GREETING_3)
         {
            if(param1.currentDestination != null)
            {
               _loc4_ = param2[0];
            }
            else if(param1.goHome)
            {
               _loc4_ = param2[2];
            }
            else
            {
               _loc4_ = param2[1];
            }
         }
         else
         {
            _loc4_ = param2;
         }
         var _loc5_:* = Utility.cloning(_loc4_[Math.floor(Math.random() * _loc4_.length)]);
         var _loc6_:* = _loc5_.comment;
         if(param1.destinationTargetList.length > 0)
         {
            _loc6_ = _loc6_.replace(/&ds/g,"to " + BoothList.compareShowNameByType(param1.destinationTargetList[0]).toLowerCase());
            if(!param1.needToGo())
            {
               if(param1.currentDestination == null || param1.currentDestination is FacilityTerrace)
               {
                  _loc6_ = _loc6_.replace(/&cn/g,"\nBut I have not found it yet.");
               }
               else if(param1.currentDestination is param1.destinationTargetList[0])
               {
                  _loc6_ = _loc6_.replace(/&cn/g,"\nI need something there");
               }
               else
               {
                  _loc6_ = _loc6_.replace(/&cn/g,"\nBut I have to go somewhere else.");
               }
            }
            else
            {
               _loc6_ = _loc6_.replace(/&cn/g,"\nBut I will search a restroom first.");
            }
         }
         else if(param1.currentDestination != null && !(param1.currentDestination is FacilityTerrace))
         {
            _loc6_ = _loc6_.replace(/&ds/g,"to " + BoothList.compareShowNameByType(Utility.getClass(param1.currentDestination)).toLowerCase());
            if(param1.needToGo())
            {
               _loc6_ = _loc6_.replace(/&cn/g,"\nBut I will search a restroom first.");
            }
            else if(param1.currentDestination is FacilityATM)
            {
               _loc6_ = _loc6_.replace(/&cn/g,"\nLooks like the money that I brought was not enough.");
            }
            else
            {
               _loc6_ = _loc6_.replace(/&cn/g,"\nThere seems to be something good there.");
            }
         }
         else if(!param1.goHome)
         {
            _loc6_ = _loc6_.replace(/&ds/g,"anywhere");
            _loc6_ = _loc6_.replace(/&cn/g,"");
         }
         else
         {
            _loc6_ = _loc6_.replace(/&ds/g,"home");
            _loc6_ = _loc6_.replace(/&cn/g,"");
         }
         _loc5_.comment = _loc6_;
         return _loc5_;
      }
      
      public static function getSingleConversation(param1:Object, param2:Array) : String
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc3_:* = param1.world;
         var _loc4_:* = "";
         if(!(param1 as VisitorSpecial))
         {
            _loc4_ = param2.length > 0 ? param2[Math.floor(Math.random() * param2.length)] : "";
            if(param2 == TRANSPORT_PROBLEM)
            {
               _loc5_ = param1.restRoomTarget != null ? param1.restRoomTarget.onFloor : (param1.currentDestination != null ? param1.currentDestination.onFloor : null);
               _loc6_ = _loc5_ == null ? "ground floor" : "floor " + (_loc3_.floorList.indexOf(_loc5_) + 1);
               _loc4_ = _loc4_.replace(/&fn/g,_loc6_);
            }
            else if(SEARCH_DESTINATION.indexOf(param2) >= 0)
            {
               _loc4_ = _loc4_.replace(/&btqgen/g,param1.gender ? "tuxedo" : "gown");
               _loc4_ = _loc4_.replace(/&jwlgen/g,param1.gender ? "her" : "him");
            }
         }
         else
         {
            _loc4_ = SpecialVisitorConversation.getSingleConversation(param1,param2);
         }
         return _loc4_;
      }
      
      public static function getConversationDestinationArray(param1:Object) : Array
      {
         var _loc2_:* = new Array();
         if(!(param1 as VisitorSpecial))
         {
            _loc2_ = getDestinationArray(param1);
         }
         else
         {
            _loc2_ = SpecialVisitorConversation.getConversationDestinationArray(param1);
         }
         return _loc2_;
      }
      
      public static function getDestinationArray(param1:Object) : Array
      {
         var _loc3_:* = undefined;
         var _loc2_:* = new Array();
         if(param1.currentDestination is Hall && param1.currentDestination.currentEvent != BoothHall.NONE)
         {
            if(param1.currentDestination.currentEvent in SEARCH_HALL)
            {
               _loc2_ = SEARCH_HALL[param1.currentDestination.currentEvent];
            }
         }
         else if(param1.destinationTargetList.length > 0)
         {
            _loc3_ = BoothList.BOOTH_AVAILABLE.indexOf(param1.destinationTargetList[0]);
            if(_loc3_ in SEARCH_DESTINATION)
            {
               _loc2_ = SEARCH_DESTINATION[_loc3_];
            }
         }
         else if(param1.currentDestination != null && !(param1.currentDestination is FacilityTerrace))
         {
            _loc3_ = BoothList.BOOTH_AVAILABLE.indexOf(Utility.getClass(param1.currentDestination));
            if(_loc3_ in SEARCH_DESTINATION)
            {
               _loc2_ = SEARCH_DESTINATION[_loc3_];
            }
         }
         else
         {
            _loc2_ = WALKING_AROUND;
         }
         return _loc2_;
      }
      
      public static function getHomeConversationArray(param1:Object) : Array
      {
         var _loc2_:* = new Array();
         if(!(param1 as VisitorSpecial))
         {
            _loc2_ = WANT_GO_HOME[3 - param1.statification];
         }
         else
         {
            _loc2_ = SpecialVisitorConversation.getHomeConversationArray(param1);
         }
         return _loc2_;
      }
      
      public static function getNotFoundRestroomArray(param1:Object) : Array
      {
         var _loc2_:* = new Array();
         if(!(param1 as VisitorSpecial))
         {
            _loc2_ = NO_TOILET[3 - param1.statification];
         }
         else
         {
            _loc2_ = SpecialVisitorConversation.getHomeConversationArray(param1);
         }
         return _loc2_;
      }
      
      public static function getInitialConversation(param1:Array) : Object
      {
         var _loc2_:* = null;
         if(param1.length >= 0)
         {
            _loc2_ = param1[Math.floor(Math.random() * param1.length)];
         }
         return _loc2_;
      }
      
      public static function getConversationType(param1:String) : Array
      {
         var _loc2_:* = new Array();
         if(param1 == "Greet")
         {
            _loc2_ = GREETING.concat();
         }
         else if(param1 == "Terrace")
         {
            _loc2_ = TERRACE.concat();
            if(Calculate.chance(60))
            {
               if(2 in _loc2_)
               {
                  _loc2_.splice(2,1);
               }
            }
         }
         return _loc2_;
      }
   }
}

