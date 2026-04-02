import 'package:get/get.dart';
import 'package:internship/Quota/QuotaModel.dart';

class QuotaController extends GetxController{
  var currentQuota = QuotaModel(text: 'Life is what happens when you busy making other plans.',
      author: 'John Lennon').obs;
  final List<QuotaModel>quotas=[
    QuotaModel(text: "Life is what happens when you're busy making other plans.",
        author: "John Lennon"),
    QuotaModel(text: "The way to get started is to quit talking and begin doing.",
        author: "Walt Disney"),
    QuotaModel(text: "Don't watch the clock; do what it does. Keep going.",
        author: "Sam Levenson"),
    QuotaModel(text: "Everything you've ever wanted is on the other side of fear.",
        author: "George Addair"),
    QuotaModel(text: "The future belongs to those who believe in the beauty of their dreams.",
        author: "Eleanor Roosevelt"),
    QuotaModel(text: "It does not matter how slowly you go as long as you do not stop.",
        author: "Confucius"),
    QuotaModel(text: "All our dreams can come true if we have the courage to pursue them.",
        author: "Walt Disney"),
    QuotaModel(text: "Success is not final, failure is not fatal.",
        author: "Winston Churchill"),
    QuotaModel(text: "Believe you can and you're halfway there.",
        author: "Theodore Roosevelt"),
    QuotaModel(text: "The only impossible journey is the one you never begin.",
        author: "Tony Robbins"),
  ];
  void getRandomQuota(){
    final randomIndex =DateTime.now().microsecondsSinceEpoch % quotas.length;
    currentQuota.value =quotas[randomIndex];
  }
  @override
  void onInit(){
    super.onInit();
      getRandomQuota();
  }
}