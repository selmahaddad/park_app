import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:park_me/components/components.dart';
import 'package:park_me/global/cache/cache_helper.dart';
import 'package:park_me/global/firebase/firebase.dart';
import 'package:park_me/view/auth/create_account.dart';
class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var _formKey = GlobalKey<FormState>();
  bool isPassword = true;
  bool buttonLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: .5,),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Login",
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  defaultFormField(
                    controller: emailController,
                    label: 'Email',
                    prefix: Icons.email,
                    type: TextInputType.emailAddress,
                      inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    validate: (value) {
                      if (value.toString().isEmpty) {
                        return 'email address must not be null';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  defaultFormField(
                    controller: passwordController,
                    label: 'Password',
                    prefix: Icons.lock,
                    suffix: isPassword?Icons.visibility_off:Icons.visibility,
                    type: TextInputType.visiblePassword,
                    inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    isPassword: isPassword,
                    suffixPressed: () {
                      setState(() {
                        isPassword = !isPassword;
                      });
                    },
                    validate: (value) {
                      if (value.toString().isEmpty) {
                        return 'password must not be null';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  defaultButton(
                      text: "login",
                      function: () {
                        if (_formKey.currentState!.validate()) {
                          setState(() {
                            buttonLoading = true;
                          });
                          userLogin(email: emailController.text, password: passwordController.text,context: context,buttonFunction: (){
                            setState(() {
                              buttonLoading = false;
                            });
                          });
                        }
                      },
                      hasLoader: buttonLoading,//i'll back ok just text me ill leave too ok
                      isUpperCase: true),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don\'t have account?"),
                      TextButton(
                        child: const Text("Register now"),
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => CreateAccount(),));
                        },
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );;
  }
}
