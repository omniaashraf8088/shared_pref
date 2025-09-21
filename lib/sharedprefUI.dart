import 'package:flutter/material.dart';
import 'shared_pref_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefHelper.init();
  runApp(MaterialApp(home: SharedPrefUI()));
}

class SharedPrefUI extends StatefulWidget {
  @override
  _SharedPrefUIState createState() => _SharedPrefUIState();
}

class _SharedPrefUIState extends State<SharedPrefUI> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  final SharedPrefHelper prefHelper = SharedPrefHelper();
  String result = '';

  @override
  void initState() {
    super.initState();
    _initSharedPreferences();
  }

  Future<void> _initSharedPreferences() async {
    await SharedPrefHelper.init();
  }

  void saveData() async {
    String name = nameController.text.trim();
    String city = cityController.text.trim();
    int? age = int.tryParse(ageController.text.trim());

    if (name.isEmpty || age == null || city.isEmpty) {
      setState(() {
        result = 'Please enter valid name, age, and city.';
      });
      return;
    }

    await prefHelper.saveUserData(name, age, city);
    setState(() {
      result = 'Data saved successfully!';
    });
  }

  void loadData() async {
    final data = await prefHelper.loadUserData();

    nameController.text = data['name'] ?? '';
    ageController.text = data['age']?.toString() ?? '';
    cityController.text = data['city'] ?? '';

    setState(() {
      result =
          'Name: ${data['name'] ?? "N/A"}\n'
          'Age: ${data['age']?.toString() ?? "N/A"}\n'
          'City: ${data['city'] ?? "N/A"}';
    });
  }

  void clearData() async {
    await prefHelper.clearUserData();
    nameController.clear();
    ageController.clear();
    cityController.clear();
    setState(() {
      result = 'Data cleared.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Row(
          children: [
            Text(
              ' Shared Pref',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            IconButton(
              icon: Icon(Icons.star_rate, color: Colors.white),
              onPressed: () {
                
              }
              
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: ageController,
              decoration: InputDecoration(labelText: 'Age'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: cityController,
              decoration: InputDecoration(labelText: 'City'),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  width: 90,
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 219, 209, 209),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onPressed: saveData,
                    child: Text(
                      'Save',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ),
                SizedBox(
                  width: 90,
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 219, 209, 209),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    onPressed: loadData,
                    child: Text(
                      'Load',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ),
                SizedBox(
                  width: 90,
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 219, 209, 209),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onPressed: clearData,
                    child: Text(
                      'Clear',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              result,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
     // drawer: ,
    );
  }
}
