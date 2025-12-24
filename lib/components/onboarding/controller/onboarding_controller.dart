import 'package:get/get.dart';
import 'package:teethi/constants/app_images.dart';

class OnboardingController extends GetxController {
  // Using plain int instead of .obs for better performance in this case
  // since we're using GetBuilder for UI updates
  int currentIndex = 0;

  // Cached list of slides for better performance
  final List<Map<String, dynamic>> slides = [
    {
      'image': AppAssets.onboarding1,
      'text': 'Convenient\nServices',
      'desc': "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
    },
    {
      'image': AppAssets.onboarding2,
      'text': 'Privacy and more Comfortable',
      'desc': "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
    },
    {
      'image': AppAssets.onboarding3,
      'text': 'Save Time',
      'desc': "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
    },
    {
      'image': AppAssets.onboarding4,
      'text': 'Save Money',
      'desc': "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
    },
    {
      'image':AppAssets.onboarding5,
      'text': 'Book Your Doctor Any Time Any Where!',
      'desc': "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
    },
  ];

  void updateIndex(int newIndex) {
    if (currentIndex != newIndex) {
      currentIndex = newIndex;
      update();
    }
  }

  // Method to handle navigation
  void skipToLastPage() {
    currentIndex = slides.length - 1;
    update();
  }

  // Clean up resources
  @override
  void onClose() {
    // Add any cleanup code here if needed
    super.onClose();
  }
}