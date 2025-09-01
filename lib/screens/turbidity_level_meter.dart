import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class TurbidityMeterScreen extends StatefulWidget {
  const TurbidityMeterScreen({super.key});

  @override
  State createState() => _TurbidityMeterScreenState();
}

class _TurbidityMeterScreenState extends State<TurbidityMeterScreen> {
  double _currentTurbidityLevel = 0;

  @override
  void initState() {
    super.initState();
    _fetchTurbidityValue();
  }

  Future<void> _fetchTurbidityValue() async {
    final databaseReference = FirebaseDatabase.instance.ref();
    final DatabaseEvent event = await databaseReference.child('sensors').once();
    final DataSnapshot snapshot = event.snapshot;

    if (snapshot.value != null) {
      final data = snapshot.value as Map<dynamic, dynamic>;
      if (data.containsKey('turbidity')) {
        try {
          double phValue = double.parse(data['turbidity'].toString());
          setState(() {
            _currentTurbidityLevel = phValue;
          });
        } catch (e) {
          // print('Error parsing pH value: $e');
          setState(() {
            _currentTurbidityLevel = 0;
          });
        }
      } else {
        //  print('pH value not found in the database');
        setState(() {
          _currentTurbidityLevel = 0;
        });
      }
    } else {
      // print('Database snapshot is null');
      setState(() {
        _currentTurbidityLevel = 0; // or any default value
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        showTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: kHorizontalPadding,
            vertical: kVerticalPadding,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Turbidity Level',
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 40,),
                Container(
                  decoration: ShapeDecoration(
                    color: kWhite,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: kGrey,
                      ),
                    ),
                  ),
                  child: SfRadialGauge(axes: <RadialAxis>[
                    RadialAxis(
                      minimum: 0,
                      maximum: 30,
                      ranges: <GaugeRange>[
                        GaugeRange(startValue: 0, endValue: 1, color: kGreen),
                        GaugeRange(startValue: 1, endValue: 5, color: Colors.yellow),
                        GaugeRange(startValue: 5, endValue: 30, color: Colors.red),
                      ],
                      pointers: <GaugePointer>[
                        NeedlePointer(value: _currentTurbidityLevel),
                      ],
                    )
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: Center(
                    child: Container(
                      height: 60,
                      width: 200,
                      decoration: ShapeDecoration(
                        color: kWhite,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(color: kGrey)),
                      ),
                      child: Center(
                        child: Text(
                          "${_currentTurbidityLevel.toStringAsFixed(2)} NTU",
                          style: GoogleFonts.inter(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20,),
                Center(
                  child: Text(
                    _currentTurbidityLevel < 1 ? "Healthy" :
                    _currentTurbidityLevel > 5 ? "Bad" :
                    "Good",
                    style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w500, color: _currentTurbidityLevel < 1 ? kGreen : _currentTurbidityLevel > 5 ? Colors.red : Colors.yellow),
                  ),
                ),
                const SizedBox(height: 100,),
                CustomSubmitButton(
                  title: 'Refresh',
                  color: kDarkBlue,
                  titleColor: kWhite,
                  onTap: () {
                    _fetchTurbidityValue();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
