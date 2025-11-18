import 'package:flutter/material.dart';
const kTextBoxColor= (Color(0xFF2F316B));
const kExtraTextColor= TextStyle(color: Color(0xFF000000) ,fontSize: 15.0);
const kImpoTextBox=Color(0xFF972121);
const kTextColor= TextStyle(color: Color(0xFF151515));
//0xFFEAEAEA
const kbackgroundColor= Color(0xFFFAFAFA);
const kTBoxTextStyle=TextStyle(color: Colors.white);
const kTextFieldColor= TextStyle(color:Color(0xFF151515));
const kHintStyle=TextStyle(color: Colors.black);
const kEnabledBorderSide=

BorderSide(color: Color(0xFF2D2E70),width: 2.0);
const kFocusedBorderSide=
BorderSide(color:Color(0xFFEE775F),width: 2.0);
const kAppBar= (Color(0xFF1E1F44));
const kWhiteText= TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 35.0);

//(Color(0xFF595858));
//0xE31B1A23
//0
//ImpoTextBox=Color(0xFF221E28); kAppBar= (Color(0xFF201428)); TextBoxColor= (Color(0xE31B1A23));
// const kbackgroundColor= Color(0xFF212121);



const kTextFieldDecoration= InputDecoration(
hintText: 'Enter Your Email',
contentPadding:EdgeInsets.symmetric(vertical: 10.0,horizontal: 20.0),
border:OutlineInputBorder(
borderRadius: BorderRadius.all(Radius.circular(32.0)),
),


enabledBorder: OutlineInputBorder(
borderSide: kEnabledBorderSide,
  borderRadius: BorderRadius.all(Radius.circular(32.0)),),
focusedBorder: OutlineInputBorder(
borderSide: kFocusedBorderSide,
  borderRadius: BorderRadius.all(Radius.circular(32.0)),
),


);