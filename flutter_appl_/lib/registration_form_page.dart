import 'package:flutter/material.dart';
import 'services/api_service.dart'; // ✅ Import the API service

class RegistrationFormPage extends StatefulWidget {
  @override
  _RegistrationFormPageState createState() => _RegistrationFormPageState();
}

class _RegistrationFormPageState extends State<RegistrationFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _illnessController = TextEditingController();

  // Palette
  final Color blue = const Color(0xFF476EAE);
  final Color turquoise = const Color(0xFF48B3AF);
  final Color lightGreen = const Color(0xFFA7E399);
  final Color yellow = const Color(0xFFF6FF99);

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
        backgroundColor: turquoise,
        elevation: 0,
      ),
      backgroundColor: blue.withOpacity(0.05),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Create Your Account",
              style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold, color: blue),
            ),
            const SizedBox(height: 10),
            Text(
              "Fill in your details below to get started with the Smart Safety Bracelet.",
              style: TextStyle(fontSize: 14, color: blue.withOpacity(0.7)),
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25)),
              shadowColor: turquoise.withOpacity(0.4),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildTextField(
                          controller: _nameController,
                          label: "Full Name",
                          icon: Icons.person),
                      const SizedBox(height: 20),
                      _buildTextField(
                          controller: _emailController,
                          label: "Email",
                          icon: Icons.email),
                      const SizedBox(height: 20),
                      _buildTextField(
                          controller: _ageController,
                          label: "Age",
                          icon: Icons.cake,
                          keyboardType: TextInputType.number),
                      const SizedBox(height: 20),
                      _buildTextField(
                        controller: _illnessController,
                        label: "Description of Illness",
                        icon: Icons.medical_services,
                        maxLines: 5,
                      ),
                      const SizedBox(height: 40),
                      _isLoading
                          ? CircularProgressIndicator(
                              color: turquoise,
                            )
                          : GestureDetector(
                              onTap: _submitForm,
                              child: Container(
                                width: double.infinity,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 18),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  gradient: LinearGradient(
                                    colors: [turquoise, lightGreen],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: turquoise.withOpacity(0.5),
                                      blurRadius: 10,
                                      offset: Offset(0, 5),
                                    )
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    "Submit",
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: blue),
                                  ),
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TextField builder
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: (value) =>
          value == null || value.isEmpty ? "Please enter $label" : null,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: blue),
        labelText: label,
        labelStyle: TextStyle(color: blue.withOpacity(0.7)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: turquoise, width: 2),
        ),
        filled: true,
        fillColor: yellow.withOpacity(0.3),
        contentPadding:
            EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      ),
    );
  }

  // Submit form using ApiService
  void _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final result = await ApiService.registerUser(
      name: _nameController.text,
      email: _emailController.text,
      age: _ageController.text,
      illness: _illnessController.text,
    );

    setState(() => _isLoading = false);

    if (result['success']) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Success"),
          content: Text("Registration successful!"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Error"),
          content: Text(result['message'] ?? "Something went wrong"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        ),
      );
    }
  }
}
