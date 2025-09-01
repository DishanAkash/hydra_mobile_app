import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class TemperatureLevelMeter extends StatefulWidget {
  const TemperatureLevelMeter({super.key});

  @override
  State<TemperatureLevelMeter> createState() => _TemperatureLevelMeterState();
}

class _TemperatureLevelMeterState extends State<TemperatureLevelMeter> {
  double _currentTemperatureLevel = 0;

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
      if (data.containsKey('temperature')) {
        try {
          double phValue = double.parse(data['temperature'].toString());
          setState(() {
            _currentTemperatureLevel = phValue;
          });
        } catch (e) {
          setState(() {
            _currentTemperatureLevel = 0;
          });
        }
      } else {
        setState(() {
          _currentTemperatureLevel = 0;
        });
      }
    } else {
      setState(() {
        _currentTemperatureLevel = 0; // or any default value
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
                  'Temperature Level',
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
                      maximum: 100,
                      ranges: <GaugeRange>[
                        GaugeRange(startValue: 0, endValue: 10, color: Colors.yellow),
                        GaugeRange(startValue: 10, endValue: 22, color: kGreen),
                        GaugeRange(startValue: 22, endValue: 100, color: Colors.red),
                      ],
                      pointers: <GaugePointer>[
                        NeedlePointer(value: _currentTemperatureLevel),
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
                          "${_currentTemperatureLevel.toStringAsFixed(2)} ∘C",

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
                    _currentTemperatureLevel < 10
                        ? "Good"
                        : _currentTemperatureLevel > 22
                        ? "Bad"
                        : "Healthy",
                    style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: _currentTemperatureLevel < 10
                            ? Colors.yellow
                            : _currentTemperatureLevel > 22
                            ? Colors.red
                            : Colors.green),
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
