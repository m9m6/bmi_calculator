import 'package:bmi_calculator/utils/app_colors.dart';
import 'package:bmi_calculator/utils/app_routes.dart';
import 'package:bmi_calculator/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
import 'package:syncfusion_flutter_core/theme.dart';

import '../custom_wedgits/botton_icon_reused.dart';
import '../custom_wedgits/gender_button.dart';
import '../custom_wedgits/value_adjust_card.dart';
import '../utils/app_assets.dart';

class CalculatorScreen extends StatefulWidget {
  static const routeName = '/calculator';

  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  double height = 170;
  double weight = 60;
  double age = 0;
  double bmi = 0;

  String calculateBmiCategory(double bmi) {
    if (bmi < 18.5) {
      return 'UNDERWEIGHT';
    } else if (bmi >= 18.5 && bmi < 25) {
      return 'NORMAL';
    } else {
      return 'OVERWEIGHT';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppBar(
        backgroundColor: AppColors.lightNavy,
        toolbarHeight: 85,
        title: Center(
          child: Text('BMI calculator', style: AppStyles.white35W700),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 41, vertical: 31),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// GENDER BUTTONS
            Row(
              children: [
                GenderButton(text: 'FEMALE', icon: AppAssets.womenIcon),
                const Spacer(),
                GenderButton(text: 'MALE', icon: AppAssets.manIcon),
              ],
            ),

            /// HEIGHT SLIDER
            Container(
              width: double.infinity,
              height: 190,
              decoration: BoxDecoration(
                color: AppColors.lightNavy,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('HEIGHT', style: AppStyles.white20W500),
                      Text(
                        'cm',
                        style: AppStyles.white20W400.copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 70),
                  SfSliderTheme(
                    data: SfSliderThemeData(
                      tooltipBackgroundColor: AppColors.red,
                      tooltipTextStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                    child: SfSlider(
                      min: 0,
                      max: 250,
                      value: height,
                      activeColor: AppColors.purple,
                      inactiveColor: AppColors.purpleTransparent,
                      enableTooltip: true,
                      shouldAlwaysShowTooltip: true,
                      tooltipShape: const SfPaddleTooltipShape(),
                      tooltipTextFormatterCallback:
                          (dynamic actualValue, String formattedText) {
                            return '${actualValue.round()}';
                          },
                      onChanged: (dynamic newValue) {
                        setState(() {
                          height = newValue;
                          print('height is -> $height');
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),

            /// WEIGHT & AGE CARDS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ValueAdjustCard(
                  title: 'Weight',
                  value: weight,
                  onIncrement: () {
                    setState(() {
                      weight++;
                      print('weight is -> $weight');
                    });
                  },
                  onDecrement: () {
                    setState(() {
                      if (weight > 0) {
                        weight--;
                        print('weight is -> $weight');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Error .. the input is less than zero",
                            ),
                            duration: Duration(seconds: 3),
                          ),
                        );
                      }
                    });
                  },
                ),
                const Spacer(),
                ValueAdjustCard(
                  title: 'Age',
                  value: age,
                  onIncrement: () {
                    setState(() {
                      age++;
                      print('age is -> $age');

                    });
                  },
                  onDecrement: () {
                    setState(() {
                      if (age > 0) {
                        age--;
                        print('age is -> $age');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Error .. the input is less than zero",
                            ),
                            duration: Duration(seconds: 3),
                          ),
                        );
                      }
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),

      /// BOTTOM SHEET BUTTON
      bottomSheet: GestureDetector(
        onTap: () {
          if (height > 0 && weight > 0) {
            bmi = weight / ((height / 100) * (height / 100));
            final category = calculateBmiCategory(bmi);
            Navigator.pushNamed(
              context,
              AppRoutes.result,
              arguments: {'bmi': bmi, 'category': category},
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Please enter valid height and weight"),
                duration: Duration(seconds: 2),
              ),
            );
          }
        },
        child: BottomAppBar(
          height: 84,
          color: AppColors.red,
          child: Center(
            child: Text(
              'CALCULATE',
              style: AppStyles.white35W700.copyWith(fontSize: 24),
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:bmi_calculator/utils/app_colors.dart';
// import 'package:bmi_calculator/utils/app_routes.dart';
// import 'package:bmi_calculator/utils/app_styles.dart';
// import 'package:flutter/material.dart';
// import 'package:syncfusion_flutter_sliders/sliders.dart';
// import 'package:syncfusion_flutter_core/theme.dart';
//
// import '../custom_wedgits/botton_icon_reused.dart';
// import '../custom_wedgits/gender_button.dart';
// import '../custom_wedgits/value_adjust_card.dart';
// import '../utils/app_assets.dart';
//
// class CalculatorScreen extends StatefulWidget {
//   static const routeName = '/calculator';
//
//   const CalculatorScreen({super.key});
//
//   @override
//   State<CalculatorScreen> createState() => _CalculatorScreenState();
// }
//
// class _CalculatorScreenState extends State<CalculatorScreen> {
//   double height = 0;
//   double weight = 0;
//   double age = 0;
//   double bmi = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.darkNavy,
//       appBar: AppBar(
//         backgroundColor: AppColors.lightNavy,
//         toolbarHeight: 85,
//         title: Center(
//           child: Text('BMI calculator', style: AppStyles.white35W700),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 41, vertical: 31),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             /// GENDER BUTTONS
//             Row(
//               children: [
//                 GenderButton(text: 'FEMALE', icon: AppAssets.womenIcon),
//                 const Spacer(),
//                 GenderButton(text: 'MALE', icon: AppAssets.manIcon),
//               ],
//             ),
//
//             /// HEIGHT SLIDER
//             Container(
//               width: double.infinity,
//               height: 190,
//               decoration: BoxDecoration(
//                 color: AppColors.lightNavy,
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Text('HEIGHT', style: AppStyles.white20W500),
//                       Text(
//                         'cm',
//                         style: AppStyles.white20W400.copyWith(fontSize: 14),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 70),
//                   SfSliderTheme(
//                     data: SfSliderThemeData(
//                       tooltipBackgroundColor: AppColors.red,
//                       tooltipTextStyle: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.w500,
//                         fontSize: 16,
//                       ),
//                     ),
//                     child: SfSlider(
//                       min: 0,
//                       max: 100,
//                       value: height,
//                       activeColor: AppColors.purple,
//                       inactiveColor: AppColors.purpleTransparent,
//                       enableTooltip: true,
//                       shouldAlwaysShowTooltip: true,
//                       tooltipShape: const SfPaddleTooltipShape(),
//                       tooltipTextFormatterCallback:
//                           (dynamic actualValue, String formattedText) {
//                             return '${actualValue.round()}';
//                           },
//                       onChanged: (dynamic newValue) {
//                         setState(() {
//                           height = newValue;
//                           print('height is -> $height');
//                         });
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             /// WEIGHT & AGE CARDS
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ValueAdjustCard(
//                   title: 'Weight',
//                   value: weight,
//                   onIncrement: () {
//                     setState(() {
//                       weight++;
//                       print('weight is -> $weight');
//                     });
//                   },
//                   onDecrement: () {
//                     setState(() {
//                       if (weight > 0) {
//                         weight--;
//                         print('weight is -> $weight');
//                       } else {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text(
//                               "Error .. the input is less than zero",
//                             ),
//                             duration: Duration(seconds: 3),
//                           ),
//                         );
//                       }
//                     });
//                   },
//                 ),
//                 Spacer(),
//                 ValueAdjustCard(
//                   title: 'Age',
//                   value: age,
//                   onIncrement: () {
//                     setState(() {
//                       age++;
//                       print('age is -> $age');
//                     });
//                   },
//                   onDecrement: () {
//                     setState(() {
//                       if (age > 0) {
//                         age--;
//                         print('age is -> $age');
//                       } else {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text(
//                               "Error .. the input is less than zero",
//                             ),
//                             duration: Duration(seconds: 3),
//                           ),
//                         );
//                       }
//                     });
//                   },
//                 ),
//               ],
//             ),
//
//             SizedBox(height: 10),
//           ],
//         ),
//       ),
//
//       /// BOTTOM SHEET BUTTON
//       bottomSheet: GestureDetector(
//         onTap: () {
//           bmi = weight / ((height / 100) * (height / 100));
//           print(bmi);
//           // Navigator.pushNamed(context, AppRoutes.result);
//         },
//         child: BottomAppBar(
//           height: 84,
//           color: AppColors.red,
//           child: Center(
//             child: Text(
//               'CALCULATE',
//               style: AppStyles.white35W700.copyWith(fontSize: 24),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // import 'package:bmi_calculator/utils/app_colors.dart';
// // import 'package:bmi_calculator/utils/app_styles.dart';
// // import 'package:flutter/material.dart';
// //
// // import '../custom_wedgits/gender_button.dart';
// // import '../utils/app_assets.dart';
// //
// // class CalculatorScreen extends StatelessWidget {
// //   static const routeName = '/calculator';
// //
// //   const CalculatorScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: AppColors.darkNavy,
// //       //الاب بار بتاعي
// //       appBar: AppBar(
// //         backgroundColor: AppColors.lightNavy,
// //         toolbarHeight: 85,
// //         title: Center(
// //           child: Text('BMI calculator', style: AppStyles.white35W700),
// //         ),
// //       ),
// //
// //       //Body السكرينه
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 41, vertical: 31),
// //         child: Column(
// //           children: [
// //             Row(
// //               children: [
// //                 GenderButton(text: 'FEMALE', icon: AppAssets.womenIcon),
// //                 Spacer(),
// //                 GenderButton(text: 'MALE', icon: AppAssets.manIcon),
// //               ],
// //             ),
// //
// //             SizedBox(height: 57),
// //
// //             Container(
// //               width: double.infinity,
// //               height: 190,
// //               decoration: BoxDecoration(
// //                 color: AppColors.lightNavy,
// //                 borderRadius: BorderRadius.circular(15),
// //               ),
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 crossAxisAlignment: CrossAxisAlignment.center,
// //                 children: [
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     crossAxisAlignment: CrossAxisAlignment.center,
// //                     children: [
// //                       Text('HIEGHT', style: AppStyles.white20W500),
// //                       Text(
// //                         'cm',
// //                         style: AppStyles.white20W400.copyWith(fontSize: 10),
// //                       ),
// //                     ],
// //                   ),
// //
// //                   Center(
// //                     child:,
// //                   )
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //
// //       //الجزء اللي تحت بالاحمر
// //       bottomSheet: GestureDetector(
// //         onTap: () {
// //           //TODO: NAVIGATION TO Calculate Screen
// //         },
// //         child: BottomAppBar(
// //           height: 84,
// //           color: AppColors.red,
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             crossAxisAlignment: CrossAxisAlignment.stretch,
// //             children: [
// //               Center(
// //                 child: Text(
// //                   'CALCULATE',
// //                   style: AppStyles.white35W700.copyWith(fontSize: 24),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
