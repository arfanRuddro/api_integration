import 'package:api_integration/core/constance.dart';
import 'package:api_integration/models/user_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
   Future<List<UserModel>?> getUserList() async {
    try {
      var response = await http.get(
        Uri.parse("$APIBASEURL/posts"),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        // final List<UserModel> jsondata=userModelFromJson(response.body);

        return userModelFromJson(response.body);
      } else {
        return null;
      }
    } catch (e) {
      print("${e.toString()}");
    }
  }
}
