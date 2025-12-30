import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Core/Constansts/app_images.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //=================== subject ============
  List<String> subject = ['Physics', 'Biology', 'Chemistry', 'Math'];
  List<String> title = [
    'Practice tests for Physics',
    'Practice tests for Biology',
    'Practice tests for Chemistry',
    'Practice tests for Math',
  ];
  List<String> paper = [
    'UPSC Previous Paper',
    'NEET Previous Paper',
    'JEE Previous Paper',
  ];
  List<String> subtitle = [
    'Practice with past questions.',
    'Practice with past questions.',
    'Practice with past questions.',
  ];
  //====================selected button ================
  int selectedButton = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Daily Mini Tests",
                style: TextStyle(
                  fontSize: 20.h,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff2F3131),
                ),
              ),
              SizedBox(height: 20.h),
              // ========================= 1st Container ==================
              Container(
                height: 137.h,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: Color(0xffFCD088),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.w,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            AppImages.image1,
                            height: 24.h,
                            width: 24.w,
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            "Practice Exams",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff2F3131),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Container(
                        height: 65.h,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 12.w,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "All Subjects Exam",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff2F3131),
                                ),
                              ),
                              Text(
                                "Test your knowledge on all subjects at once.",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff2F3131),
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
              SizedBox(height: 24.h),
              // ========================= 2nd Container ==================
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                height: 368.h,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Color(0xffA1DDAE),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          AppImages.image2,
                          height: 24.h,
                          width: 24.w,
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          "By Subject",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff2F3131),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 7.h),
                    ListView.builder(
                      itemCount: subject.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final bool isSelected = selectedButton == index;
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 5.5.w),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedButton = index;
                              });
                            },
                            child: Container(
                              height: 64.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Color(0xff12A372)
                                    : Color(0xffFFFFFF),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  width: 1,
                                  color: Color(0xffFFFFFF),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.w,
                                  vertical: 12.w,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      subject[index],
                                      style: TextStyle(
                                        color: isSelected
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff2F3131),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      title[index],
                                      style: TextStyle(
                                        color: isSelected
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff2F3131),
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // ========================= 3d Container ==================
              Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    //vertical: 16.w,
                  ),
                  height: 291.h,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Color(0xff1570EF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 12.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            AppImages.image3,
                            height: 24.h,
                            width: 24.w,
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            "Previous Exam Papers",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff2F3131),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      ListView.builder(
                        itemCount: paper.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 5.5.w),
                            child: Container(
                              height: 65.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: Color(0xffFFFFFF),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  width: 1,
                                  color: Color(0xffFFFFFF),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.w,
                                  vertical: 12.w,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      paper[index],
                                      style: TextStyle(
                                        color: Color(0xff2F3131),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      subtitle[index],
                                      style: TextStyle(
                                        color: Color(0xff2F3131),
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
