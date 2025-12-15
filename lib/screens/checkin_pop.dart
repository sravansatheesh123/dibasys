import 'package:flutter/material.dart';
import '../widgets/drop_down.dart';

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  String? selectedProject;
  String? selectedGate;
  String selectedWorkType = "Budget";

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text("Check-in",
            style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.06),
        child: Column(
          children: [
            SizedBox(height: height * 0.02),
            const Text(
              "Select Check-in Type",
              style: TextStyle(color: Colors.white60),
            ),
            SizedBox(height: height * 0.03),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(width * 0.05),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(width * 0.03),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      "assets/img/Group.png",
                      height: height * 0.05,
                    ),
                  ),
                  SizedBox(height: height * 0.03),
                  CustomDropDown(
                    label: "Projects",
                    value: selectedProject,
                    onSelect: (v) => setState(() => selectedProject = v),
                  ),
                  SizedBox(height: height * 0.02),
                  CustomDropDown(
                    label: "Gates",
                    value: selectedGate,
                    onSelect: (v) => setState(() => selectedGate = v),
                  ),
                  SizedBox(height: height * 0.03),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Select Work Type",
                      style: TextStyle(color: Colors.white60),
                    ),
                  ),
                  Row(
                    children: [
                      Radio(
                        value: "Budget",
                        groupValue: selectedWorkType,
                        activeColor: Colors.orange,
                        onChanged: (v) {
                          setState(() => selectedWorkType = v.toString());
                        },
                      ),
                      const Text("Budget",
                          style: TextStyle(color: Colors.white)),
                      Radio(
                        value: "Issue",
                        groupValue: selectedWorkType,
                        activeColor: Colors.orange,
                        onChanged: (v) {
                          setState(() => selectedWorkType = v.toString());
                        },
                      ),
                      const Text("Issue",
                          style: TextStyle(color: Colors.white)),
                    ],
                  ),
                  SizedBox(height: height * 0.04),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context, true);
                    },
                    child: Container(
                      height: height * 0.06,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD38A63),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        "Check-in",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
