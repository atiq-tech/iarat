import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iarat/auth/registration_screen.dart';
import 'package:iarat/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  SharedPreferences? sharedPreferences;

  bool _isObscure = true;
  bool isLogInBtnClk = false;
  bool isError = false;
  final _formkey = GlobalKey<FormState>();

  // fetchLogin() async {
  //   try {
  //     final formData = FormData.fromMap({
  //       "username": _usernameController.text,
  //       "password": _passwordController.text
  //     });
  //     final response = await Dio().post(login, data: formData);
  //     var item = response.data;
  //     print('Log In Response Data=== $item');
  //     print("Message Response=== ${item["message"]}");

  //     if (item["status"] == true) {
  //       sharedPreferences = await SharedPreferences.getInstance();
  //       sharedPreferences?.setString('token', "${item["token"]}");
  //       sharedPreferences?.setString('sessionId', "${item["session_id"]}");
  //       sharedPreferences?.setString("userName", "${item["data"]["name"]}");
  //       sharedPreferences?.setString("userId", "${item["data"]["id"]}");
  //       sharedPreferences?.setString("userType", "${item["data"]["usertype"]}");
  //       sharedPreferences?.setString('employeeId', "${item["data"]["employeeId"]}");
  //       sharedPreferences?.setString("employeeName", "${item["data"]["employee_name"]}");
  //       sharedPreferences?.setString('employeePhone', "${item["data"]["employee_phone"]}");
  //       sharedPreferences?.setString('customerId', "${item["data"]["customerId"]}");
  //       sharedPreferences?.setString("branch", "${item["data"]["branch"]}");
  //       sharedPreferences?.setString("branchName", "${item["data"]["branch_name"]}");

  //       var box = Hive.box('profile');
  //       box.put('name', "${item["data"]["name"]}");
  //       box.put('token', "${item["token"]}");

  //       GetStorage().write("token", "${item["token"]}");
  //       GetStorage().write("id", "${item["data"]["id"]}");
  //       GetStorage().write("name", "${item["data"]["name"]}");
  //       GetStorage().write("usertype", "${item["data"]["usertype"]}");
  //       GetStorage().write("customerId", "${item["data"]["customerId"]}");
  //       GetStorage().write("image_name", "${item["data"]["image_name"]}");
  //       GetStorage().write("branch", "${item["data"]["branch"]}");
  //       GetStorage().write("branch_name", "${item["data"]["branch_name"]}");

  //       // access for sales module
  //       if (item["access"] == "null" || item["access"] == null) {
  //         item["access"] = [];
  //       } else {
  //         sharedPreferences?.setString("sales", "${item["access"].contains("sales")}");
  //         sharedPreferences?.setString("salesinvoice", "${item["access"].contains("salesinvoice")}");
  //         sharedPreferences?.setString("salesrecord", "${item["access"].contains("salesrecord")}");
  //         sharedPreferences?.setString("customerlist", "${item["access"].contains("customerlist")}");
  //         sharedPreferences?.setString("order_entry", "${item["access"].contains("order_entry")}");
  //         sharedPreferences?.setString("orderRecord", "${item["access"].contains("orderRecord")}");
  //         sharedPreferences?.setString("orderinvoice", "${item["access"].contains("orderinvoice")}");
  //         sharedPreferences?.setString("customer", "${item["access"].contains("customer")}");
  //         sharedPreferences?.setString("productlist", "${item["access"].contains("productlist")}");
  //         sharedPreferences?.setString("category", "${item["access"].contains("category")}");
  //         sharedPreferences?.setString("currentStock", "${item["access"].contains("currentStock")}");
  //         sharedPreferences?.setString("attendanceEntry", "${item["access"].contains("attendance_report")}");
  //         sharedPreferences?.setString("visitEntry", "${item["access"].contains("visit_entry")}");
  //         sharedPreferences?.setString("visitEntryRecord", "${item["access"].contains("visit_entry_record")}");
  //         sharedPreferences?.setString("areaEntry", "${item["access"].contains("area")}");
  //       }

  //       setState(() {
  //         isLogInBtnClk = false;
  //       });
  //       _usernameController.clear();
  //       _passwordController.clear();
        
  //       Utils.showMotionToast(context,
  //       title: "${item["message"]}!",
  //       description: "Welcome to Alphabet Trade Sales Management App",
  //       icon: Icons.check_circle,
  //       duration: const Duration(seconds: 3),
  //     );
  //       Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => const HomePage()));
  //     } else {
  //       setState(() {
  //         isLogInBtnClk = false;
  //         isError = true;
  //       });
  //     }
  //   } catch (e) {
  //     setState(() {
  //       isLogInBtnClk = false;
  //       isError = true;
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/bg.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Dark overlay
          Container(
            height: double.infinity,
            width: double.infinity,
            color: Colors.black.withOpacity(0.55),
          ),

          // Content
          SafeArea(
            child: Column(
              children: [
                // Top App Bar
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade900.withOpacity(0.9),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "Sales Management Apps",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                        color: Colors.white,
                        letterSpacing: 0.5.w,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
                    child: Form(
                      key: _formkey,
                      child: Column(
                        children: [
                          SizedBox(height: 20.h),
                          Container(
                            height: 110.h,
                            width: 260.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(color: Colors.cyan.shade200, width: 2.w),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.4),
                                  blurRadius: 12.r,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                              image: const DecorationImage(
                                image: AssetImage("images/iaratbn.png"),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          SizedBox(height: 15.h),
                          // Center(
                          //   child: SizedBox(
                          //     height: 30.0.h,
                          //     width: 300.0.w,
                          //     child: Marquee(
                          //       text: 'Welcome to Alphabet Trade Sales Management App',
                          //       style: TextStyle(fontSize: 20.0.sp, fontWeight: FontWeight.w600, color: Colors.cyan.shade200),
                          //       scrollAxis: Axis.horizontal,
                          //       crossAxisAlignment: CrossAxisAlignment.center,
                          //       blankSpace: 50.0,
                          //       velocity: 50.0,
                          //       pauseAfterRound: Duration(seconds: 1),
                          //       startPadding: 10.0,
                          //       accelerationDuration: Duration(seconds: 1),
                          //       accelerationCurve: Curves.linear,
                          //       decelerationDuration: Duration(milliseconds: 500),
                          //       decelerationCurve: Curves.easeOut,
                          //     ),
                          //   ),
                          // ),
                          // // Title
                          // SizedBox(height: 15.h),
                          // Login Card
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.fromLTRB(22, 8, 22, 24),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(color: Colors.cyan.shade100, width: 1.5.w),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.25),
                                  blurRadius: 20.r,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 Center(
                                   child: Text(
                                    "Sign In Form",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 18.sp,
                                      color: Colors.white,
                                      letterSpacing: 0.8.w,
                                    ),
                                   ),
                                 ),
                                 SizedBox(height: 10.h),
                                // Username
                                TextFormField(
                                  controller: _usernameController,
                                  style: TextStyle(fontSize: 15.sp),
                                  decoration: InputDecoration(
                                    labelText: "Username",
                                    labelStyle: TextStyle(color: Colors.grey.shade700),
                                    hintText: "Enter your username",
                                    hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
                                    prefixIcon: Icon(Icons.person_outline_rounded, color: Colors.teal.shade700),
                                    filled: true,
                                    fillColor: Colors.grey.shade50,
                                    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                      borderSide: BorderSide(color: Colors.teal.shade600, width: 1.8.w),
                                    ),
                                    errorStyle: TextStyle(height: 0.h),
                                  ),
                                ),
                                SizedBox(height: 18.h),
                                // Password
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _isObscure,
                                  style: TextStyle(fontSize: 15.sp),
                                  decoration: InputDecoration(
                                    labelText: "Password",
                                    labelStyle: TextStyle(color: Colors.grey.shade700),
                                    hintText: "Enter your password",
                                    hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
                                    prefixIcon: Icon(Icons.lock_outline_rounded, color: Colors.teal.shade700),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                        color: Colors.grey.shade600,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _isObscure = !_isObscure;
                                        });
                                      },
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey.shade50,
                                    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                      borderSide: BorderSide(color: Colors.teal.shade600, width: 1.8.w),
                                    ),
                                    errorStyle: TextStyle(height: 0.h),
                                  ),
                                ),

                                // Error Message
                                if (isError) ...[
                                  SizedBox(height: 14.h),
                                  Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                                    decoration: BoxDecoration(
                                      color: Colors.red.shade50,
                                      borderRadius: BorderRadius.circular(10.r),
                                      border: Border.all(color: Colors.red.shade200),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.error_outline_rounded, color: Colors.red.shade700, size: 20.r),
                                        SizedBox(width: 8.w),
                                        Expanded(
                                          child: Text(
                                            "Invalid Username or Password",
                                            style: TextStyle(
                                              color: Colors.red,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                SizedBox(height: 26.h),
                                // Login Button
                                SizedBox(
                                  width: double.infinity,
                                  height: 40.h,
                                  child: ElevatedButton(
                                    onPressed: (){
                                      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => const HomeScreen()));
                                    },
                                    // onPressed: isLogInBtnClk
                                    //     ? null
                                    //     : () {
                                    //         FocusScope.of(context).unfocus();
                                    //         setState(() {
                                    //           isLogInBtnClk = true;
                                    //           isError = false;
                                    //         });
                                    //         if (_formkey.currentState!.validate()) {
                                    //           //fetchLogin();
                                    //         } else {
                                    //           setState(() {
                                    //             isLogInBtnClk = false;
                                    //           });
                                    //         }
                                    //       },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.teal.shade800,
                                      foregroundColor: Colors.white,
                                      disabledBackgroundColor: Colors.teal.shade600,
                                      elevation: 4,
                                      shadowColor: Colors.teal.withOpacity(0.4),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10.r),
                                      ),
                                    ),
                                    child: isLogInBtnClk
                                        ? SizedBox(
                                            height: 22.h,
                                            width: 22.w,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                              color: Colors.white,
                                            ),
                                          )
                                        : Text(
                                            "LOG IN",
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 1.1.w,
                                            ),
                                          ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Container(
                                  width: double.infinity,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                  child: OutlinedButton(
                                    onPressed: () => Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => const RegistrationScreen(),
                                      ),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.green.shade900,
                                      side: BorderSide(color: Colors.teal.shade900),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(13),
                                      ),
                                    ),
                                    child: const Text(
                                      'Create account',
                                      style: TextStyle(fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 40.h),
                        ],
                      ),
                    ),
                  ),
                ),

                // Bottom Bar
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 3.h),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade900,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8.r,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(color: Colors.white, fontSize: 11.sp),
                        children: [
                          const TextSpan(text: "Developed by  "),
                          TextSpan(
                            text: "Link-Up Technology Ltd.",
                            style: const TextStyle(
                              color: Colors.cyanAccent,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                launchUrl(Uri.parse("https://linktechbd.com/#"));
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}