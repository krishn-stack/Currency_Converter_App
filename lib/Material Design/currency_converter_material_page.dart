import 'package:material_ui/material_ui.dart';

/* 1. Create a variable that stores the converted currency value
   2. Create a function that multiplies the given value by current rate of 1 USD = INR
   3. Store the value in the variable that we created
   4. Display the variable
 */

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() => _CurrencyConverterMaterialPage();
}

class _CurrencyConverterMaterialPage extends State<CurrencyConverterMaterialPage>{
  late double result = 0;
  final TextEditingController textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.amber,
        width: 2.0,
      ),
      borderRadius: BorderRadius.all(
        Radius.circular(100),
      ),
    );

    const prefixDollarIcon = Icon(Icons.attach_money,
      color: Colors.white70,
      fontWeight: FontWeight.w200,
    );

    const prefixINRIcon = Icon(Icons.currency_rupee,
      color: Colors.white70,
      fontWeight: FontWeight.w200,
      size: 40.0,
    );

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Currency Converter'),
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 30.0,
          color: Colors.amber,
        ),
      ),
      body: Center(    // Center takes the whole space of screen while Column just takes a vertical line.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              prefixINRIcon,
              const SizedBox(width: 8),
              Text('${result != 0 ? result.toStringAsFixed(2) : 0}',
                  style: TextStyle(
                  letterSpacing: 5,
                  height: 2.5,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  ),
                ),
              ],
            ),

            //Padding, Container
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: textEditingController,
                style: TextStyle(
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  /*label: Text('Enter Amount in \$USD: ', style: TextStyle(
                                       //   color: Colors.white,
                                       ),),
                                       */
                  /*labelText: 'Enter Amount in \$USD: ',
                                       labelStyle: TextStyle(
                                         color: Colors.white,
                                       ),
                                       */

                  // Both does the same thing
                  prefixIcon: prefixDollarIcon,
                  prefixIconColor: Colors.white70,
                  hintText: 'Enter Amount in USD: ',
                  hintStyle: TextStyle(
                    color: Colors.white70,
                  ),
                  filled: true,
                  fillColor: Colors.white10,
                  focusedBorder: border,
                  enabledBorder: border,
                ),

                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ),


            SizedBox(
              height: 5.0,
            ),

            //button: 1. raised  2. appears like a text
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: () {
                setState(() {
                  result = double.parse(textEditingController.text) * 92.94;
                });
              },
                style: ButtonStyle(       //TextButton/ElevatedButton.styleFrom() can also be used to prevent writing WidgetStatePropertyAll
                  elevation: WidgetStatePropertyAll(15),
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.amber),
                  foregroundColor: WidgetStatePropertyAll(Colors.black),
                  maximumSize: WidgetStatePropertyAll(
                    Size(double.infinity, 50),
                  ),
                ),
                child: Text('Convert',
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),

            /* 2.
                           Padding(
                             padding: const EdgeInsets.all(8.0),
                             child: TextButton(onPressed: (){
                               /*
                               if(kDebugMode) {
                                 print('Submitted !'); // can be used as print over here so that we are not needed to mess with lints in analysis.yaml
                               }
                               */
                               debugPrint('Submitted !');
                             },
                               style: const ButtonStyle(
                                 backgroundColor: WidgetStatePropertyAll(Colors.amber),
                                 foregroundColor: WidgetStatePropertyAll(Colors.black),
                                 maximumSize: WidgetStatePropertyAll(
                                   Size(double.infinity, 50),
                                 ),
                               ),
                               child: Text('Convert',
                                   style: TextStyle(
                                     fontStyle: FontStyle.italic,
                                     fontSize: 20,
                                     fontWeight: FontWeight.w800,
                                   ),
                               ),
                             ),
                           ),
                           */
          ],
        ),
      ),
    );
  }
}

// class CurrencyConverterMaterialPagee extends StatelessWidget{
//   const CurrencyConverterMaterialPagee({super.key});
//
//   TextEditingController? get textEditingController => null;
/*
Widget build(BuildContext context):
It is a class provided by flutter which tells the flutter framework that currency converter material page is present over here in the widget tree not anywhere else.

Basically telling the location of the of this currency converter material page in the widget tree and every time you extend a stateless/statefull wwidget, you will have access to build contrast and every widget has that.
*/
