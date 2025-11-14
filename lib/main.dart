import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: ThemeData(primaryColor: Colors.redAccent),
      color: Colors.green,
      theme: ThemeData(primaryColor: Colors.redAccent),
      home: MyApp(),
    ),
  );
}

// Navigation or activity button
class Acitvity1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Activity button1")),
      body: Container(
        child: ElevatedButton(
          onPressed: () {
            print('Activity button1 pressed');
          },
          child: Text('Activity button1'),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(12.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            backgroundColor: Colors.redAccent[200],
          ),
        ),
      ),
    );
  }
}

class Activity2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Activity button")),

      body: TextButton(
        onPressed: () {
          print("Activity button pressed");
        },
        child: Icon(Icons.sports_football),
      ),
    );
  }
}

// Custom style for textbutton
final ButtonStyle raisedButtonStyle = TextButton.styleFrom(
  padding: EdgeInsets.all(12.0),
  backgroundColor: Colors.grey[100],
  foregroundColor: Colors.black,
);

// Alert dialog
MyalertDialog(context) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("Alter !"),
        content: Text("Do you want to delete?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Yes"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("No"),
          ),
        ],
      );
    },
  );
}

class MyApp extends StatelessWidget {
  var MyItems = [
    {"img": "pic.jpg", "title": "sKY"},
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 7,
      child: Scaffold(
        // Everthing we have to write inside the scaffold.
        backgroundColor: Colors.white, // lighter background
        appBar: AppBar(
          elevation: 10.0,
          title: Text('PITCHER', style: TextStyle(fontSize: 30.0)),
          actions: [
            IconButton(
              onPressed: () {
                Text('Search');
              },
              icon: Icon(Icons.search),
            ),

            IconButton(
              onPressed: () {
                Text("I am more_vert");
              },
              icon: Icon(Icons.more_vert),
            ),
          ],

          toolbarHeight: 65.0,
          centerTitle: true,
          backgroundColor: Colors.redAccent[300], // contrasting color
          // Appbar shape
          shape: RoundedRectangleBorder(
            // borderRadius: BorderRadius.vertical(
            // bottom: Radius.circular(40), // bigger radius
          ),
          bottom: TabBar(
            indicatorColor: Colors.redAccent,
            indicatorSize: TabBarIndicatorSize.tab,
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.home), text: ("Home")),
              Tab(icon: Icon(Icons.message), text: ("Messages")),
              Tab(icon: Icon(Icons.person), text: ('Person')),
              Tab(icon: Icon(Icons.settings), text: ('Settings')),
              Tab(icon: Icon(Icons.phone), text: ('Phone')),
              Tab(icon: Icon(Icons.video_call), text: ('Video')),
            ],
          ),
        ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 1,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.message),
              label: 'Messages',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
        drawer: Drawer(
          backgroundColor: Colors.black12,
          child: ListView(
            children: [
              DrawerHeader(
                child: Center(
                  child: Text(
                    "Picther",
                    style: TextStyle(
                      fontSize: 70.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white60,
                    ),
                  ),
                ),
              ),

              ListTile(
                title: Text("Home", style: TextStyle(color: Colors.white60)),
                leading: Icon(Icons.home),
              ),

              ListTile(
                title: Text(
                  "Contacts",
                  style: TextStyle(color: Colors.white60),
                ),
                leading: Icon(Icons.contacts),
              ),

              ListTile(
                title: Text("Massage", style: TextStyle(color: Colors.white60)),
                leading: Icon(Icons.message),
                onTap: () {
                  print("I'm from massage buttom");
                },
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Text('HomeFragment'),
            Text('Messages'),
            Text('Profile'),
            Text('Settings'),
            Text('Phone'),
            Text('Video'),
          ],
        ),

        /*ListView.builder(
        itemCount: MyItems.length ,
        itemBuilder:(content,index ){
          return GestureDetector(
            onTap: ( ){
              print("Pressed me.");
            },
            child: Container(
              margin: EdgeInsets.all(10.0),
              height: 150,
              child:Image.asset ( MyItems[index]['img']!, fit: BoxFit.fill),
            ),
          );
        },
      ),

       */
        /*
      // Form
       Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
        Padding(padding: EdgeInsets.all(20.0),
          child:TextField( decoration: InputDecoration( border: OutlineInputBorder(), label: Text("First Name")),)
        ),
          Padding(padding: EdgeInsets.all(20.0),
              child:TextField( decoration: InputDecoration( border: OutlineInputBorder(), label: Text("Last Name")),)
          ),
          Padding(padding: EdgeInsets.all(20.0),
              child:TextField( decoration: InputDecoration( border: OutlineInputBorder(), label: Text("Email Address")),)
          ),
          ElevatedButton(onPressed: (){ print("Submitted");}, child: Text('submit'),
          style: ElevatedButton.styleFrom(

            backgroundColor: Colors.blueGrey[100],
          ),
          ),

        ]
      ),*/
        /*children: [
          Container(
            child: Text(
              "Login page",
              style: TextStyle(
                color: Colors.redAccent,
                fontSize: 20.0,
              ),
            ),
            margin: EdgeInsets.fromLTRB(60.0, 150, 40, 10),
            //color:Colors.redAccent
          ),*/
        // All button . with custom style
        // Custom style for all types of button
        /*
      Row(

       mainAxisAlignment:  MainAxisAlignment.center,
        children: [
         TextButton(onPressed: (){MyalertDialog(context);}, child: Text("I am a button"), style: raisedButtonStyle ),
         ElevatedButton(onPressed: (){ print("Elevatedbutton"); }, child:Text("Elevated"),
          style: ElevatedButton.styleFrom(
          ),
        ),
          OutlinedButton(onPressed: (){Text("Outline button");}, child: Text("Outline"),
          style:OutlinedButton.styleFrom(
            backgroundColor: Colors.redAccent,
          ),
          )
        ],
      ),

*/

        /* // Expanded
        Row(
          children:<Widget>[
            IconButton(
                onPressed: (){
                  print('Search button pressed.');
                },
                icon:Icon(
                    Icons.search,
                    color: Colors.blue[300], // Icon color
                )
              ),

            
            Expanded(
            flex: 2, //flex use for deviding some part around the total part .
              child: Container(
                  padding: EdgeInsets.all(10.0),
                  color: Colors.green[100],
                  child: Text('App logo')
              ),
            ),
            Expanded(
            flex:2,
              child: Container(
                  padding: EdgeInsets.all(10.0),
                  color: Colors.orange[100],
                  child: Text('App name.')

              ),
            )



          ],
        ),
          // */

        /*Column(
            //mainAxisAlignment: MainAxisAlignment.spaceBetween, create space between those line.
            crossAxisAlignment: CrossAxisAlignment.center
            ,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children:<Widget> [
              Container(
                padding: EdgeInsets.symmetric(vertical: 10.0 , horizontal: 10.0),
                color:Colors.blue[100],
                child: Text('Name:')
              ),


              Container(
                padding: EdgeInsets.symmetric(vertical: 10.0 , horizontal: 10.0),
                color:Colors.brown[200],
                child: Text('Age:')
              ),


              Container(
                padding: EdgeInsets.symmetric(vertical: 10.0 , horizontal: 10.0),
                color:Colors.red[300],
                child: Text('Gender:')
              ),

            ],
          ) ,
 */

        // Container used to create for layout, margin , padding , color etc.
        // Container can be inside the center or outside the center.
        /* Container(
              //padding: EdgeInsets.all(66.0), // That help to move vertically and horizontally at a time the whole container
              //padding: EdgeInsets.fromLTRB(50.0, 10.0, 78.0, 50.0),//I can adjust that depending my mind.
              padding: EdgeInsets.symmetric(vertical:10.0 ,horizontal:65.0),// That help to create only vertical and horizontal.
              //margin: EdgeInsets.all(30.0),// That help to move vertically and horizontally at a time the whole container.
              child:Text('Prove yourself,beat your weakness.'
              ),
              color: Colors.blue[100], //Background color of the container.
              ), */

        /*
      // Padding also can be use independently , without help of container  wedghit.
      // Padding doesn't allow margin, color etc.
      Padding(
        padding:EdgeInsets.symmetric( vertical:20.0, horizontal: 66.0),
        child:Text(
          'Prove yourself,Bet your weakness.'
        ),
      ),
*/

        // Row widget

        /* Row(
          //Mainasisalignment use for structured the element that we have in the row.
          //mainAxisAlignment: MainAxisAlignment.spaceBetween // For spacing between them.
          mainAxisAlignment: MainAxisAlignment.spaceAround, // Also It has a lot of feature.
        // crossAxisAlignment: use for structured the element that we have in the column.
          crossAxisAlignment: CrossAxisAlignment.start,


          children:<Widget>[
            //Text("This sentence from the row widget."),
            FloatingActionButton(onPressed: () {
              print("Floating button pressed!");
              },
              child: Icon(Icons.search), // You can also use: child: Text('CLICK'),
              //Text("Click\n me"),
              backgroundColor: Colors.purple[80],

            ),

            FloatingActionButton(onPressed:
            () {
              print('Do your shopping.');
            },
            child: Icon(Icons.shopping_cart),
            ),

            FloatingActionButton(onPressed:
            () {
              print('Participate the competition ');
            },
            child: Icon(Icons.sports_baseball),
              shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(40.0)),
    ),


            /*
            Container(
              color: Colors.lightGreen,
              //Background color
              padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 110.0),
              child:
                Text( 'Hello father.'),
            ) */
          ],

        ), */

        //Center(
        /* Image from internet
                         child: Image(image: NetworkImage( 'https://encrypted-tbn2.gstatic.com/licensed-image?q=tbn:ANd9GcQZfvIrgWHnwMb69HpfINqslLuok8QQsHt09R86LCraxVUzOr24E18b0WSpjtjOlRB7eAvDBelSg31C_fo')), */
        // Image from local storage
        /* child: Image.asset('assets/pic1.png)',
                          width: 200.0,
                            height: 300.0,
                        ) */

        // Icons set
        /* child:Icon(
                                  Icons.airport_shuttle,
                                  color: Colors.yellow[800],
                                  size: 150.0
                                ),
                              */

        // Button set inside the body
        /* child: ElevatedButton(
                              onPressed: () {
                                print('You clicked me.huahaha' );
                              },
                              child: Text('Click me'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.lightGreen[200], // replaces 'color'
                              ),
                            ),

                            */

        // Fornt and size of the text
        /* This is for write something in the center 
        child: Text(
          'Hello Flutter! And my name is Sifat. Hey Maruf',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
            color: Colors.purple,
          ),
        ),
        */
        // ),

        // Floating action button .

        /*  floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Floating button pressed!");
        },
        child: Icon(Icons.add), // You can also use: child: Text('CLICK'),
        backgroundColor: Colors.purple[100],
      ), */
      ),
    );
  }
}
