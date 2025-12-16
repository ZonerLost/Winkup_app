import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/global_components/primary_button.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../core/configs/colors/app_colors.dart';

class HumanTestScreen extends StatelessWidget {
  const HumanTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HumanTestController controller = Get.put(HumanTestController());

    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(20.r),
          child: Obx(() {
            final currentQ = controller.currentQuestion;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProgressBar(controller),
38.h.heightSpace,
                Text(
                  currentQ.category,
                  style: FontHelper.f24w500MediumStyle.copyWith(
                    fontSize: 20
                  )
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
                  onTap: (){
                  controller.nextQuestion();
                }, childWidget: Text("Next"
                ,style: FontHelper.f16w500MediumStyle.copyWith(
                    color: AppColor.black
                  ),
                ), bgColor: AppColor.white,
                borderRadius: 100.r,
                ),

              ],
            );
          }),
        ),
      ),
    );
  }


  Widget _buildProgressBar(HumanTestController controller) {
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




class QuestionOption extends StatelessWidget {
  final String optionText;
  final bool isSelected;
  final VoidCallback onTap;

  const QuestionOption({
    super.key,
    required this.optionText,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 6.h),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 14.h),
          decoration: BoxDecoration(
            color:isSelected? AppColor.blackText:AppColor.black, // Dark background
            border: Border.all(
              color: isSelected ? AppColor.white : AppColor.borderColors,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 280.w,
                child: Text(
                  optionText,
                style: FontHelper.f16w500MediumStyle,
                ),

              ),
              // The white dot/radio button visual
              if (isSelected)
            Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
               color: AppColor.white,
               border: Border.all(color: AppColor.white.withOpacity(0.08)
               ,width: 3.w
               )
              ),
            )
              else
                Icon(
                  Icons.radio_button_unchecked,
                  color: Colors.grey.shade600,
                  size: 16,
                ),
            ],
          ),
        ),
      ),
    );
  }
}




class Question {
  final String category;
  final List<String> options;
  final String? selectedOption;

  Question({
    required this.category,
    required this.options,
    this.selectedOption,
  });

  Question copyWith({
    String? selectedOption,
  }) {
    return Question(
      category: category,
      options: options,
      selectedOption: selectedOption ?? this.selectedOption,
    );
  }
}

class HumanTestController extends GetxController {
  // Use RxInt for reactive state of the current question index
  final RxInt _currentQuestionIndex = 0.obs;
  int get currentQuestionIndex => _currentQuestionIndex.value;

  // List of all 10 questions
  final RxList<Question> _questions = <Question>[
    Question(
      category: "Decision Making / Leadership",
      options: [
        'I like to take the lead and guide a group. [Monarch]',
        'I help others collaborate and form a team. [Ally]',
        'I focus on strategy and planning to achieve a goal. [Falconer]',
        'I enforce rules and systems to ensure everything runs safely. [Sentinel]',
        'I rely on my intuition and observe before taking action. [Mystic]',
      ],
    ),
    Question(
      category: "Teamwork & Collaboration",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Vision & Future",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Problem Solving",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Networking & Connections",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Taking Initiative",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Focus & Discipline",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Creativity & Innovation",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Systems & Organizations",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Perfectionism & Quality",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Vigilance & Safety",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Observation & Analysis",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Self-Confidence & Courage",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Flexibility & Adaptability",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
      ],
    ),
    Question(
      category: "Communication & Influence",
      options: [
        'I inspire others to achieve their goals. [Monarch]',
        'I support and connect people to work together. [Ally]',
        'I work independently on goals with a clear strategy. [Falconer]',
        'I ensure processes run smoothly. [Sentinel]',
        'I follow my intuitive feeling in group decisions. [Mystic]'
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
      _questions[currentQuestionIndex] = currentQuestion.copyWith(selectedOption: null);
    } else {
      _questions[currentQuestionIndex] = currentQuestion.copyWith(selectedOption: option);
    }
    _questions.refresh();
  }

  void nextQuestion() {
    if (isLastQuestion) {
    } else if (isOptionSelected) {
      _currentQuestionIndex.value++;
    } else {

    }
  }

  void previousQuestion() {
    if (currentQuestionIndex > 0) {
      _currentQuestionIndex.value--;
    } else {
      Get.back();
    }
  }
}