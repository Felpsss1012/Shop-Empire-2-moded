package Instance.constant
{
   public class UpgradeList
   {
      
      public static const UPGRADE_AVAILABLE:* = [{
         "header":"Special Trolley",
         "description":"Make visitor bring more money so they\'re able to buy more items.",
         "unlock":1,
         "price":30000
      },{
         "header":"Cute Shoping Bag",
         "description":"Make Visitor to visit other shop often.",
         "unlock":1,
         "price":15000
      },{
         "header":"Super Mop",
         "description":"Janitor clean faster.",
         "unlock":1,
         "price":25000
      },{
         "header":"Basement Lv 1",
         "description":"Enable to access level 1 basement and parking lot.",
         "unlock":1,
         "price":20000
      },{
         "header":"Basement Lv 2",
         "description":"Enable to access level 2 basement and subway.",
         "unlock":3,
         "price":35000,
         "requirmentInfo":"Require: Basement Lv 1"
      },{
         "header":"Basement Lv 3",
         "description":"Enable to access level 3 basement and visitor\'s mood increase faster.",
         "unlock":4,
         "price":50000,
         "requirmentInfo":"Require: Basement Lv 2"
      },{
         "header":"Expert Bin",
         "description":"Reduces trashes thrown by visitors, except the villain ones.",
         "unlock":2,
         "price":45000
      },{
         "header":"Super Shoes",
         "description":"Allow securities to dash.",
         "unlock":1,
         "price":30000
      },{
         "header":"Fine Battery",
         "description":"Electrician repair booth faster.",
         "unlock":2,
         "price":55000
      },{
         "header":"Amazing LCD TV",
         "description":"Increace each visitor\'s patience.",
         "unlock":3,
         "price":70000
      },{
         "header":"Super Vitamin",
         "description":"Employee\'s stamina reduce slower.",
         "unlock":3,
         "price":90000
      },{
         "header":"Free Wi-Fi",
         "description":"Reduce chance visitors to go home.",
         "unlock":3,
         "price":70000
      },{
         "header":"Wagyu Red Meat",
         "description":"Visitors buy more item at burger store or steak n grill.",
         "unlock":3,
         "price":45000
      },{
         "header":"Cool Mannequin",
         "description":"Visitors buy more item at boutique.",
         "unlock":2,
         "price":20000
      },{
         "header":"Glamorous Speaker",
         "description":"More visitors interest to your hall.",
         "unlcok":5,
         "price":120000
      },{
         "header":"Red Carpet",
         "description":"Increase chance special visitor to visit your mall.",
         "unlock":4,
         "price":55000
      },{
         "header":"Sensitive Alarm",
         "description":"Alarm rung often when being robbed.",
         "unlock":4,
         "price":80000
      },{
         "header":"Strong Wire",
         "description":"Elevator move faster.",
         "unlock":5,
         "price":75000
      },{
         "header":"Deluxe Elevator",
         "description":"Increase each elevator\'s maximum capacity.",
         "unlock":4,
         "price":60000
      },{
         "header":"Prohibition Sign",
         "description":"Reduce number villain visitor to come your mall.",
         "unlock":3,
         "price":50000
      },{
         "header":"Royal Sugar",
         "description":"Visitors buy more item at cafe, cake, ice cream or candy shop.",
         "unlock":2,
         "price":50000
      },{
         "header":"Segway",
         "description":"Securities don\'t lose stamina while walking or running.",
         "unlock":4,
         "price":95000
      },{
         "header":"Generator Set",
         "description":"Reduce electricity trouble.",
         "unlock":1,
         "price":45000
      },{
         "header":"Motivation",
         "description":"Increase experience gain of each employee.",
         "unlock":2,
         "price":20000
      },{
         "header":"Awsome CCTV",
         "description":"Reduce number of bandit.",
         "unlock":4,
         "price":50000
      },{
         "header":"Da Vinci\'s Art",
         "description":"Visitor\'s mood increased every time.",
         "unlock":4,
         "price":100000
      },{
         "header":"Broadcast",
         "description":"Boost popularity gain",
         "unlock":5,
         "price":150000
      },{
         "header":"Pearl Soap",
         "description":"Visitor mood increase after exit from restroom",
         "unlock":5,
         "price":30000
      },{
         "header":"Super Engine",
         "description":"Escalator move faster",
         "unlock":5,
         "price":30000
      },{
         "header":"Air Refresher",
         "description":"Reduce number of trash",
         "unlock":4,
         "price":75000
      }];
      
      public function UpgradeList()
      {
         super();
      }
      
      public static function getUpgradeByName(param1:String) : Object
      {
         var _loc2_:* = null;
         var _loc3_:* = 0;
         while(_loc3_ < UPGRADE_AVAILABLE.length)
         {
            if(UPGRADE_AVAILABLE[_loc3_].header == param1)
            {
               _loc2_ = UPGRADE_AVAILABLE[_loc3_];
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

