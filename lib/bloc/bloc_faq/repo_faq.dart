import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/faq_model.dart';
import 'dart:convert';

import 'package:usmile/widgets/tokenmanager.dart';

class FaqController extends GetxController {
  var faqs = <Faq>[].obs; 

  @override
  void onInit() {
    super.onInit();
    fetchFaqs();
  }

  Future<void> fetchFaqs() async {
    try {
      String token = TokenManager().token;
      final response = await http.get(
        Uri.parse('${apiUrlconst}faqs/published'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final faqModel = FaqModel.fromJson(json.decode(response.body));

        // Update the observable list with the fetched FAQs
        faqs.assignAll(faqModel.faqs ?? []);

        // Print the first FAQ as an example
      } else {
        print('Failed to fetch FAQs. Status code: ${response.statusCode}');
      }
    } catch (error) {
      print('Error fetching FAQs: $error');
    }
  }
}


// import 'dart:convert';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:usmile/bloc/constant.dart';
// import 'package:usmile/models/faq_model.dart';
// import 'package:usmile/widgets/tokenmanager.dart';

// class FaqController extends GetxController {
//   static FaqController get to => Get.find();

//   RxList<FaqElement> faqs = <FaqElement>[].obs;
// }

// class FaqService {
//   final FaqController faqController = Get.put(FaqController());

//   Future<dynamic> getfaq() async {
//     try {
//       String token = TokenManager().token;
//       final url = Uri.parse('${apiUrlconst}faqs/published');
//       final headers = {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       };
//       final response = await http.get(url, headers: headers);

//       if (response.statusCode == 200) {
//         final List<FaqElement> faqsList = List<FaqElement>.from(
//             jsonDecode(response.body.toString())
//                 .map((dynamic item) => FaqElement.fromJson(item)));
//         faqController.faqs.assignAll(faqsList);
//       } else {
//         throw Exception('Failed to load FAQ details');
//       }
//     } catch (e) {
//       print('Error: $e');
//     }
//   }
// }