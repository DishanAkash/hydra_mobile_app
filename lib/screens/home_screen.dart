import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/dialogs/info_dialog.dart';
import 'package:hydra/screens/conductivity_level_meter.dart';
import 'package:hydra/screens/flow_value_meter.dart';
import 'package:hydra/screens/ph_meter.dart';
import 'package:hydra/screens/tds_level_meter.dart';
import 'package:hydra/screens/temperature_level_meter.dart';
import 'package:hydra/screens/turbidity_level_meter.dart';
import 'package:hydra/widgets/appbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseReference _databaseReference = FirebaseDatabase.instance.ref();

  late Map<String, dynamic> sensorData = {};

  @override
  void initState() {
    super.initState();
    _databaseReference.child('sensors').onValue.listen((event) {
      final dataSnapshot = event.snapshot;
      if (dataSnapshot.exists) {
        setState(() {
          sensorData = Map<String, dynamic>.from(dataSnapshot.value as Map);
        });
      }
    });
  }

  bool isGoodCondition = true;

  Color _getContainerColor() {
    double? phValue = double.tryParse(sensorData['ph value']?.toString() ?? '');
    double? turbidity = double.tryParse(sensorData['turbidity']?.toString() ?? '');
    double? tdsValue = double.tryParse(sensorData['tds Value']?.toString() ?? '');
    double? temperature = double.tryParse(sensorData['temperature']?.toString() ?? '');
    double? conductivity = double.tryParse(sensorData['conductivity']?.toString() ?? '');

    if (phValue != null && (phValue < 6.5 || phValue > 8.5)) {
      isGoodCondition = false;
      return Colors.red;
    }
    if (turbidity != null && turbidity >= 5) {
      isGoodCondition = false;
      return Colors.red;
    }
    if (tdsValue != null && tdsValue >= 500) {
      isGoodCondition = false;
      return Colors.red;
    }
    if (temperature != null && (temperature < 10 || temperature > 28)) {
      isGoodCondition = false;
      return Colors.red;
    }
    if (conductivity != null && conductivity >= 400) {
      isGoodCondition = false;
      return Colors.red;
    }
    isGoodCondition = true;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    Color containerColor = _getContainerColor();
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: kHorizontalPadding,
          vertical: kVerticalPadding,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Status:',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: kDarkGrey,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Online',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: kGreen,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 135,
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => const InfoDialog(),
                            );
                          },
                          child: Image.asset(
                            kInfoIcon,
                            color: kWhite,
                          ),
                        ),
                      ]),
                      Text(
                        isGoodCondition ? "Good Condition" : "Bad Condition",
                        style: GoogleFonts.inter(
                          color: kWhite,
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        isGoodCondition ? "Healthy For Consumption" : "Not Healthy For Consumption",
                        style: GoogleFonts.inter(
                          color: kWhite,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              _buildSensorCard(
                title: 'pH Value',
                value: sensorData['ph value']?.toString() ?? '...',
                unit: 'pH',
              ),
              _buildSensorCard(
                title: 'Turbidity',
                value: sensorData['turbidity']?.toString() ?? '...',
                unit: 'NTU',
              ),
              _buildSensorCard(
                title: 'TDS',
                value: sensorData['tds Value']?.toString() ?? '...',
                unit: 'ppm',
              ),
              _buildSensorCard(
                title: 'Temperature',
                value: sensorData['temperature']?.toString() ?? '...',
                unit: '∘C',
              ),
              _buildSensorCard(
                title: 'Conductivity',
                value: sensorData['conductivity']?.toString() ?? '...',
                unit: 'µs/cm',
              ),
              _buildSensorCard(
                title: 'Flow',
                value: sensorData['flow Rate']?.toString() ?? '...',
                unit: 'mlpm',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSensorCard({
    required String title,
    required String value,
    required String unit,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (title == "pH Value") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PHMeterScreen(),
                    ),
                  );
                } else if (title == "Turbidity") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TurbidityMeterScreen(),
                    ),
                  );
                } else if (title == "TDS") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TdsLevelMeterScreen(),
                    ),
                  );
                } else if (title == "Conductivity") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ConductivityLevelMeter(),
                    ),
                  );
                } else if (title == "Temperature") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TemperatureLevelMeter(),
                    ),
                  );
                } else if (title == "Flow") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WaterFlowLevel(),
                    ),
                  );
                }
              },
              child: Container(
                decoration: ShapeDecoration(
                  color: kWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  shadows: const [
                    BoxShadow(
                      color: Color(0x3F000000),
                      blurRadius: 3,
                      offset: Offset(1, 1),
                      spreadRadius: 0,
                    )
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          color: kDarkBlue,
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Container(
                        height: 40,
                        width: 130,
                        decoration: BoxDecoration(
                          color: kLowGrey,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Center(
                          child: Text(
                            '$value $unit',
                            style: GoogleFonts.inter(
                              color: kBlack,
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
