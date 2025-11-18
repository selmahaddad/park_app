import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

Widget defaultFormField({
  required TextEditingController controller,//
  required TextInputType type,
  var inputType,
  var onChange,
  required validate,
  required String label,
  var onTap,
  required IconData prefix,
  IconData? suffix,
  var suffixPressed,
  bool isPassword = false,
  bool enabled = true,
}) =>TextFormField(
      controller: controller,
      keyboardType: type,
      onChanged: onChange,
      inputFormatters: [inputType],
      validator: validate,
      enabled: enabled,
      obscureText: isPassword,
      onTap: onTap,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(prefix),
        suffixIcon: suffix != null
            ? IconButton(
             icon: Icon(suffix),
             onPressed: suffixPressed,
        )
            : null,
        border:const OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Colors.grey,
            width: .5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20,),
          borderSide: BorderSide(
            color: Colors.grey,
            width: .5,
          ),
        ),
      ),
    );

Widget defaultButton({
  double width = double.infinity,
  var height,
  Color background = Colors.blue,
  bool isUpperCase = true,
  hasLoader = false,
  double radius = 20,
  required var function,
  required String text,
}) =>
    Container(
      width: width,
      height: height??50,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: hasLoader?const Center(child: Padding(
        padding: EdgeInsets.all(8.0),
        child: CircularProgressIndicator(color: Colors.white,),
      ),):MaterialButton(
        onPressed: function,
        child: Text(
          isUpperCase ? text.toUpperCase() : text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );

Widget defaultTextButton({required var function, required String text}) =>
    TextButton(
      onPressed: function,
      child: Text(
        text.toUpperCase(),
      ),
    );
void showToast({required String text, required ToastStates state}) =>
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
        backgroundColor: chooseToastColor(state),
        textColor: Colors.white,
        fontSize: 15);
//enum
enum ToastStates {SUCCESS, ERROR, WARNING}

Color chooseToastColor(ToastStates state) {
  Color color;
  switch (state) {
    case ToastStates.SUCCESS:
      color = Colors.green;
      break;
    case ToastStates.ERROR:
      color = Colors.red;
      break;
    case ToastStates.WARNING:
      color = Colors.amber;
      break;
  }
  return color;
}
