import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:park_me/components/components.dart';
import 'package:park_me/global/firebase/firebase.dart';
import 'package:park_me/global/gloabal.dart';

import '../auth/login_view.dart';

class CarInfoView extends StatefulWidget {
  final username;
  final lastName;
  final email;
  final password;
  final type;

    const CarInfoView({Key? key, this.username, this.lastName, this.email, this.password, this.type}) : super(key: key);


  @override
  _CarInfoViewState createState() => _CarInfoViewState();
}

class _CarInfoViewState extends State<CarInfoView> {
  bool buttonLoading = false;

  var carBrandNameController = TextEditingController();
  var carPlateNumberController = TextEditingController();
  var carColorController = TextEditingController();

  var formKey = GlobalKey<FormState>();


  void userRegister({
    required String name,
    required String email,
    required String lastname,
    required String password,
    required String carColor,
    required String carNo,
    required String carName,
    required String type,
    required dynamic credit,
    required BuildContext context,
  }) {
    FirebaseAuth.instance.createUserWithEmailAndPassword(email: email,password: password,).then((value) {
      print(value.user!.email);
      print(value.user!.uid);
      print("-------------------------------");
      userCreate(name: name, email: email, lastname: lastname, uId: value.user!.uid,carColor: carColor,carNo: carNo,carName:carName,credit: credit,type: type,password:password,context:context);//look at the uId
    }).catchError((error) {
      var msg = error.toString().split("] ")[1];
      showToast(text: msg.toString(), state: ToastStates.ERROR);
      print(error);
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
    required String carColor,
    required String carNo,
    required String carName,
    required dynamic credit,
    required String type,
    required String password,
    required BuildContext context,
  }) {
    FirebaseFirestore.instance.collection('users').doc(uId).set(
        {
          "name": name,
          "lastname": lastname,
          "email": email,
          "uId": uId,
          "carName": carName,
          "carNo": carNo,
          "carColor": carColor,
          "credit": credit,
          "type": type,
        }
    ).then((value){
      userLogin(email: email, password: password, context: context);
    }).catchError((error){
      var msg = error.toString().split("] ")[1];
      showToast(text: msg.toString(), state: ToastStates.ERROR);
      print(error.toString());
    });
  }
  void setCarData(){
    if(carColorController.text.isNotEmpty){
      carColorG = carColorController.text;
    }
    if(carPlateNumberController.text.isNotEmpty){
      carNumG = carPlateNumberController.text;
    }
    if(carBrandNameController.text.isNotEmpty){
      carNameG = carBrandNameController.text;
    }
  }
  Future<bool> willPopScope() async {
    setCarData();
    return true;
  }

  @override
  void initState() {
    if(carColorG!=null){
       carColorController.text = carColorG;
    }
    if(carNumG!=null){
       carPlateNumberController.text = carNumG;
    }
    if(carNameG!=null){
      carBrandNameController.text = carNameG;
    }
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: willPopScope,
      child: Scaffold(
        appBar: AppBar(leading: IconButton(icon: Icon(Icons.arrow_back),onPressed: (){
          setCarData();
          Navigator.pop(context);
        },),),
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
                      'Car Information',
                      style: Theme.of(context).textTheme.headline4!.copyWith(
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(
                      height: 20.0,
                    ),
                    defaultFormField(
                      controller: carBrandNameController,
                      type: TextInputType.name,
                        inputType:  FilteringTextInputFormatter.singleLineFormatter,
                      validate: (value) {
                        if (value.isEmpty) {
                          return 'please enter your car brand name';
                        }
                      },
                      label: 'Car Brand',
                      prefix: Icons.info_outlined,
                    ),
                    const SizedBox(
                      height: 15.0,
                    ),
                    defaultFormField(
                      controller: carPlateNumberController,
                      type: TextInputType.text,
                        inputType:  FilteringTextInputFormatter.digitsOnly,
                      validate: (value) {
                        if (value.isEmpty) {
                          return 'please enter your car plate number';
                        }
                      },
                      label: 'Car Plate',
                      prefix: Icons.directions_car,
                    ),
                    const SizedBox(
                      height: 15.0,
                    ),
                    defaultFormField(
                      controller: carColorController,
                      type: TextInputType.text,
                        inputType:  FilteringTextInputFormatter.singleLineFormatter,
                      validate: (value) {
                        if (value.isEmpty) {
                          return 'please enter your car color';
                        }
                      },
                      label: 'Car Color',
                      prefix: Icons.color_lens_outlined,
                    ),
                    const SizedBox(
                      height: 30.0,
                    ),
                    defaultButton(
                      function: () {

                        if(formKey.currentState!.validate()){
                          setState(() {
                            buttonLoading = true;
                          });
                          userRegister(
                              name: widget.username, email: widget.email, lastname: widget.lastName, password: widget.password,
                              carColor: carColorController.text, carNo: carPlateNumberController.text,type: widget.type,
                              carName: carBrandNameController.text, credit: 5,context: context);
                        }
                      },
                      text: 'Create Account',
                      hasLoader: buttonLoading,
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
      ),
    );
  }
}
