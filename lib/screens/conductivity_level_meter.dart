import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class ConductivityLevelMeter extends StatefulWidget {
  const ConductivityLevelMeter({super.key});

  @override
  State<ConductivityLevelMeter> createState() => _ConductivityLevelMeterState();
}

class _ConductivityLevelMeterState extends State<ConductivityLevelMeter> {
  double _currentConductivityLevel = 0;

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
      if (data.containsKey('conductivity')) {
        try {
          double phValue = double.parse(data['conductivity'].toString());
          setState(() {
            _currentConductivityLevel = phValue;
          });
        } catch (e) {
          // print('Error parsing pH value: $e');
          setState(() {
            _currentConductivityLevel = 0;
          });
        }
      } else {
        //  print('pH value not found in the database');
        setState(() {
          _currentConductivityLevel = 0;
        });
      }
    } else {
      // print('Database snapshot is null');
      setState(() {
        _currentConductivityLevel = 0; // or any default value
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
                  'Conductivity Level',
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
                      maximum: 1000,
                      ranges: <GaugeRange>[
                        GaugeRange(startValue: 0, endValue: 400, color: kGreen),
                        GaugeRange(startValue: 400, endValue: 1000, color: Colors.red),
                      ],
                      pointers: <GaugePointer>[
                        NeedlePointer(value: _currentConductivityLevel),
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
                          "${_currentConductivityLevel.toStringAsFixed(2)} µs/cm",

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
                    _currentConductivityLevel < 400 ? "Good" :
                    "Bad",
                    style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w500, color: _currentConductivityLevel < 400  ? Colors.green : Colors.red),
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
