import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_login/Drawer.dart';
import 'package:getx_login/Login/Controller/LoginController.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 3. Instantiate your Controller.
    // Get.put() creates an instance of your controller and makes it available
    // throughout your app. If the controller already exists, it retrieves it.
   // final CounterController controller = Get.put(CounterController());
    final loginController = Get.find<LoginController>();
    
    final TextEditingController textController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('GetX Counter & List Home'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              loginController.logout(); // Call the logout method
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView( // Added SingleChildScrollView to prevent overflow
          child: Column(
            children: <Widget>[
              // Counter Section
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                margin: const EdgeInsets.only(bottom: 20),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Text(
                        'Homepage',
                        style: TextStyle(fontSize: 18, color: Colors.black87),
                      ),
                      const SizedBox(height: 10),
                                         ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              
                    
            ],
          ),
        ),
      ),
    );
  }
}