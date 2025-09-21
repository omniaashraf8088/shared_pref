import 'package:flutter/material.dart';

class Profilewidget extends StatelessWidget {
   Profilewidget({super.key});
  final listName =[
    'Ahmed',
    'Omar',   
    'Ali',
    'Mohamed',
    'Youssef',
    'Sayed',
  ];
  final listDate =[
    '12 Jan,2020,6 Am :10 Am',
    '13 Jan,2020,6 Am :10 Am',
    '14 Jan,2020,6 Am :10 Am',
    '15 Jan,2020,6 Am :10 Am',
    '16 Jan,2020,6 Am :10 Am',
    '17 Jan,2020,6 Am :10 Am',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue[100],
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.menu, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
        leading: Icon(Icons.calendar_today, color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Welcome Back !',
                style: TextStyle(color: Colors.indigo.shade400, fontSize: 22),
              ),
              Text(
                'Eng Omnia',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 4,
                clipBehavior: Clip.hardEdge,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Text(
                                  'Appointment Request',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                IconButton(
                                  icon: Icon(
                                    Icons.more_vert,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {},
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.watch_later, color: Colors.white),
                                SizedBox(width: 10),
                                Text(
                                  '12 Jan,2020,6 Am :10 Am',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ),
                    ListTile(
                      leading: Card(
                        elevation: 10,
                        clipBehavior: Clip.hardEdge,

                        child: Image.asset('assets/images/woman_image.jpg'),
                      ),
                      title: Text(
                        'Jane Foster',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      subtitle: Text(
                        'Software',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      trailing: Icon(
                        Icons.error_outline,
                        color: Colors.blueAccent,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                             minimumSize: Size(140, 40),
                            backgroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            'Accept',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(140, 40),
                            backgroundColor: Colors.grey[300],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
              const SizedBox(height: 16),
             
              Text(
                'Next Appointments',
                style: TextStyle(
                  color: Colors.indigo.shade400,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: listName.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading:CircleAvatar(
                        backgroundColor: Colors.blueAccent,
                        child: Text(
                          listName[index][0],
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        listName[index],
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      subtitle: Text(
                       listDate[index],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      trailing: Icon(Icons.more_vert, color: Colors.grey[600] ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
