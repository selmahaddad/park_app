import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_me/components/components.dart';
import 'package:park_me/view/staff/add_credit_view.dart';

class UsersView extends StatefulWidget {
  const UsersView({Key? key}) : super(key: key);

  @override
  _UsersViewState createState() => _UsersViewState();
}

class _UsersViewState extends State<UsersView> {
  bool loading = false;
  var usersList;



  @override
  void initState() {
    super.initState();
  }

  searchFunction({value}){
    if(value.toString().trim().isNotEmpty) {
      setState(() {
        _stream = FirebaseFirestore.instance.collection("users").where("type", isEqualTo: "user").where("carNo", isEqualTo: value).snapshots();
      });
    }else{

      setState(() {
        _stream = FirebaseFirestore.instance.collection("users").where("type", isEqualTo: "user").snapshots();
      });
    }
  }

  var _stream = FirebaseFirestore.instance.collection("users").where("type", isEqualTo: "user").snapshots();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          padding: EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: TextFormField(
            onChanged: (value){
              searchFunction(value: value);
            },
            decoration: const InputDecoration(
              label: Text("Search ..."),
              icon: Icon(Icons.search),
              contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 1),
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: StreamBuilder<QuerySnapshot>(
            stream: _stream,
            builder: (context, snapshot) {
              return snapshot.hasData
                  ? ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: snapshot.data!.docs.length,
                      itemBuilder: (context, index) {
                        DocumentSnapshot user = snapshot.data!.docs[index];
                        return snapshot.hasData
                            ? userCard(user)
                            : (snapshot.hasError)
                                ? const Center(
                                    child: Text('Something went wrong'))
                                : const Center(
                                    child: CircularProgressIndicator(
                                      color: Colors.blue,
                                    ),
                                  );
                      })
                  : const Center(
                      child: CircularProgressIndicator(
                        color: Colors.blue,
                      ),
                    );
            }),
      ),
    );
  }

  Widget userCard(user) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.only(bottom: 10.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.2,
              decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://cdna.artstation.com/p/assets/images/images/014/087/880/large/marin-wolf-tesla-model-3-original.jpg?1542398206"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(8.0)),
            ),
            const SizedBox(
              height: 10.0,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user['carName'],
                    style: const TextStyle(
                      fontSize: 18.0,
                    ),
                  ),
                  const SizedBox(
                    height: 10.0,
                  ),
                  Row(
                    children: [
                      const Icon(Icons.title),
                      Text(
                        user['carNo'],
                        style: const TextStyle(
                          fontSize: 14.0,
                        ),
                      ),
                      const SizedBox(
                        width: 20.0,
                      ),
                      const Icon(Icons.color_lens),
                      Text(
                        user['carColor'],
                        style: const TextStyle(
                          fontSize: 14.0,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddCreditView(
                                carNom: user['carNo'].toString(),
                                selectedUserId: user['uId'].toString(),
                              ),
                            ),
                          );
                          //add credit
                          // addCreditDialog(context,users['uId']).then((value){
                          // });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4.0, vertical: 2),
                          child: Card(
                            elevation: .3,
                            child: Row(
                              children: [
                                Icon(Icons.add,
                                    color: user['credit'] <= 5
                                        ? Colors.red
                                        : user['credit'] > 5 &&
                                                user['credit'] < 10
                                            ? Colors.amber
                                            : Colors.green),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  "Credit: ",
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      color: user['credit'] <= 5
                                          ? Colors.red
                                          : user['credit'] > 5 &&
                                                  user['credit'] < 10
                                              ? Colors.amber
                                              : Colors.green),
                                ),
                                Text(
                                  user['credit'].toString(),
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      color: user['credit'] <= 5
                                          ? Colors.red
                                          : user['credit'] > 5 &&
                                                  user['credit'] < 10
                                              ? Colors.amber
                                              : Colors.green),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
