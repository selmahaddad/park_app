import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:park_me/components/components.dart';

import '../user/car_info_view.dart';
import 'login_view.dart';


class CreateAccount extends StatefulWidget {
  const CreateAccount({Key? key}) : super(key: key);
  @override
  _CreateAccountState createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  bool loading = false;
  bool buttonLoading = false;
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var lastNameController = TextEditingController();
  var passwordController = TextEditingController();
  var companyController=TextEditingController();
  var formKey = GlobalKey<FormState>();
  bool isPassword = true;

  void workerRegister({
    required String name,
    required String email,
    required String lastname,
    required String password,
    required String type,
    required String company,
  }) {
    FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    ).then((value) {
      print(value.user!.email);
      print(value.user!.uid);
      print("-------------------------------");
      userCreate(name: name, email: email, lastname: lastname, uId: value.user!.uid,type: type,company: company);
    }).catchError((error) {
      //here
      var msg = error.toString().split("] ")[1];
      showToast(text: msg.toString(), state: ToastStates.ERROR);
      print("------$error");
    }).then((value){
      setState(() {
        buttonLoading = false;
      });
    });
  }

  void userCreate({
    required String name,
    required String email,
    required String lastname,
    required String uId,
    required String type,
    required String company,
  }) {
    FirebaseFirestore.instance.collection('users').doc(uId).set(
        {
          "name": name,
          "lastname": lastname,
          "email": email.trim(),
          "uId": uId,
          "carColor": '',
          "carName": '',
          "carNo": '',
          "credit": 0,
          "type": type,
          'company':company,
        }
    ).then((value){
      showToast(text: "Manager $name's account has been created successfully", state: ToastStates.SUCCESS);
      Navigator.pop(context);
    }).catchError((error){
      var msg = error.toString().split("] ")[1];
      showToast(text: msg.toString(), state: ToastStates.ERROR);
      print(error.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'REGISTER',
                    style: Theme.of(context).textTheme.headline4!.copyWith(
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'Register now to reserve your parking spot',
                    style: Theme.of(context)
                        .textTheme
                        .bodyText1!
                        .copyWith(color: Colors.grey),
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  defaultFormField(
                    controller: nameController,
                    type: TextInputType.name,
                      inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please enter your name';
                      }
                    },
                    label: 'User Name',
                    prefix: Icons.person,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  defaultFormField(
                    controller: lastNameController,
                    type: TextInputType.text,
                      inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please enter your last name';
                      }
                    },
                    label: 'Last Name',
                    prefix: Icons.account_circle,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  defaultFormField(
                    controller: emailController,
                    type: TextInputType.emailAddress,

                     inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please enter your email address';
                      }else if(!value.toString().contains('@')){
                        return 'please enter valid email address';
                      }
                    },
                    label: 'Email Address',
                    prefix: Icons.email_outlined,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  defaultFormField(
                    controller: passwordController,
                    suffix: isPassword?Icons.visibility_off:Icons.visibility,
                    type: TextInputType.visiblePassword,
                    inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    isPassword: isPassword,
                    suffixPressed: (){
                      setState(() {
                        isPassword=!isPassword;
                      });
                    },
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please create your password ';
                      }else if(value.toString().length<6){
                        return "password must be 6 characters at least";
                      }
                    },
                    label: 'Password',
                    prefix: Icons.lock_outline,
                  ),

                  const SizedBox(
                    height: 15.0,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  defaultFormField(
                    controller: companyController,
                    type: TextInputType.text,
                    inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please enter your company name';
                      }
                    },
                    label: 'company Name',
                    prefix: Icons.account_circle,
                  ),
                  buildRadio(),
                  const SizedBox(
                    height: 30.0,
                  ),
                  defaultButton(
                    hasLoader: buttonLoading,
                    function: () {
                      if(formKey.currentState!.validate()) {
                        if (val == 1) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                                return CarInfoView(
                                  username: nameController.text,
                                  lastName: lastNameController.text,
                                  email: emailController.text,
                                  password: passwordController.text,
                                  type: "user",
                                );
                              },));
                        }else{
                          setState(() {
                            buttonLoading=true;
                          });
                          workerRegister(
                              name: nameController.text, email: emailController.text,
                              lastname: lastNameController.text, password: passwordController.text,
                              type: "worker",company: companyController.text);
                        }
                      }
                    },
                    text: val==1?'Next':'Register',
                    isUpperCase: true,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already has account?'),
                      defaultTextButton(
                        function: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginView(),)),
                        text: 'Login',
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  int val = 1;

  buildRadio(){
    return Container(
      height: 50,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Text("User"),
                const SizedBox(width: 1,),
                Radio(
                  value: 1,
                  groupValue: val,
                  onChanged: ( value) {
                    setState(() {
                      val = 1;
                    });
                  },
                  activeColor: Colors.green,
                ),
              ],
            ),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  Tooltip(
                    message: "Sign up as a manager please",//long press
                    child: Row(
                      children: const [
                        Icon(Icons.info,size: 20,color: Colors.grey,),
                        SizedBox(width: 5,),
                        Text("Worker"),
                      ],
                    ),
                  ),
                  const SizedBox(width: 1,),
                  Radio(
                    value: 2,
                    groupValue: val,
                    onChanged: ( value) {
                      setState(() {
                        val = 2;
                      });
                    },
                    activeColor: Colors.green,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

}
