
import 'package:flutter/material.dart';
import 'package:untitled11/login.dart';
import 'package:untitled11/register.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("GranpaFood"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset("assets/images/123.jpg"),
              SizedBox(
                width: double.infinity,
                child:
                ElevatedButton.icon(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(
                        builder: (context){
                            return RegisterScreen();
                        })
                    );
                },
                    icon: Icon(Icons.add),
                    label: Text("สร้างบัญชีผู้ใช้",style: TextStyle(fontSize: 20))
                ),
                ),
              SizedBox(
                width: double.infinity,
                child:
                ElevatedButton.icon(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(
                      builder: (context){
                        return LoginScreen();
                      })
                  );
                },
                    icon: Icon(Icons.login),
                    label: Text("เข้าสู่ระบบ",style: TextStyle(
                        fontSize: 20))
                ),
              )
            ],
          ),
        ),
      ),
    );

  }
}
