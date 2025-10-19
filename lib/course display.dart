import 'package:flutter/material.dart';

void main() {
  runApp(FlutterApp());
}

class FlutterApp extends StatelessWidget {
  final ValueNotifier<bool> _dark = ValueNotifier<bool>(true);
  final ValueNotifier<double> _widthFactor = ValueNotifier<double>(1.0);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: ValueListenableBuilder<bool>(
            valueListenable: _dark,
            builder: (context, color, child) {
              return ValueListenableBuilder<double>(
                valueListenable: _widthFactor,
                builder: (context, factor, child) {
                  return Scaffold(
                      backgroundColor:
                      _dark.value ? Colors.black : Colors.white,
                      appBar: AppBar(
                        actions: [
                          Switch(
                            value: _dark.value,
                            onChanged: (value) {
                              _dark.value = value;
                            },
                          ),
                          DropdownButton<double>(
                            value: _widthFactor.value,
                            onChanged: (value) {
                              _widthFactor.value = value!;
                            },
                            items: [
                              DropdownMenuItem<double>(
                                value: 0.5,
                                child: Text('Size: 50%'),
                              ),
                              DropdownMenuItem<double>(
                                value: 0.75,
                                child: Text('Size: 75%'),
                              ),
                              DropdownMenuItem<double>(
                                value: 1.0,
                                child: Text('Size: 100%'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      body: Center(
                          child: Container(
                            width: MediaQuery.of(context).size.width *
                                _widthFactor.value,
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CourseDisplay(),
                              ],
                            ),
                          )));
                },
              );
            }));
  }
}

class CourseDisplay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 390,
          height: 844,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: Colors.white),
          child: Stack(
            children: [
            Positioned(
            left: 0,
            top: 32,
            child: Container(
              width: 390,
              height: 177,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    child: Container(
                      width: 390,
                      height: 177,
                      decoration: BoxDecoration(color: Color(0xFFD9D9D9)),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: -32,
                    child: Container(
                      width: 391,
                      height: 300.77,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage("https://picsum.photos/391/301"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 32,
            child: Container(
              width: 390,
              height: 177,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.20, 0.80),
                  radius: 0,
                  colors: [Color(0x60018697), Color(0xFF00434C)],
                ),
              ),
            ),
          ),
          Positioned(
            left: 21,
            top: 42,
            child: Container(
              width: 24,
              height: 24,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4.22),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [],
              ),
            ),
          ),
          Positioned(
            left: 21,
            top: 566,
            child: Text(
              'Skills',
              style: TextStyle(
                color: Color(0xFF00707E),
                fontSize: 18,
                fontFamily: 'Plus Jakarta Sans',
                height: 0,
                letterSpacing: 0.90,
              ),
            ),
          ),
          Positioned(
            left: 347.39,
            top: 44,
            child: Container(
              width: 18.24,
              height: 21,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    child: Container(
                      width: 18.24,
                      height: 21,
                      padding: const EdgeInsets.all(5.62),
                      decoration: ShapeDecoration(
                        color: Color(0xFFD9EFF2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.62),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 394,
            top: 391,
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [],
              ),
            ),
          ),
          Positioned(
            left: 21,
            top: 317,
            child: Container(
              width: 347,
              height: 117,
              child: Stack(
                children: [
                Positioned(
                left: 0,
                top: 0,
                child: Text(
                  'Course Details',
                  style: TextStyle(
                    color: Color(0xFF00707E),
                    fontSize: 18,
                    fontFamily: 'Plus Jakarta Sans',
                    height: 0,
                    letterSpacing: 0.90,
                  ),
                ),
              ),
              Positioned(
                left: 2,
                top: 33,
                child: SizedBox(
                  width: 345,
                  child: Text.rich(
                    TextSpan(
                        children: [
                    TextSpan(
                    text: 'Visual Communication College`s Typography and Layout Design course explores the art and science of typography and layout composition. Learn how to effectively use typefaces, hierarchy, alignment, and grid systems to create visually compelling designs. Gain hands-on experience in editorial design, branding, and digital layouts  ',
                    style: TextStyle(
                    color: Color(0xFF6C6C6C),
                    fontSize: 11,
                    fontFamily: 'Plus Jakarta Sans',
                    height: 0,
                    letterSpacing: 0.17,
                  ),
                ),
                TextSpan(
                  text: 'Read More...',
                  style: TextStyle(
                    color: Color(0xFF00434C),
                    fontSize: 11,
                    fontFamily: 'Plus Jakarta Sans',
                    height: 0,
                    letterSpacing: 0.17,
                  ),
                ),
                ],
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ),
      ],
    ),
    ),
    ),
    Positioned(
    left: 37,
    top: 462,
    child: Container(
    width: 318,
    height: 80,
    child: Stack(
    children: [
    Positioned(
    left: 26,
    top: 0,
    child: Text(
    'Lectures',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 14,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.70,
    ),
    ),
    ),
    Positioned(
    left: 26,
    top: 31,
    child: Text(
    'Learning Time',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 14,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.70,
    ),
    ),
    ),
    Positioned(
    left: 26,
    top: 62,
    child: Text(
    'Certification',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 14,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.70,
    ),
    ),
    ),
    Positioned(
    left: 206,
    top: 2,
    child: Text(
    '50+ Lectures',
    style: TextStyle(
    color: Color(0xFF6C6C6C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.60,
    ),
    ),
    ),
    Positioned(
    left: 206,
    top: 33,
    child: Text(
    '4 Weeks',
    style: TextStyle(
    color: Color(0xFF6C6C6C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.60,
    ),
    ),
    ),
    Positioned(
    left: 206,
    top: 64,
    child: Text(
    'Online Certificate',
    style: TextStyle(
    color: Color(0xFF6C6C6C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.60,
    ),
    ),
    ),
    Positioned(
    left: 0,
    top: 2,
    child: Container(
    width: 15,
    height: 15,
    padding: const EdgeInsets.symmetric(horizontal: 1.88, vertical: 1.25),
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [],
    ),
    ),
    ),
    Positioned(
    left: 0,
    top: 33,
    child: Container(
    width: 15,
    height: 15,
    padding: const EdgeInsets.all(1.25),
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [],
    ),
    ),
    ),
    Positioned(
    left: 0,
    top: 62,
    child: Container(
    width: 15,
    height: 15,
    padding: const EdgeInsets.only(
    top: 0.62,
    left: 2.50,
    right: 2.50,
    bottom: 0.86,
    ),
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [],
    ),
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 22,
    top: 599,
    child: Container(
    width: 338,
    height: 71,
    child: Stack(
    children: [
    Positioned(
    left: 1,
    top: 0,
    child: Container(
    width: 95,
    height: 29,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: ShapeDecoration(
    shape: RoundedRectangleBorder(
    side: BorderSide(width: 1, color: Color(0xFFDDDDDD)),
    borderRadius: BorderRadius.circular(20),
    ),
    ),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
    Text(
    'Typography',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.60,
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 0,
    top: 42,
    child: Container(
    width: 158,
    height: 29,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: ShapeDecoration(
    shape: RoundedRectangleBorder(
    side: BorderSide(width: 1, color: Color(0xFFDDDDDD)),
    borderRadius: BorderRadius.circular(20),
    ),
    ),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
    Text(
    'Visual communication',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.60,
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 106,
    top: 0,
    child: Container(
    width: 145,
    height: 29,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: ShapeDecoration(
    shape: RoundedRectangleBorder(
    side: BorderSide(width: 1, color: Color(0xFFDDDDDD)),
    borderRadius: BorderRadius.circular(20),
    ),
    ),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
    Text(
    'Layout composition',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.60,
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 261,
    top: 0,
    child: Container(
    width: 77,
    height: 29,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: ShapeDecoration(
    shape: RoundedRectangleBorder(
    side: BorderSide(width: 1, color: Color(0xFFDDDDDD)),
    borderRadius: BorderRadius.circular(20),
    ),
    ),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
    Text(
    'Branding',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.60,
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 168,
    top: 42,
    child: Container(
    width: 118,
    height: 29,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: ShapeDecoration(
    shape: RoundedRectangleBorder(
    side: BorderSide(width: 1, color: Color(0xFFDDDDDD)),
    borderRadius: BorderRadius.circular(20),
    ),
    ),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
    Text(
    'Editorial design',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.60,
    ),
    ),
    ],
    ),
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 175,
    top: 100,
    child: Container(
    width: 41,
    height: 41,
    child: Stack(
    children: [
    Positioned(
    left: 0,
    top: 0,
    child: Container(
    width: 41,
    height: 41,
    decoration: ShapeDecoration(
    color: Color(0xFFD9EFF2),
    shape: OvalBorder(),
    ),
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 23,
    top: 230,
    child: Container(
    width: 343,
    height: 67,
    child: Stack(
    children: [
    Positioned(
    left: 0,
    top: 0,
    child: SizedBox(
    width: 343,
    child: Text(
    'Typography and Layout Design             ',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 21,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 1.05,
    ),
    ),
    ),
    ),
    Positioned(
    left: 2,
    top: 31,
    child: Text(
    'Visual Communication College',
    style: TextStyle(
    color: Color(0xFF00707E),
    fontSize: 14,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.28,
    ),
    ),
    ),
    Positioned(
    left: 2,
    top: 54,
    child: Container(
    width: 129.65,
    height: 11.10,
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
    const SizedBox(width: 2.55),
    Text(
    '3.4k students already enrolled',
    style: TextStyle(
    color: Color(0xFF00707E),
    fontSize: 7.64,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.15,
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 298,
    top: 41,
    child: Text(
    '35\$',
    style: TextStyle(
    color: Color(0xFF00434C),
    fontSize: 21,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 1.05,
    ),
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 36,
    top: 705,
    child: Container(
    width: 320,
    padding: const EdgeInsets.all(15),
    decoration: ShapeDecoration(
    color: Color(0xFF00707E),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    ),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
    Text(
    'ENROLL NOW',
    style: TextStyle(
    color: Color(0xFFD9EFF2),
    fontSize: 16,
    fontFamily: 'Plus Jakarta Sans',
    height: 0,
    letterSpacing: 0.32,
    ),
    ),
    ],
    ),
    ),
    ),
    Positioned(
    left: 121,
    top: 775,
    child: Text(
    'Start your 7-day free Trial',
    style: TextStyle(
    color: Color(0xFF6C6C6C),
    fontSize: 12,
    fontFamily: 'Plus Jakarta Sans',
    decoration: TextDecoration.underline,
    height: 0,
    letterSpacing: 0.24,
    ),
    ),
    ),
    ],
    ),
    ),
    ],
    );
  }
}