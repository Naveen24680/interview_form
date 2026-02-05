import 'package:flutter/material.dart';

import 'form_data_model.dart';

class FormCard extends StatelessWidget {

  final FormDataModel formData;
  final int index;

  FormCard({super.key, required this.formData, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Form ${index + 1}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
            const Divider(height: 20),

            Text("Name",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 5,),
            TextFormField(
              controller: formData.nameController,
              decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      borderSide: BorderSide(color: Colors.grey.shade200)
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      borderSide: BorderSide(color: Colors.grey.shade400)
                  ),
                  hint: Text('Enter name',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                  )
              ),
            ),
            SizedBox(height: 15,),
            Text("Email",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 5,),
            TextFormField(
              controller: formData.emailController,
              decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      borderSide: BorderSide(color: Colors.grey.shade200)
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      borderSide: BorderSide(color: Colors.grey.shade400)
                  ),
                  hint: Text('Enter Email',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                  )
              ),
            ),
            SizedBox(height: 15,),
            Text("Password",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 5,),
            TextFormField(
              controller: formData.passwordController,
              decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      borderSide: BorderSide(color: Colors.grey.shade200)
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      borderSide: BorderSide(color: Colors.grey.shade400)
                  ),
                  hint: Text('Enter Password',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                  )
              ),
            ),

          ],
        ),
      ),
    );
  }
}
