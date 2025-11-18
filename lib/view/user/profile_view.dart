import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:park_me/components/components.dart';
import 'package:park_me/global/gloabal.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  _ProfileViewState createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {

  bool loading = true;
  bool buttonLoading = false;
  var userData;
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var lastNameController = TextEditingController();
  var passwordController = TextEditingController();
  var carBrandNameController = TextEditingController();
  var carPlateNumberController = TextEditingController();
  var carColorController = TextEditingController();
  var credit;
  var companyController=TextEditingController();

  var formKey = GlobalKey<FormState>();
  bool isPassword = true;

  getUserInfo() {
    print("get user data");
    FirebaseFirestore.instance.collection("users").get().then((value) =>
        value.docs.forEach((element) {
          if(uId.toString() == element.data()['uId'].toString()){
            userData = element.data();
            nameController.text = userData['name'];
            lastNameController.text = userData['lastname'];
            emailController.text = userData['email'];
            carBrandNameController.text = userData['carName'];
            carPlateNumberController.text = userData['carNo'];
            carColorController.text = userData['carColor'];
            credit = userData['credit'];
            companyController.text=userData['company'];
          }
        })).catchError((onError) {
      print("error");
    }).then((value){
      setState(() {
        loading = false;
      });
    });
  }
  updateProfile()async{
      QuerySnapshot querySnap = await FirebaseFirestore.instance.collection('users').where('uId', isEqualTo: uId).get();
      QueryDocumentSnapshot doc = querySnap.docs[0];//here [doc1,doc2]
      DocumentReference docRef = doc.reference;
      print("doc :$docRef");
      //done
      docRef.update(
          {
            "name": nameController.text,
            "lastname": lastNameController.text,
            "email": emailController.text,
            "carName": carBrandNameController.text,
            "carNo": carPlateNumberController.text,
            "carColor": carColorController.text,
            'company':companyController,
          }
      ).then((value){
        showToast(text: "Profile has been updated successfully ", state: ToastStates.SUCCESS);
      }).catchError((onError){
        showToast(text: "something went wrong", state: ToastStates.ERROR);
      }).then((value){
        setState(() {
          buttonLoading = false;
        });
      });
  }

  @override
  void initState() {
    getUserInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile',),centerTitle: true,
        leading: IconButton(icon: const Tooltip(message: "Logout",child: Icon(Icons.logout)), onPressed: () {
          logoutFunction(context:context);
        },),

      ),
      body: SafeArea(
        child: loading?
        const Center(
          child: CircularProgressIndicator(color: Colors.blue,),
        ):SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Container(
                      width: double.infinity,

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(Icons.credit_card,color:Colors.grey,),
                          const SizedBox(width: 5,),
                          Text("$credit",style: TextStyle(fontSize: 16,color: credit<=5?Colors.red:credit>5 && credit<15?Colors.amber:Colors.green,)),
                          const SizedBox(width: 5,),
                          Text("JD's",style: TextStyle(fontSize: 16,color: credit<=5?Colors.red:credit>5 && credit<15?Colors.amber:Colors.green ),),

                        ],
                      ),

                    ),
                    SizedBox(height:10 ,),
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
                        }
                      },
                      label: 'Email Address',
                      prefix: Icons.email_outlined,
                    ),
                    const SizedBox(
                      height: 15.0,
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
                      type: TextInputType.number,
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
                    const SizedBox(
                      height: 30.0,
                    ),
                    defaultButton(
                      function: () {
                        if(formKey.currentState!.validate()) {
                          setState(() {
                            buttonLoading = true;
                          });
                            updateProfile();
                        }
                      },
                      hasLoader: buttonLoading,
                      text: 'Update',
                      isUpperCase: true,
                    ),
                  ],
                ),
              ),),
          ),
        ),
        ),
    );
  }
}
