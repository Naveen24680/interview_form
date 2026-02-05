import 'package:flutter/material.dart';

class FormDataPage extends StatelessWidget {
  final List formData;
  const FormDataPage({super.key, required this.formData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent.shade100,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.white,)
        ),
        title: const Text(
          "Form Page",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
        ),
      ),
      body: ListView.builder(
        itemCount: formData.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final data = formData[index];
          return _formCard(data, index);
        },
      ),
    );
  }

  Widget _formCard(dynamic data, int index) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Form ${index + 1}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 20),
            _dataCard(
              icon: Icons.person,
              label: "Name",
              value: data['name'],
            ),
            _dataCard(
              icon: Icons.email,
              label: "Email",
              value: data['email'],
            ),
            _dataCard(
              icon: Icons.lock,
              label: "Password",
              value: data['password'],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dataCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.deepPurple),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 12, color: Colors.black),
                children: [
                  TextSpan(
                    text: "$label: ",
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  TextSpan(
                    text: value,
                    style: const TextStyle(fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
