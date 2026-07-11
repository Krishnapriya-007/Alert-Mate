import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.red,
              child: Icon(
                Icons.person,
                size: 70,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Krishna Priya",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "krishna@email.com",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: const [

                  ListTile(
                    leading: Icon(Icons.phone,color: Colors.red),
                    title: Text("Phone"),
                    subtitle: Text("+91 9876543210"),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.bloodtype,color: Colors.red),
                    title: Text("Blood Group"),
                    subtitle: Text("O+"),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.medical_services,color: Colors.red),
                    title: Text("Medical Condition"),
                    subtitle: Text("None"),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [

                          Icon(Icons.people,color: Colors.blue,size: 40),

                          SizedBox(height:10),

                          Text(
                            "4",
                            style: TextStyle(
                              fontSize:30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text("Trusted Contacts")

                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(width:15),

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [

                          Icon(Icons.warning,color: Colors.red,size:40),

                          SizedBox(height:10),

                          Text(
                            "12",
                            style: TextStyle(
                              fontSize:30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text("SOS Alerts")

                        ],
                      ),
                    ),
                  ),
                )

              ],
            ),

            const SizedBox(height:25),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  ListTile(
                    leading: Icon(Icons.edit,color: Colors.blue),
                    title: Text("Edit Profile"),
                    trailing: Icon(Icons.arrow_forward_ios,size:18),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.lock,color: Colors.orange),
                    title: Text("Change Password"),
                    trailing: Icon(Icons.arrow_forward_ios,size:18),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.settings,color: Colors.green),
                    title: Text("Settings"),
                    trailing: Icon(Icons.arrow_forward_ios,size:18),
                  ),

                ],
              ),
            ),

            const SizedBox(height:30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),

                onPressed: () {},

                icon: const Icon(Icons.logout,color: Colors.white),

                label: const Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize:18,
                  ),
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}