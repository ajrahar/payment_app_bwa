import 'package:flutter/material.dart';
import 'package:payment_app_bwa/theme.dart';

void main() {
  runApp(const PaymentApps());
}

class PaymentApps extends StatefulWidget {
  const PaymentApps({super.key});

  @override
  State<PaymentApps> createState() => _PaymentAppsState();
}

class _PaymentAppsState extends State<PaymentApps> {
  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    Widget option(int index, String title, String subtitle, String pricing) {
      return GestureDetector(
        onTap: () => setState(() {
          selectedIndex = index;
        }),
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(
              color: selectedIndex == index ? bluecolor : greycolor,
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  selectedIndex == index
                      ? Image.asset(
                          'assets/check_two.png',
                          width: 18,
                          height: 18,
                        )
                      : Image.asset('assets/check.png', width: 18, height: 18),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: planTextStyle),
                      Text(subtitle, style: desTextStyle),
                    ],
                  ),
                  SizedBox(width: 91),
                  Text(pricing, style: priceTextStyle),
                ],
              ),
            ],
          ),
        ),
      );
    }

    Widget button() {
      return Column(
        children: [
          Container(
            width: 311,
            height: 51.23,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: bluecolor,
                minimumSize: const Size(327, 57),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(71),
                ),
              ),
              onPressed: () {},
              child: Text('Checkout Now', style: buttonTextStyle),
            ),
          ),
        ],
      );
    }

    Widget header() {
      return Padding(
        padding: const EdgeInsets.only(top: 50, left: 32, right: 32),
        child: Column(
          children: [
            Center(
              child: Image.asset(
                'assets/icon_one.png',
                width: 267,
                height: 200,
              ),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Upgrade to',
                  style: titleTextStyle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(width: 6),
                Text('Pro', style: proTextStyle, textAlign: TextAlign.center),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Go unlock all features and\nbuild your own business bigger',
              style: subtitleTextStyle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: backgroundcolor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              header(),
              SizedBox(height: 50),
              option(0, 'Monthly', 'Good for starting up', '\$20'),
              option(1, 'Quarterly', 'Focusing on building', '\$55'),
              option(2, 'Yearly', 'Steady company', '\$220'),
              SizedBox(height: 50),
              selectedIndex != -1 ? button() : SizedBox(),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
