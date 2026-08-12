// ignore_for_file: file_names
class TravelModel {
  String name;
  String location;
  String image;
  String temp;
  String rating;
  String distance;
  String direction;
  String price;
  String like;
  TravelModel({
  required this.name,
  required this.location,
  required this.image,
  required this.temp,
  required this.rating,
  required this.distance,
  required this.direction,
  required this.price,
  required this.like,
   });
}
List <TravelModel> travelmodel=[
  TravelModel(
  name: "Shiraz",
  location: "IRAN - SHIRAZ",
  image: "assets/images/1.jpg",
  temp: "35",
  rating: "4.2",
  distance: "7.3",
  direction: "Shiraz is one of the oldest cities of ancient Iran. In the 13th century, Shiraz became a leading center of the arts and letters. Two famous poets of Iran, Hafez and Saadi, are from Shiraz, whose tombs are on the north side of the current city boundaries. Shiraz is known as the city of poets, literature and flowers.",
  price: "50",
  like: "49",
         
 ),TravelModel(
  name: "Tehran",
  location: "IRAN - TEHRAN",
  image: "assets/images/2.jpg",
  temp: "38",
  rating: "5",
  distance: "1.2",
  direction: "Tehran[a] is the capital and largest city of Iran.[7] It is also the capital of Tehran province and the administrative center for Tehran County and its Central District.[8] With a population of around 9 million in the city,[9][10][11] and 16.8 million in the metropolitan area,[12] Tehran is the most populous city in Iran and West Asia,[13] the largest metropolitan area in the Middle East and the 24th-most-populous metropolitan area in the world. Greater Tehran includes several municipalities, including Eslamshahr, Shahriar, Qods, Malard, Golestan, Varamin, Pakdasht, Qarchak, Nasimshahr, Parand, Pardis, Andisheh, Fardis, Tajrish, and Rey.",
  price: "350",
    like: "128",
         
 ),TravelModel(
  name: "Gilan ",
  location: "IRAN - GILAN",
  image: "assets/images/3.jpg",
  temp: "25",
  rating: "4.6",
  distance: "6.5",
  direction: " is one of the 31 provinces of Iran, in the northwest of the country and southwest of the Caspian Sea. Its capital is the city of Rasht.[13] The province lies along the Caspian Sea, in Iran's Region 3, west of the province of Mazandaran, east of the province of Ardabil, and north of the provinces of Zanjan and Qazvin.[14] It borders Azerbaijan (Astara District) in the north.",
  price: "120",
  like: "12",       
 ),TravelModel(
  name: "S",
  location: "IRAN - BUSHEHR",
  image: "assets/images/C6.jpg",
  temp: "52",
  rating: "4.8",
  distance: "2.4",
  direction: "A number of alleged premodern references to Bushehr, including the first made by an Arab geographer in 1225, have been disputed as perhaps alluding to the modern city of Reishahr, a harbor 10 km to the south, where archaeological evidence points to the presence of a much older settlement.[6] Reishahr is also most likely equivalent to the town of Mesambria, a place the Greeks knew since the campaign of Nearchus (died 300 BC), and which also has been occasionally identified with Bushehr.[7]",
  price: "100",
  like: "93",

 )
];
