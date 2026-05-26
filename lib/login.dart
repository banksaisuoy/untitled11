
import 'package:flutter/material.dart';
import 'package:untitled11/home.dart';
import 'package:untitled11/model/Wecome.dart';
import 'package:untitled11/register.dart';
import 'model/profile.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final formKey = GlobalKey<FormState>();
  Profile profile =Profile(email: '', password: '');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("สร้างบัญชีผู้ใช้"),),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("E-mail",style: TextStyle(fontSize: 20)),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 15,),
                  Text("Password",style: TextStyle(fontSize: 20)),
                  TextFormField(
                    onSaved: (email){
                      profile.email = email!;
                    },
                    obscureText: true,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.pushReplacement(context,
                            MaterialPageRoute(builder: (context){
                          return  WelcomeScreen();
                        })
                        );
                      },
                      child: Text("ล็อกอิน",style: TextStyle(fontSize: 20)),

                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

