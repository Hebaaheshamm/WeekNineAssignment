import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      home: HomePage(),

    );
  }
}

class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List tasks = [];

  List check = [];

  String task = "";

  String name = "";

  int counter = 0;

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("App"),
      ),

      body: currentIndex == 0

          ? Column(

        children: [

          TextField(

            onChanged: (value) {

              task = value;

            },

          ),

          ElevatedButton(

            onPressed: () {

              setState(() {

                tasks.add(task);

                check.add(false);

              });

            },

            child: Text("Add"),

          ),

          Expanded(

            child: ListView.builder(

              itemCount: tasks.length,

              itemBuilder: (context, index) {

                return Row(

                  children: [

                    Checkbox(

                      value: check[index],

                      onChanged: (value) {

                        setState(() {

                          check[index] = value!;

                        });

                      },
                    ),

                    Text(tasks[index]),

                    SizedBox(width: 20),

                    ElevatedButton(

                      onPressed: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (context) {

                              return DetailsScreen(
                                taskName: tasks[index],
                              );

                            },
                          ),
                        );

                      },

                      child: Text("Details"),

                    ),

                  ],
                );
              },
            ),
          ),

        ],
      )

          : Column(

        children: [

          TextField(

            onChanged: (value) {

              name = value;

            },

          ),

          ElevatedButton(

            onPressed: () {

              setState(() {

              });

            },

            child: Text("Update"),

          ),

          Text("Hello $name"),

          TextButton(

            onPressed: () {

              setState(() {

                name = "Hesham";

              });

            },

            child: Text("Hesham"),

          ),

          TextButton(

            onPressed: () {

              setState(() {

                name = "Heba";

              });

            },

            child: Text("Heba"),

          ),

          Text("Counter = $counter"),

          IconButton(

            onPressed: () {

              setState(() {

                counter++;

              });

            },

            icon: Icon(Icons.add),

          ),

        ],
      ),

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        onTap: (index) {

          setState(() {

            currentIndex = index;

          });

        },

        items: [

          BottomNavigationBarItem(

            icon: Icon(Icons.list),

            label: "Tasks",

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.person),

            label: "Profile",

          ),

        ],
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {

  String taskName;

  DetailsScreen({required this.taskName});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Details"),
      ),

      body: Center(

        child: Text(taskName),

      ),
    );
  }
}