import 'package:api_integration/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserList extends GetView<UserListController> {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => UserListController());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.indigo,
        title: Text(
          "UserList",
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else {
          return ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: controller.useList.length,
            itemBuilder: (_, index) {
              final user = controller.useList[index];

              return Card(
                elevation: 10,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(title: Text("${user.title}",style: TextStyle(fontWeight: FontWeight.bold),),subtitle: Text("${user.body}"),),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
