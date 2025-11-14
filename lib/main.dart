import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart'; 

void main() {
  runApp(MaterialApp(
    home: MyHomePage(),
  ));
}

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});
  final String title = 'Tian Jin 25/26';
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: StepperExample(formKey: _formKey),
    );
  }
}

class StepperExample extends StatefulWidget {
  final GlobalKey<FormBuilderState> formKey;

  StepperExample({required this.formKey});

  @override
  _StepperExampleState createState() => _StepperExampleState();
}

class _StepperExampleState extends State<StepperExample> {
  int _currentStep = 0;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    List<Step> steps = [
      Step(
        title: Text('Pers.'),
        content: Column(
          children: [
            Text('Personal', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Pulsa "Contact" o pulsa el botón de "Continue".'),
          ],
        ),
        isActive: _currentStep >= 0,
      ),
      Step(
        title: Text('Contact'),
        content: Column(
          children: [
            Text('Contact', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Pulsa "Upload" o pulsa el botón de "Continue".'),
          ],
        ),
        isActive: _currentStep >= 1,
      ),
      Step(
        title: Text('Upload'),
        content: FormBuilder(
          key: widget.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email, color: Colors.blue),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _addressController,
                decoration: InputDecoration(
                  labelText: 'Address',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.home, color: Colors.blue),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _mobileController,
                decoration: InputDecoration(
                  labelText: 'Telefono Móvil',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone, color: Colors.blue),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
        isActive: _currentStep >= 2,
        state: _currentStep == 2 ? StepState.indexed : StepState.complete,
      ),
    ];

    return Stepper(
      type: StepperType.horizontal,
      currentStep: _currentStep,
      steps: steps,
      onStepContinue: () {
        if (_currentStep < steps.length - 1) {
          setState(() => _currentStep += 1);
        } else {
          String email = _emailController.text.isEmpty ? 'No email entered' : _emailController.text;
          String address = _addressController.text.isEmpty ? 'No address entered' : _addressController.text;
          String mobile = _mobileController.text.isEmpty ? 'No mobile number entered' : _mobileController.text;

          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              title: Row(
                children: [Icon(Icons.check_circle, color: Colors.green), SizedBox(width: 8), Text('Submission Completed')],
              ),
              content: Text('Email: $email\nAddress: $address\nMobile No: $mobile', style: TextStyle(fontSize: 16)),
              actions: [ElevatedButton(onPressed: () => Navigator.of(context).pop(), child: Text('Close'))],
            ),
          );
        }
      },
      onStepCancel: () {
        if (_currentStep > 0) setState(() => _currentStep -= 1);
      },
      onStepTapped: (int step) => setState(() => _currentStep = step),
      controlsBuilder: (context, details) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: details.onStepContinue, child: Text('CONTINUE')),
            SizedBox(width: 8),
            TextButton(onPressed: details.onStepCancel, child: Text('CANCEL')),
          ],
        );
      },
    );
  }
}
