import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class TdsLevelMeterScreen extends StatefulWidget {
  const TdsLevelMeterScreen({super.key});

  @override
  State<TdsLevelMeterScreen> createState() => _TdsLevelMeterScreenState();
}

class _TdsLevelMeterScreenState extends State<TdsLevelMeterScreen> {
  double _currentTdsLevel = 0;

  @override
  void initState() {
    super.initState();
    _fetchPHValue();
  }

  Future<void> _fetchPHValue() async {
    final databaseReference = FirebaseDatabase.instance.ref();
    final DatabaseEvent event = await databaseReference.child('sensors').once();
    final DataSnapshot snapshot = event.snapshot;

    if (snapshot.value != null) {
      final data = snapshot.value as Map<dynamic, dynamic>;
      if (data.containsKey('tds Value')) {
        try {
          double phValue = double.parse(data['tds Value'].toString());
          setState(() {
            _currentTdsLevel = phValue;
          });
        } catch (e) {
          // print('Error parsing pH value: $e');
          setState(() {
            _currentTdsLevel = 0;
          });
        }
      } else {
        //  print('pH value not found in the database');
        setState(() {
          _currentTdsLevel = 0;
        });
      }
    } else {
      // print('Database snapshot is null');
      setState(() {
        _currentTdsLevel = 0; // or any default value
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
                  'TDS Level',
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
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
                      maximum: 1200,
                      ranges: <GaugeRange>[
                        GaugeRange(startValue: 0, endValue: 500, color: kGreen),
                        GaugeRange(startValue: 500, endValue: 900, color: Colors.yellow),
                        GaugeRange(startValue: 900, endValue: 1200, color: Colors.red),
                      ],
                      pointers: <GaugePointer>[
                        NeedlePointer(value: _currentTdsLevel),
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
                         "${_currentTdsLevel.toStringAsFixed(2)} ppm",
                          style: GoogleFonts.inter(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Center(
                  child: Text(
                    _currentTdsLevel < 250
                        ? "Healthy"
                        : _currentTdsLevel > 500
                            ? "Bad"
                            : "Good",
                    style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: _currentTdsLevel < 250
                            ? Colors.green
                            : _currentTdsLevel > 500
                                ? Colors.yellow
                                : Colors.red),
                  ),
                ),
                const SizedBox(
                  height: 100,
                ),
                CustomSubmitButton(
                  title: 'Refresh',
                  color: kDarkBlue,
                  titleColor: kWhite,
                  onTap: () {
                    _fetchPHValue();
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
