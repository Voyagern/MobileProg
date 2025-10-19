import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


void main() {
  runApp(FlutterApp());
}

class FlutterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844), // dimensiunea de bază din Figma
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Center(
                child: Container(
                  width: 1.w.sw, // 1.sw = 100% din lățimea ecranului
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      HomeScreen(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}


class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 390.w,
          height: 844.h,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: Colors.white),
          child: Stack(
            children: [
              Positioned(
                left: -16,
                top: 674.h,
                child: Container(
                  width: 421.w,
                  height: 152.h,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0.w,
                        top: 0.h,
                        child: Container(
                          width: 130.w,
                          height: 152.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 130.w,
                                  height: 92.h,
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        left: 0.w,
                                        top: 0.h,
                                        child: Container(
                                          width: 130.w,
                                          height: 92.h,
                                          decoration: ShapeDecoration(
                                            color: Color(0xFFD9D9D9),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 0.w,
                                        top: -14,
                                        child: Container(
                                          width: 130.w,
                                          height: 182.h,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: NetworkImage("https://picsum.photos/130/182"),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 96.h,
                                child: SizedBox(
                                  width: 130.w,
                                  child: Text(
                                    'Animation and Motion Graphics',
                                    style: TextStyle(
                                      color: Color(0xFF00434C),
                                      fontSize: 11.sp,
                                      fontFamily: 'Plus Jakarta Sans',
                                      height: 0.h,
                                      letterSpacing: 0.22.w,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 128.h,
                                child: Text(
                                  'Animation Institute of Digital Arts',
                                  style: TextStyle(
                                    color: Color(0xFF6C6C6C),
                                    fontSize: 8.sp,
                                    fontFamily: 'Plus Jakarta Sans',
                                    height: 0.h,
                                    letterSpacing: 0.16.w,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 104.w,
                                top: 5.h,
                                child: Container(
                                  width: 20.85.w,
                                  height: 24.h,
                                  padding:  EdgeInsets.all(5.w),
                                  decoration: ShapeDecoration(
                                    color: Colors.white.withOpacity(0.6000000238418579),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 142.h,
                                child: Container(
                                  width: 22.w,
                                  height: 10.h,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        width: 10.w,
                                        height: 10.h,
                                        padding:  EdgeInsets.only(
                                          top: 0.21.w.h,
                                          left: 0.24.w.w,
                                          right: 0.24.w.w,
                                          bottom: 0.75.w.h,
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
                                       SizedBox(width: 2.w),
                                      Text(
                                        '4.7',
                                        style: TextStyle(
                                          color: Color(0xFF00434C),
                                          fontSize: 6.sp,
                                          fontFamily: 'Plus Jakarta Sans',
                                          height: 0.h,
                                          letterSpacing: 0.12.w,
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
                        left: 145.w,
                        top: 0.h,
                        child: Container(
                          width: 130.w,
                          height: 152.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 130.w,
                                  height: 92.h,
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        left: 0.w,
                                        top: 0.h,
                                        child: Container(
                                          width: 130.w,
                                          height: 92.h,
                                          decoration: ShapeDecoration(
                                            color: Color(0xFFD9D9D9),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: -6,
                                        top: 0.h,
                                        child: Container(
                                          width: 141.w,
                                          height: 94.h,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: NetworkImage("https://picsum.photos/141/94"),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 96.h,
                                child: SizedBox(
                                  width: 130.w,
                                  child: Text(
                                    'Game Design and Development',
                                    style: TextStyle(
                                      color: Color(0xFF00434C),
                                      fontSize: 11.sp,
                                      fontFamily: 'Plus Jakarta Sans',
                                      height: 0.h,
                                      letterSpacing: 0.22.w,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 128.h,
                                child: Text(
                                  'Game Development Academy',
                                  style: TextStyle(
                                    color: Color(0xFF6C6C6C),
                                    fontSize: 8.sp,
                                    fontFamily: 'Plus Jakarta Sans',
                                    height: 0.h,
                                    letterSpacing: 0.16.w,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 104.w,
                                top: 5.h,
                                child: Container(
                                  width: 20.85.w,
                                  height: 24.h,
                                  padding:  EdgeInsets.all(5.w),
                                  decoration: ShapeDecoration(
                                    color: Colors.white.withOpacity(0.6000000238418579),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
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
                                left: 0.w,
                                top: 142.h,
                                child: Container(
                                  width: 22.w,
                                  height: 10.h,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        width: 10.w,
                                        height: 10.h,
                                        padding:  EdgeInsets.only(
                                          top: 0.21.w.h,
                                          left: 0.24.w.w,
                                          right: 0.24.w.w,
                                          bottom: 0.75.w.h,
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
                                       SizedBox(width: 2.w),
                                      Text(
                                        '4.4',
                                        style: TextStyle(
                                          color: Color(0xFF00434C),
                                          fontSize: 6.sp,
                                          fontFamily: 'Plus Jakarta Sans',
                                          height: 0.h,
                                          letterSpacing: 0.12.w,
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
                        left: 291.w,
                        top: 0.h,
                        child: Container(
                          width: 130.w,
                          height: 152.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 130.w,
                                  height: 92.h,
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        left: 0.w,
                                        top: 0.h,
                                        child: Container(
                                          width: 130.w,
                                          height: 92.h,
                                          decoration: ShapeDecoration(
                                            color: Color(0xFFD9D9D9),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: -3,
                                        top: 0.h,
                                        child: Container(
                                          width: 144.w,
                                          height: 96.h,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: NetworkImage("https://picsum.photos/144/96"),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 96.h,
                                child: SizedBox(
                                  width: 130.w,
                                  child: Text(
                                    'Product Design and Innovation ',
                                    style: TextStyle(
                                      color: Color(0xFF00434C),
                                      fontSize: 11.sp,
                                      fontFamily: 'Plus Jakarta Sans',
                                      height: 0.h,
                                      letterSpacing: 0.22.w,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 128.h,
                                child: Text(
                                  'Product Design Institute',
                                  style: TextStyle(
                                    color: Color(0xFF6C6C6C),
                                    fontSize: 8.sp,
                                    fontFamily: 'Plus Jakarta Sans',
                                    height: 0.h,
                                    letterSpacing: 0.16.w,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 104.w,
                                top: 5.h,
                                child: Container(
                                  width: 20.85.w,
                                  height: 24.h,
                                  padding:  EdgeInsets.all(5.w),
                                  decoration: ShapeDecoration(
                                    color: Colors.white.withOpacity(0.6000000238418579),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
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
                                left: 0.w,
                                top: 142.h,
                                child: Container(
                                  width: 22.w,
                                  height: 10.h,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        width: 10.w,
                                        height: 10.h,
                                        padding:  EdgeInsets.only(
                                          top: 0.21.w.h,
                                          left: 0.24.w.w,
                                          right: 0.24.w.w,
                                          bottom: 0.75.w.h,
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
                                       SizedBox(width: 2.w),
                                      Text(
                                        '4.9',
                                        style: TextStyle(
                                          color: Color(0xFF00434C),
                                          fontSize: 6.sp,
                                          fontFamily: 'Plus Jakarta Sans',
                                          height: 0.h,
                                          letterSpacing: 0.12.w,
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
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 21.w,
                top: 44.h,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Welcome ',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          height: 0.h,
                          letterSpacing: 1.w,
                        ),
                      ),
                      TextSpan(
                        text: 'Sidra',
                        style: TextStyle(
                          color: Color(0xFF00434C),
                          fontSize: 20.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          height: 0.h,
                          letterSpacing: 1.w,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 21.w,
                top: 138.h,
                child: Text(
                  'Continue Watching',
                  style: TextStyle(
                    color: Color(0xFF00434C),
                    fontSize: 18.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    height: 0.h,
                    letterSpacing: 0.90.w,
                  ),
                ),
              ),
              Positioned(
                left: 21.w,
                top: 437.h,
                child: Text(
                  'Suggestions for You',
                  style: TextStyle(
                    color: Color(0xFF00434C),
                    fontSize: 18.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    height: 0.h,
                    letterSpacing: 0.90.w,
                  ),
                ),
              ),
              Positioned(
                left: 21.w,
                top: 640.h,
                child: Text(
                  'Top Courses',
                  style: TextStyle(
                    color: Color(0xFF00434C),
                    fontSize: 18.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    height: 0.h,
                    letterSpacing: 0.90.w,
                  ),
                ),
              ),
              Positioned(
                left: 21.w,
                top: 387.h,
                child: Container(
                  width: 349.w,
                  height: 33.10.h,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0.w,
                        top: 0.h,
                        child: Container(
                          width: 110.92.w,
                          height: 32.92.h,
                          padding:  EdgeInsets.all(9.46.w),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 0.95.w,
                                strokeAlign: BorderSide.strokeAlignOutside,
                                color: Color(0xFF00707E),
                              ),
                              borderRadius: BorderRadius.circular(18.92.w),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'Graphic Design',
                                style: TextStyle(
                                  color: Color(0xFF00434C),
                                  fontSize: 11.35.sp,
                                  fontFamily: 'Plus Jakarta Sans',
                                  height: 0.h,
                                  letterSpacing: 0.57.w,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 120.12.w,
                        top: 0.h,
                        child: Container(
                          width: 104.04.w,
                          height: 33.10.h,
                          padding:  EdgeInsets.all(9.46.w),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 0.95.w,
                                strokeAlign: BorderSide.strokeAlignOutside,
                                color: Color(0xFF00707E),
                              ),
                              borderRadius: BorderRadius.circular(18.92.w),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'User Interface',
                                style: TextStyle(
                                  color: Color(0xFF00434C),
                                  fontSize: 11.35.sp,
                                  fontFamily: 'Plus Jakarta Sans',
                                  height: 0.h,
                                  letterSpacing: 0.57.w,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 232.67.w,
                        top: 0.h,
                        child: Container(
                          width: 116.33.w,
                          height: 33.10.h,
                          padding:  EdgeInsets.all(9.46.w),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 0.95.w,
                                strokeAlign: BorderSide.strokeAlignOutside,
                                color: Color(0xFF00707E),
                              ),
                              borderRadius: BorderRadius.circular(18.92.w),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'User Experience',
                                style: TextStyle(
                                  color: Color(0xFF00434C),
                                  fontSize: 11.35.sp,
                                  fontFamily: 'Plus Jakarta Sans',
                                  height: 0.h,
                                  letterSpacing: 0.57.w,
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
                left: 21.w,
                top: 91.h,
                child: Container(
                  width: 349.w,
                  height: 30.h,
                  padding:  EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      side: BorderSide(width: 1.w, color: Color(0xFFD9D9D9)),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Search ',
                        style: TextStyle(
                          color: Color(0xFF898787),
                          fontSize: 12.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          height: 0.h,
                          letterSpacing: 0.24.w,
                        ),
                      ),
                      Container(
                        width: 15.w,
                        height: 15.h,
                        padding:  EdgeInsets.only(
                          top: 1.25.w.h,
                          left: 1.25.w.w,
                          right: 1.05.w.w,
                          bottom: 1.05.w.h,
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
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 346.w,
                top: 49.h,
                child: Container(
                  width: 20.w,
                  height: 20.h,
                  padding:  EdgeInsets.only(
                    top: 1.67.w.h,
                    left: 1.67.w.w,
                    right: 1.67.w.w,
                    bottom: 0.42.w.h,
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
              Positioned(
                left: 29.w,
                top: 172.h,
                child: Container(
                  width: 333.w,
                  height: 77.h,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0.w,
                        top: 0.h,
                        child: Container(
                          width: 333.w,
                          height: 77.h,
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(width: 1.w, color: Colors.white),
                              borderRadius: BorderRadius.circular(5.w),
                            ),
                            shadows: [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 1),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 9.w,
                        top: 10.h,
                        child: Container(
                          width: 87.w,
                          height: 58.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 87.w,
                                  height: 58.h,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFFD9D9D9),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 87.w,
                                  height: 58.h,
                                  decoration: ShapeDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage("https://picsum.photos/87/58"),
                                      fit: BoxFit.fill,
                                    ),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 9.w,
                        top: 10.h,
                        child: Container(
                          width: 87.w,
                          height: 58.h,
                          decoration: ShapeDecoration(
                            color: Color(0x5900707E),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 110.w,
                        top: 55.h,
                        child: Container(
                          width: 205.w,
                          height: 6.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 205.w,
                                  height: 6.h,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFFD9D9D9),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 167.31.w,
                                  height: 6.h,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFF00707E),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 110.w,
                        top: 13.h,
                        child: Text(
                          'UI/UX Design Essentials',
                          style: TextStyle(
                            color: Color(0xFF00434C),
                            fontSize: 14.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.28.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 110.w,
                        top: 31.h,
                        child: Text(
                          'Tech Innovations University',
                          style: TextStyle(
                            color: Color(0xFF00707E),
                            fontSize: 7.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.14.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 266.w,
                        top: 64.h,
                        child: Text(
                          '79% Completed',
                          style: TextStyle(
                            color: Color(0xFF6C6C6C),
                            fontSize: 6.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.12.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 110.w,
                        top: 42.h,
                        child: Container(
                          width: 21.w,
                          height: 9.h,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Opacity(
                                opacity: 0.90,
                                child: Container(
                                  width: 9.w,
                                  height: 9.h,
                                  padding:  EdgeInsets.only(
                                    top: 0.19.w.h,
                                    left: 0.22.w.w,
                                    right: 0.22.w.w,
                                    bottom: 0.67.w.h,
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
                               SizedBox(width: 2.w),
                              Text(
                                '4.9',
                                style: TextStyle(
                                  color: Color(0xFF00707E),
                                  fontSize: 6.sp,
                                  fontFamily: 'Plus Jakarta Sans',
                                  height: 0.h,
                                  letterSpacing: 0.12.w,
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
                left: 29.w,
                top: 259.h,
                child: Container(
                  width: 333.w,
                  height: 77.h,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0.w,
                        top: 0.h,
                        child: Container(
                          width: 333.w,
                          height: 77.h,
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(width: 1.w, color: Colors.white),
                              borderRadius: BorderRadius.circular(5.w),
                            ),
                            shadows: [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 1),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 9.w,
                        top: 10.h,
                        child: Container(
                          width: 87.w,
                          height: 58.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 87.w,
                                  height: 58.h,
                                  decoration: BoxDecoration(color: Color(0xFFD9D9D9)),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 87.w,
                                  height: 58.h,
                                  decoration: ShapeDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage("https://picsum.photos/87/58"),
                                      fit: BoxFit.fill,
                                    ),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 9.w,
                        top: 10.h,
                        child: Container(
                          width: 87.w,
                          height: 58.h,
                          decoration: ShapeDecoration(
                            color: Color(0x5900707E),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 110.w,
                        top: 55.h,
                        child: Container(
                          width: 205.w,
                          height: 6.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 205.w,
                                  height: 6.h,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFFD9D9D9),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 69.w,
                                  height: 6.h,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFF00707E),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 110.w,
                        top: 13.h,
                        child: Text(
                          'Graphic Design Fundamentals',
                          style: TextStyle(
                            color: Color(0xFF00434C),
                            fontSize: 14.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.28.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 110.w,
                        top: 31.h,
                        child: Text(
                          'Creative Arts Institute',
                          style: TextStyle(
                            color: Color(0xFF00707E),
                            fontSize: 7.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.14.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 266.w,
                        top: 64.h,
                        child: Text(
                          '35% Completed',
                          style: TextStyle(
                            color: Color(0xFF6C6C6C),
                            fontSize: 6.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.12.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 110.w,
                        top: 42.h,
                        child: Container(
                          width: 21.w,
                          height: 9.h,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                width: 9.w,
                                height: 9.h,
                                padding:  EdgeInsets.only(
                                  top: 0.19.w.h,
                                  left: 0.22.w.w,
                                  right: 0.22.w.w,
                                  bottom: 0.67.w.h,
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
                               SizedBox(width: 2.w),
                              Text(
                                '4.7',
                                style: TextStyle(
                                  color: Color(0xFF00707E),
                                  fontSize: 6.sp,
                                  fontFamily: 'Plus Jakarta Sans',
                                  height: 0.h,
                                  letterSpacing: 0.12.w,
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
                left: 21.w,
                top: 353.h,
                child: Text(
                  'Categories',
                  style: TextStyle(
                    color: Color(0xFF00434C),
                    fontSize: 18.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    height: 0.h,
                    letterSpacing: 0.90.w,
                  ),
                ),
              ),
              Positioned(
                left: 336.w,
                top: 363.h,
                child: Text(
                  'See All',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6C6C6C),
                    fontSize: 10.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    decoration: TextDecoration.underline,
                    height: 0.h,
                    letterSpacing: 0.20.w,
                  ),
                ),
              ),
              Positioned(
                left: 336.w,
                top: 447.h,
                child: Text(
                  'See All',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6C6C6C),
                    fontSize: 10.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    decoration: TextDecoration.underline,
                    height: 0.h,
                    letterSpacing: 0.20.w,
                  ),
                ),
              ),
              Positioned(
                left: 336.w,
                top: 649.h,
                child: Text(
                  'See All',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6C6C6C),
                    fontSize: 10.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    decoration: TextDecoration.underline,
                    height: 0.h,
                    letterSpacing: 0.20.w,
                  ),
                ),
              ),
              Positioned(
                left: 21.w,
                top: 472.h,
                child: Container(
                  width: 130.w,
                  height: 152.h,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0.w,
                        top: 0.h,
                        child: Container(
                          width: 130.w,
                          height: 92.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 130.w,
                                  height: 92.h,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFFD9D9D9),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: -67.19,
                                child: Container(
                                  width: 135.w,
                                  height: 172.19.h,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage("https://picsum.photos/135/172"),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0.w,
                        top: 96.h,
                        child: SizedBox(
                          width: 130.w,
                          child: Text(
                            'Typography and Layout Design',
                            style: TextStyle(
                              color: Color(0xFF00434C),
                              fontSize: 11.sp,
                              fontFamily: 'Plus Jakarta Sans',
                              height: 0.h,
                              letterSpacing: 0.22.w,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0.w,
                        top: 128.h,
                        child: Text(
                          'Visual Communication College',
                          style: TextStyle(
                            color: Color(0xFF6C6C6C),
                            fontSize: 8.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.16.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 104.w,
                        top: 5.h,
                        child: Container(
                          width: 20.85.w,
                          height: 24.h,
                          padding:  EdgeInsets.all(5.w),
                          decoration: ShapeDecoration(
                            color: Colors.white.withOpacity(0.6000000238418579),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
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
                        left: 0.w,
                        top: 142.h,
                        child: Container(
                          width: 22.w,
                          height: 10.h,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                width: 10.w,
                                height: 10.h,
                                padding:  EdgeInsets.only(
                                  top: 0.21.w.h,
                                  left: 0.24.w.w,
                                  right: 0.24.w.w,
                                  bottom: 0.75.w.h,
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
                               SizedBox(width: 2.w),
                              Text(
                                '4.7',
                                style: TextStyle(
                                  color: Color(0xFF00434C),
                                  fontSize: 6.sp,
                                  fontFamily: 'Plus Jakarta Sans',
                                  height: 0.h,
                                  letterSpacing: 0.12.w,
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
                left: 166.w,
                top: 472.h,
                child: Container(
                  width: 130.w,
                  height: 152.h,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0.w,
                        top: 0.h,
                        child: Container(
                          width: 130.w,
                          height: 92.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 130.w,
                                  height: 92.h,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFFD9D9D9),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0.w,
                                top: -47,
                                child: Container(
                                  width: 130.w,
                                  height: 162.50.h,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage("https://picsum.photos/130/162"),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0.w,
                        top: 96.h,
                        child: SizedBox(
                          width: 130.w,
                          child: Text(
                            'Branding and Identity Design',
                            style: TextStyle(
                              color: Color(0xFF00434C),
                              fontSize: 11.sp,
                              fontFamily: 'Plus Jakarta Sans',
                              height: 0.h,
                              letterSpacing: 0.22.w,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0.w,
                        top: 128.h,
                        child: Text(
                          'Innovation and Design School',
                          style: TextStyle(
                            color: Color(0xFF6C6C6C),
                            fontSize: 8.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.16.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 104.w,
                        top: 5.h,
                        child: Container(
                          width: 20.85.w,
                          height: 24.h,
                          padding:  EdgeInsets.all(5.w),
                          decoration: ShapeDecoration(
                            color: Colors.white.withOpacity(0.6000000238418579),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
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
                        left: 0.w,
                        top: 142.h,
                        child: Container(
                          width: 22.w,
                          height: 10.h,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                width: 10.w,
                                height: 10.h,
                                padding:  EdgeInsets.only(
                                  top: 0.21.w.h,
                                  left: 0.24.w.w,
                                  right: 0.24.w.w,
                                  bottom: 0.75.w.h,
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
                               SizedBox(width: 2.w),
                              Text(
                                '4.4',
                                style: TextStyle(
                                  color: Color(0xFF00434C),
                                  fontSize: 6.sp,
                                  fontFamily: 'Plus Jakarta Sans',
                                  height: 0.h,
                                  letterSpacing: 0.12.w,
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
                left: 311.w,
                top: 472.h,
                child: Container(
                  width: 130.w,
                  height: 152.h,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0.w,
                        top: 0.h,
                        child: Container(
                          width: 130.w,
                          height: 92.h,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0.w,
                                top: 0.h,
                                child: Container(
                                  width: 130.w,
                                  height: 92.h,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFFD9D9D9),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: -3,
                                top: -0.59,
                                child: Container(
                                  width: 117.w,
                                  height: 92.28.h,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage("https://picsum.photos/117/92"),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0.w,
                        top: 96.h,
                        child: SizedBox(
                          width: 130.w,
                          child: Text(
                            'Web Design Fundamentals',
                            style: TextStyle(
                              color: Color(0xFF00434C),
                              fontSize: 11.sp,
                              fontFamily: 'Plus Jakarta Sans',
                              height: 0.h,
                              letterSpacing: 0.22.w,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0.w,
                        top: 128.h,
                        child: Text(
                          'Web Development University',
                          style: TextStyle(
                            color: Color(0xFF6C6C6C),
                            fontSize: 8.sp,
                            fontFamily: 'Plus Jakarta Sans',
                            height: 0.h,
                            letterSpacing: 0.16.w,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 104.w,
                        top: 5.h,
                        child: Container(
                          width: 20.85.w,
                          height: 24.h,
                          padding:  EdgeInsets.all(5.w),
                          decoration: ShapeDecoration(
                            color: Colors.white.withOpacity(0.6000000238418579),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.w)),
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
                        left: 0.w,
                        top: 142.h,
                        child: Container(
                          width: 22.w,
                          height: 10.h,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                width: 10.w,
                                height: 10.h,
                                padding:  EdgeInsets.only(
                                  top: 0.21.w.h,
                                  left: 0.24.w.w,
                                  right: 0.24.w.w,
                                  bottom: 0.75.w.h,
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
                               SizedBox(width: 2.w),
                              Text(
                                '4.9',
                                style: TextStyle(
                                  color: Color(0xFF00434C),
                                  fontSize: 6.sp,
                                  fontFamily: 'Plus Jakarta Sans',
                                  height: 0.h,
                                  letterSpacing: 0.12.w,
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
                left: 0.w,
                top: 5.h,
                child: Container(
                  width: 390.w,
                  height: 35.h,
                  padding:  EdgeInsets.only(top: 1.w.h, left: 24.w.w, right: 24.w.w, bottom: 9.w.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                       SizedBox(width: 286.w),
                      Container(
                        width: 46.w,
                        height: 17.h,
                        child: Stack(
                          children: [
                            Positioned(
                              left: 0.w,
                              top: 0.h,
                              child: Container(
                                width: 17.w,
                                height: 17.h,
                                child: Stack(
                                  children: [
                                    Positioned(
                                      left: 0.w,
                                      top: 0.h,
                                      child: Container(width: 17.w, height: 17.h),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 16.w,
                              top: 0.h,
                              child: Container(
                                width: 17.w,
                                height: 17.h,
                                child: Stack(children: []),
                              ),
                            ),
                            Positioned(
                              left: 38.w,
                              top: 1.h,
                              child: Container(
                                width: 8.w,
                                height: 15.h,
                                child: Stack(children: []),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
