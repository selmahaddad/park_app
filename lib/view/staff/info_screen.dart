import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:park_me/components/components.dart';
import 'package:park_me/global/gloabal.dart';
import 'package:park_me/view/auth/login_view.dart';
import 'package:time_range_picker/time_range_picker.dart';

import 'users_view.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({Key? key}) : super(key: key);

  @override
  _InfoScreenState createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {

  var formKey = GlobalKey<FormState>();

  var parkingNameController = TextEditingController();//replace data of parking
  var emailController = TextEditingController();
  var parkingAddressController = TextEditingController();
  var slotsAvailabilityController = TextEditingController();
  var slotsCapacityController = TextEditingController();
  var workingHoursController = TextEditingController();

  bool loading = true;
  bool buttonLoading = false;
  var userData;
  bool hasParking = false;

  getManagerInfo() {
    print("get user data");
    FirebaseFirestore.instance.collection("users").get().then((value) =>
        value.docs.forEach((element) {
          if(uId.toString() == element.data()['uId'].toString()){
            userData = element.data();
            emailController.text = userData['email'];
          }
          getParkingInfo();
        })).catchError((onError) {
      print("error");
    }).then((value){
      setState(() {
        loading = false;
      });
    });
  }
  getParkingInfo() async{
    print("get user data");
    await FirebaseFirestore.instance.collection("parking").get().then((value) =>
        value.docs.forEach((element) {
          if(uId.toString() == element.data()['uId'].toString()){
            print("element : ${element['email']}");
            parkingNameController.text = element['name'];
            emailController.text = element['email'];
            parkingAddressController.text = element['address'];
            slotsAvailabilityController.text = element['availability'];
            slotsCapacityController.text = element['capacity'];
            workingHoursController.text = element['workingHours'];
            if(parkingNameController.text.isNotEmpty){
              setState(() {
                hasParking = true;
              });
            }
          }
        })).catchError((onError) {
      print("---------$onError");
    });
  }
  void createNewParking({
    required String name,
    required String address,
    required dynamic capacity,
    required dynamic availability,
    required dynamic workingHours,
    required String email,
  }) {
    print('HELLO');
    FirebaseFirestore.instance.collection("parking").add(
      {
        'name':name,
        'address':address,
        'capacity':capacity,
        'availability':capacity,
        'workingHours':workingHours,
        'email':email,
        'uId':uId,
      }
    ).then((value) {
      showToast(text: "Parking has been added successfully", state: ToastStates.SUCCESS);
      setState(() {
        hasParking = true;
        slotsAvailabilityController.text = capacity;
      });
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
  updateParking()async{
    QuerySnapshot querySnap = await FirebaseFirestore.instance.collection('parking').where('uId', isEqualTo: uId).get();
    QueryDocumentSnapshot doc = querySnap.docs[0];//here[]
    DocumentReference docRef = doc.reference;
    print("doc :$docRef");
    //done
    docRef.update(
        {
          'name':parkingNameController.text,
          'address':'',
          'capacity':slotsCapacityController.text,
          'availability':slotsAvailabilityController.text,
          'workingHours':workingHoursController.text,
        }
    ).then((value){
      showToast(text: "Parking has been updated successfully ", state: ToastStates.SUCCESS);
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
    print("user id: $uId");
    getManagerInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PARK JO",style: const TextStyle(color: Colors.white),),
        leading: IconButton(icon: const Tooltip(message: "Logout",child: Icon(Icons.logout)), onPressed: () {
          logoutFunction(context:context);
        },),
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => UsersView(),));
          }, icon: const Tooltip(message: "add credit",
          child: Icon(Icons.add)))
        ],
        centerTitle: true,//sorry
         

      ),
      body: Center(
        child: loading?
        const CircularProgressIndicator(color: Colors.blue,):
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hasParking?"PARKING INFO":'ADD PARKING ',
                    style: Theme.of(context).textTheme.headline4!.copyWith(
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    hasParking?'':'Input your parking details please',
                    style: Theme.of(context)
                        .textTheme
                        .bodyText1!
                        .copyWith(color: Colors.grey),
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  defaultFormField(
                    controller: parkingNameController,
                    type: TextInputType.text,
                      inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please enter parking name';
                      }
                    },
                    label: 'Parking Name',
                    prefix: Icons.local_parking,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  // defaultFormField(
                  //   controller: parkingAddressController,
                  //   type: TextInputType.text,
                  //   validate: (value) {
                  //     if (value.isEmpty) {
                  //       return 'please enter the address of park';
                  //     }
                  //   },
                  //   label: 'Parking Address',
                  //   prefix: Icons.location_pin,
                  // ),

                  const SizedBox(
                    height: 15.0,
                  ),
                  defaultFormField(
                    enabled: false,
                    controller: emailController,
                    type: TextInputType.emailAddress,
                      inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    validate: (value) {},
                    label: 'Email Address',
                    prefix: Icons.email_outlined,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  defaultFormField(
                    controller: slotsCapacityController,
                    type: TextInputType.number,
                      inputType:  FilteringTextInputFormatter.digitsOnly,
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please enter slots capacity';
                      }
                    },
                    label: 'Slots capacity',
                    prefix: Icons.reduce_capacity_sharp,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  defaultFormField(
                    controller:
                    hasParking?
                    slotsAvailabilityController:slotsCapacityController,
                    type: TextInputType.number,
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please enter number of available slots';
                      }
                    },
                    label: 'Number of available slots',
                    prefix: Icons.reduce_capacity_sharp, inputType: FilteringTextInputFormatter.digitsOnly,
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),

                  defaultFormField(
                    controller: workingHoursController,
                    type: TextInputType.text,
                    inputType:  FilteringTextInputFormatter.singleLineFormatter,
                    enabled: true,
                    onTap: () async{
                      var result;
                        result = await showTimeRangePicker(
                          context: context,
                        );
                      print(result.toString());
                      setState(() {
                        workingHoursController.text = result!=null?result.toString():workingHoursController.text;
                      });
                    },
                    validate: (value) {
                      if (value.isEmpty) {
                        return 'please enter working hours';
                      }
                    },
                    label: 'working hours',
                    prefix: Icons.reduce_capacity_sharp,
                  ),
                  const SizedBox(
                    height: 30.0,
                  ),
                  defaultButton(
                    hasLoader: buttonLoading,
                    function: () {
                      if(formKey.currentState!.validate()) {
                        setState(() {
                          buttonLoading = true;
                        });
                        if(hasParking){
                          updateParking();
                        }else {
                          createNewParking(name: parkingNameController.text,
                             address: ' ',
                              capacity: slotsCapacityController.text,
                              availability: slotsAvailabilityController.text,
                              workingHours: workingHoursController.text,
                              email: emailController.text);
                        }
                      }//try now
                    },
                    text: hasParking?'update':'Add Park',
                    isUpperCase: true,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
