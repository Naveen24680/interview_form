import 'package:flutter/material.dart';
import 'package:interview_form/form_card.dart';
import 'package:interview_form/form_data_model.dart';
import 'package:interview_form/form_data_page.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {

  List<FormDataModel> forms = [FormDataModel()];

  void addFormData() {
    setState(() {
      forms.add(FormDataModel());
    });
  }

  void nextPage() {
    List<Map<String, String>> data = [];

    for(var formData in forms) {
      data.add({
        'name': formData.nameController.text.trim(),
        'email': formData.emailController.text.trim(),
        'password': formData.passwordController.text.trim(),
      });
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => FormDataPage(formData: data),));

  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent.shade100,
        title: Text("Form Page",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
        ),
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: List.generate(
              forms.length,
                  (index) => FormCard(
                formData: forms[index],
                index: index,
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.grey.shade100,
        padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
                onPressed: () {
                  addFormData();
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateColor.resolveWith((states) => Colors.grey.shade300,),
                    minimumSize: WidgetStatePropertyAll(Size(size.width * .95, 40))
                ),
                child: Text('ADD',
                  style: TextStyle(
                    fontSize: 14,
                     color: Colors.white,
                    fontWeight: FontWeight.bold
                  ),
                )
            ),
            SizedBox(height: 10.0,),
            ElevatedButton(
                onPressed: nextPage,
                style: ButtonStyle(
                    backgroundColor: WidgetStateColor.resolveWith((states) => Colors.orange.shade300,),
                  minimumSize: WidgetStatePropertyAll(Size(size.width * .95, 40))
                ),
                child: Text('Save',
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                  ),
                )
            )
          ],
        ),
      ),
    );
  }
}
