import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:park_me/components/components.dart';

class AddCreditView extends StatefulWidget {
  final carNom;
  final selectedUserId;

  AddCreditView({Key? key, this.carNom, this.selectedUserId}) : super(key: key);

  @override
  _AddCreditViewState createState() => _AddCreditViewState();
}

class _AddCreditViewState extends State<AddCreditView> {
  bool buttonLoading= false;
  TextEditingController creditController = TextEditingController();

  updateCredit()async{
    QuerySnapshot querySnap = await FirebaseFirestore.instance.collection('users').where('uId', isEqualTo: widget.selectedUserId).get();
    QueryDocumentSnapshot doc = querySnap.docs[0];//here
    DocumentReference docRef = doc.reference;
    print("doc :$docRef");
    docRef.update(
        {
          'credit': FieldValue.increment(int.parse(creditController.text.toString())),
        }
    ).then((value){
      showToast(text: "Credit has been updated successfully ", state: ToastStates.SUCCESS);
      creditController.clear();
      Navigator.pop(context);
    }).catchError((error){
      var msg = error.toString().split("] ")[1];
      showToast(text: msg.toString(), state: ToastStates.ERROR);
    }).then((value){
      setState(() {
        buttonLoading = false;
      });
    });

  }

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const SizedBox(height: 20),
              const SizedBox(
                  width: double.infinity
                  ,child: Text("Add Credit",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22,color: Colors.black87),)),
              const SizedBox(height: 20),
              Text("Add credit to car which bears the number ${widget.carNom} ",style: TextStyle(fontSize: 20.0,),textAlign: TextAlign.center,),
              const SizedBox(height: 40),
              defaultFormField(

                  controller: creditController,
                  type: TextInputType.number,
                  validate: (value) {
                    if(value.toString().trim().isEmpty){
                      return "please enter credit";
                    }
                  },
                  label: "number of increment",
                  prefix: Icons.credit_card, inputType:  FilteringTextInputFormatter.digitsOnly
              , // Only numbers can be entered],
              ),
              const SizedBox(height: 30),
              defaultButton(
                function: () {
                  if(formKey.currentState!.validate()) {
                    setState(() {
                      buttonLoading = true;
                    });
                    updateCredit();
                  }
                },
                text: 'Save',
                height:50.0,
                isUpperCase: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
