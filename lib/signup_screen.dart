import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  final _formKey = GlobalKey<FormState>();

  // بيانات الحقول
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  // قائمة الحقول
  final List<Map<String, dynamic>> formFields = [
    {'label': 'الاسم الكامل', 'icon': Icons.person, 'type': 'text'},
    {'label': 'البريد الإلكتروني', 'icon': Icons.email, 'type': 'email'},
    {'label': 'كلمة المرور', 'icon': Icons.lock, 'type': 'password'},
    {'label': 'الهاتف', 'icon': Icons.phone, 'type': 'phone'},
    {'label': 'العنوان', 'icon': Icons.location_on, 'type': 'text'},
  ];

  // اختيار صورة
  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ========== AppBar أخضر ==========
      appBar: AppBar(
        title: Text(
          'إنشاء حساب',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
      ),

      // ========== خلفية خضراء فاتحة ==========
      backgroundColor: Colors.green[50],

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // ========== صورة الملف الشخصي ==========
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      color: Colors.green[100],
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.green, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.3),
                          blurRadius: 10,
                        )
                      ],
                    ),
                    child: Stack(
                      children: [
                        if (_selectedImage != null)
                          ClipOval(
                            child: Image.file(
                              _selectedImage!,
                              fit: BoxFit.cover,
                              width: 130,
                              height: 130,
                            ),
                          ),
                        if (_selectedImage == null)
                          Center(
                            child: Icon(
                              Icons.person_add,
                              size: 60,
                              color: Colors.green[800],
                            ),
                          ),
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              size: 20,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // ========== نص اختيار الصورة ==========
                Text(
                  'اضغط لاختيار صورة الملف الشخصي',
                  style: TextStyle(
                    color: Colors.green[800],
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 30),

                // ========== حقول الإدخال بخلفية بيضاء ==========
                ...formFields.map((field) => Container(
                  margin: EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: Colors.white, // خلفية بيضاء
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.1),
                        blurRadius: 5,
                        spreadRadius: 1,
                      )
                    ],
                  ),
                  child: TextFormField(
                    controller: field['type'] == 'text' ? nameController :
                    field['type'] == 'email' ? emailController :
                    field['type'] == 'password' ? passwordController :
                    field['type'] == 'phone' ? phoneController :
                    addressController,
                    decoration: InputDecoration(
                      labelText: field['label'],
                      labelStyle: TextStyle(color: Colors.green[700]),
                      prefixIcon: Icon(field['icon'], color: Colors.green),
                      border: InputBorder.none, // إزالة الحدود الرمادية
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15
                      ),
                      filled: true,
                      fillColor: Colors.transparent, // شفاف
                    ),
                    obscureText: field['type'] == 'password',
                    keyboardType: field['type'] == 'email'
                        ? TextInputType.emailAddress
                        : field['type'] == 'phone'
                        ? TextInputType.phone
                        : TextInputType.text,
                    style: TextStyle(color: Colors.grey[800]),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'هذا الحقل مطلوب';
                      }
                      return null;
                    },
                  ),
                )).toList(),

                SizedBox(height: 30),

                // ========== زر التسجيل أخضر ==========
                Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.3),
                        blurRadius: 10,
                        spreadRadius: 1,
                      )
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Get.back();
                        Get.snackbar(
                          'نجاح',
                          'تم إنشاء الحساب بنجاح',
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    },
                    child: Text(
                      'تسجيل',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // ========== رابط العودة ==========
                TextButton(
                  onPressed: () => Get.back(),
                  child: Text(
                    'لديك حساب بالفعل؟ تسجيل الدخول',
                    style: TextStyle(
                      color: Colors.green[700],
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
