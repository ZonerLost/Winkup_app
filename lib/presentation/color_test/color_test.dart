import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/global_components/primary_button.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../core/configs/colors/app_colors.dart';
import '../human_test/human_test.dart';

class ColorTestScreen extends StatelessWidget {
  const ColorTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorTestController controller = Get.put(ColorTestController());

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Obx(() {
            final currentQ = controller.currentQuestion;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProgressBar(controller),
                38.h.heightSpace,
                Text(
                  currentQ.category,
                  style: FontHelper.f24w500MediumStyle.copyWith(fontSize: 20),
                ),
                20.heightSpace,
                Expanded(
                  child: ListView.builder(
                    itemCount: currentQ.options.length,
                    itemBuilder: (context, index) {
                      final option = currentQ.options[index];
                      return QuestionOption(
                        optionText: option,
                        isSelected: option == currentQ.selectedOption,
                        onTap: () => controller.selectOption(option),
                      );
                    },
                  ),
                ),
                PrimaryButton(
                  width: double.infinity,
                  onTap: () {
                    controller.nextQuestion();
                  },
                  childWidget: Text(
                    "Next",
                    style: FontHelper.f16w500MediumStyle.copyWith(
                      color: AppColor.black,
                    ),
                  ),
                  bgColor: AppColor.white,
                  borderRadius: 100.r,
                ),

                // ElevatedButton(
                //   onPressed: controller.isOptionSelected
                //       ? controller.nextQuestion
                //       : null,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: Colors.white, // White button background
                //     foregroundColor: Colors.black, // Black text
                //     padding: const EdgeInsets.symmetric(vertical: 16),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //   ),
                //   child: Text(
                //     controller.isLastQuestion ? 'FINISH' : 'Next',
                //     style: const TextStyle(
                //       fontSize: 18,
                //       fontWeight: FontWeight.bold,
                //     ),
                //   ),
                // ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildProgressBar(ColorTestController controller) {
    return Column(
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.borderColors, width: 1),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_back,
                      color: AppColor.white,
                      size: 15.w,
                    ),
                  ),
                ),
              ),
            ),

            /// ✔ Set width manually using SizedBox
            SizedBox(
              width: 200.w, // <-- adjust width here
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100.r),
                child: LinearProgressIndicator(
                  value: controller.progress,
                  minHeight: 8.h,
                  backgroundColor: AppColor.blackText,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColor.white),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class ColorTestController extends GetxController {
  final RxInt _currentQuestionIndex = 0.obs;
  int get currentQuestionIndex => _currentQuestionIndex.value;

  final RxList<Question> _questions = <Question>[
    Question(
      category: "Weekend Preference",
      options: [
        'I prefer to do sports or something active. [Red]',
        'I enjoy going to parties or social events. [Yellow]',
        'I enjoy relaxing, spending time with family or friends. [Green]',
        'I stay home to read, plan, or work on projects. [Blue]',
      ],
    ),
    Question(
      category: "Vacation Style",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
      ],
    ),
    Question(
      category: "Food / Drink",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
      ],
    ),
    Question(
      category: "Free Time",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
      ],
    ),
    Question(
      category: "Home Style",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
      ],
    ),
    Question(
      category: "Daily Energy",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
      ],
    ),
    Question(
      category: "Hobbies / Passions",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
      ],
    ),
    Question(
      category: "Circle of Friends",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
      ],
    ),
    Question(
      category: "Conflict Approach",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]',
      ],
    ),
    Question(
      category: "Life Priorities",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
      ],
    ),
  ].obs;

  int get totalQuestions => _questions.length;

  Question get currentQuestion => _questions[currentQuestionIndex];

  double get progress => (currentQuestionIndex + 1) / totalQuestions;

  bool get isLastQuestion => currentQuestionIndex == totalQuestions - 1;

  bool get isOptionSelected => currentQuestion.selectedOption != null;

  void selectOption(String option) {
    if (currentQuestion.selectedOption == option) {
      _questions[currentQuestionIndex] = currentQuestion.copyWith(
        selectedOption: null,
      );
    } else {
      _questions[currentQuestionIndex] = currentQuestion.copyWith(
        selectedOption: option,
      );
    }
    _questions.refresh();
  }

  void nextQuestion() {
    if (isLastQuestion) {
    } else if (isOptionSelected) {
      _currentQuestionIndex.value++;
    } else {}
  }

  void previousQuestion() {
    if (currentQuestionIndex > 0) {
      _currentQuestionIndex.value--;
    } else {
      Get.back();
    }
  }
}
