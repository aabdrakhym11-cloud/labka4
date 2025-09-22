import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool showFirstImage = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Discount 20%'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          
          Image.asset(
             'assets/images/1.jpg',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover, 
          ),

         
          Container(
            color: Colors.black.withOpacity(0.5),
          ),

          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'All About Balance',
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
                SizedBox(height: 20),
                Container(
                  color: Colors.blue,
                  height: 100,
                  width: 200,
                  child: Center(
                    child: Text(
                      'AAB proteins',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'WhatsApp: 87752970000',
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.fitness_center_outlined, color: Colors.white),
                  ],
                ),
                SizedBox(height: 20),
                Text(
                  'AAB proteins by BioTechUSA',
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 30),

                
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('SnackBar is shown!')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 202, 48, 99),
                    fixedSize: Size(200, 50),
                  ),
                  child: Text(
                    'Instagram',
                    style: TextStyle(fontSize: 16, color: Colors.yellow),
                  ),
                ),

                SizedBox(height: 10),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SecondScreen()),
                    );
                  },
                  style: TextButton.styleFrom(
                    fixedSize: Size(200, 50),
                    backgroundColor: const Color.fromARGB(0, 2, 0, 109),
                  ),
                  child: Text(
                    'Stock and Price',
                    style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 167, 212, 235)),
                  ),
                ),

                SizedBox(height: 10),

                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      showFirstImage = !showFirstImage;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    fixedSize: Size(200, 50),
                    side: BorderSide(color: Colors.black),
                    backgroundColor: Colors.transparent,
                  ),
                  child: Text(
                    'Whatsapp',
                    style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 2, 182, 11)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Second Screen'),
      ),
      body: Center(child: Text('This is the second screen')),
    );
  }
}
