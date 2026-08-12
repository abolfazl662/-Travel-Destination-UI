import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ui/model/ModelTravel.dart';
import 'package:expandable_text/expandable_text.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: BodyTop());
  }
}

class BodyTop extends StatefulWidget {
  const BodyTop({super.key});

  @override
  State<BodyTop> createState() => _BodyTopState();
}

class _BodyTopState extends State<BodyTop> {
  // ignore: non_constant_identifier_names, unused_field
  int _SelectIndex = 0;
  double imagesize = 80;
  Color TempColor(int temp) {
    if (temp >= 40) {
      return Colors.red;
    } else if (temp >= 30) {
      return Colors.orange;
    } else {
      return const Color.fromARGB(255, 107, 183, 246);
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: size.height / 1.8,
                color: Colors.white,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: size.height / 2,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(travelmodel[_SelectIndex].image),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(90),
                          bottomRight: Radius.circular(90),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 5,
                      left: 5,
                      top: 0,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(25, 16, 25, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  iconChangeLike = !iconChangeLike;
                                });
                              },
                              child: Container(
                                width: 140,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: const Color.fromARGB(
                                    113,
                                    255,
                                    255,
                                    255,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 70,
                                      child: Icon(
                                        iconChangeLike
                                            ? CupertinoIcons.hand_thumbsup_fill
                                            : CupertinoIcons.hand_thumbsup,
                                        fontWeight: FontWeight(600),
                                        size: 25,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          child: Text(
                                            "│",
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontWeight: FontWeight(900),
                                              fontSize: 25,
                                              color: const Color.fromARGB(
                                                255,
                                                121,
                                                121,
                                                121,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // ignore: prefer_interpolation_to_compose_strings
                                    Text(
                                      // ignore: prefer_interpolation_to_compose_strings
                                      travelmodel[_SelectIndex].like + "K",
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight(800),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  IconChange = !IconChange;
                                });
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color.fromARGB(
                                    113,
                                    255,
                                    255,
                                    255,
                                  ),
                                ),
                                child: Icon(
                                  IconChange
                                      ? CupertinoIcons.bookmark_fill
                                      : CupertinoIcons.bookmark,
                                  fontWeight: FontWeight(600),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 85,
                      child: SizedBox(
                        width: 120,
                        height: double.maxFinite,
                        child: ListView.builder(
                          itemCount: travelmodel.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  _SelectIndex = index;
                                });
                              },
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: AnimatedContainer(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 4,
                                        ),
                                        borderRadius: BorderRadius.circular(25),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            travelmodel[index].image,
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      width: _SelectIndex == index
                                          ? imagesize + 20
                                          : imagesize,
                                      height: _SelectIndex == index
                                          ? imagesize + 20
                                          : imagesize,
                                      duration: Duration(milliseconds: 300),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 80,
                      left: 50,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            travelmodel[_SelectIndex].name,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight(800),
                            ),
                          ),
                          Row(
                            children: [
                              Icon(
                                CupertinoIcons.placemark_fill,
                                color: Colors.white,
                                size: 15,
                              ),
                              Text(
                                travelmodel[_SelectIndex].location,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight(500),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                //اندازه صفحه
                width: double.infinity,
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Card(
                          elevation: 0,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(25),
                            side: BorderSide(
                              color: const Color.fromARGB(75, 158, 158, 158),
                              width: 2,
                            ),
                          ),
                          // ignore: sized_box_for_whitespace
                          child: Container(
                            width: 110,
                            height: 110,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  "Distance",
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight(700),
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  "${travelmodel[_SelectIndex].distance} KM",
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight(700),
                                    fontSize: 25,
                                    color: const Color.fromARGB(
                                      255,
                                      107,
                                      183,
                                      246,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Card(
                          elevation: 0,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(25),
                            side: BorderSide(
                              color: const Color.fromARGB(75, 158, 158, 158),
                              width: 2,
                            ),
                          ),
                          // ignore: sized_box_for_whitespace
                          child: Container(
                            width: 110,
                            height: 110,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  "Temp",
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight(700),
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  "${travelmodel[_SelectIndex].temp} \u00b0 C",
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight(700),
                                    fontSize: 25,
                                    color: TempColor(
                                      int.parse(travelmodel[_SelectIndex].temp),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Card(
                          elevation: 0,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(25),
                            side: BorderSide(
                              color: const Color.fromARGB(75, 158, 158, 158),
                              width: 2,
                            ),
                          ),
                          // ignore: sized_box_for_whitespace
                          child: Container(
                            width: 110,
                            height: 110,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  "Rating",
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight(700),
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  "${travelmodel[_SelectIndex].rating} /5",
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight(700),
                                    fontSize: 25,
                                    color: const Color.fromARGB(
                                      255,
                                      107,
                                      183,
                                      246,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(1, 30, 0, 0),
                      child: SizedBox(
                        width: 350,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(1, 0, 0, 0),
                              child: Text(
                                "Description",
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight(500),
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            ExpandableText(
                              travelmodel[_SelectIndex].direction,
                              textDirection: TextDirection.ltr,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight(400),
                              ),
                              expandText: "Read more",
                              collapseText: "Show less",
                              linkColor: Colors.grey,
                            ),
                          ],
                        ), //price and .....
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(30, 30, 0, 0),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              width: 210,
                              child: Text(
                                "Total Price",
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 15,
                                  fontWeight: FontWeight(500),
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 220,
                              height: 40,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                child: Text(
                                  // ignore: prefer_interpolation_to_compose_strings
                                  " \$ " + travelmodel[_SelectIndex].price,
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight(900),
                                    fontSize: 35,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text("This APP is not Complated",style: TextStyle(fontFamily: 'Inter',fontWeight: FontWeight(800)),),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      "Close",
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black,
                            ),
                            child: Icon(
                              CupertinoIcons.arrow_right,
                              color: Colors.white,
                              size: 50,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

bool IconChange = false;
bool iconChangeLike = false;
