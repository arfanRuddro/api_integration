

 import 'package:api_integration/models/user_model.dart';
import 'package:api_integration/services/api_services.dart';
import 'package:get/get.dart';

class UserListController extends GetxController{

  var useList=<UserModel>[].obs;

  var isLoading =false.obs;


  ApiServices apiServices=ApiServices();

  Future<void>fetchUserList()async{
    isLoading.value=true;
    final fetchdata=await apiServices.getUserList();

    if(fetchdata!=null){
      useList.value=fetchdata;
      isLoading.value=false;
    }
  }


  @override
  void onInit() {
    super.onInit();
    fetchUserList();
  }

}