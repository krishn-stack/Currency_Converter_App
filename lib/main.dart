//Widget: Building blocks of user-interface, responsible for describing how the application looks like
// runApp function cmg from the above import statement: import 'package:material_ui/material_ui.dart'

import 'package:currency_converter/Material%20Design/currency_converter_material_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

/* Types of Widgets:
1. StatelessWidget: UI related
   State/data is immutable in statelessWidget

2. StatefulWidget: UI related
   State is mutable

3. InheritedWidget
*/

// State: data that determine how the widget should render and how should look like

/* Design Systems:
1. Material Design: Design system created by Google
2. Cupertino Design: Design system created by Apple
*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  /*
key: a class that helps flutter identify and differentiate between widgets.
const is used to declare that this constructor is compile time constant, widget instance created need not be created everytime, create just once
*/

  @override
  Widget build(BuildContext context) {
    //creates widget
    //return const Text('Hello, Krishna!!', textDirection: TextDirection.ltr);

      // MaterialApp allows us to setup navigation for our app

      /*Scaffold: tells the flutter that programmer has used scaffold, so we need to provide user or programmer all the capabilities to add all the material design.

      Gives access to header, footers and everything in a Material Design app
       */
      //home: Scaffold(body: Text('Hello, Krishna!!!')),
    return const MaterialApp(               // Widget Tree
      home: CurrencyConverterMaterialPage(),
    );
  }
}
