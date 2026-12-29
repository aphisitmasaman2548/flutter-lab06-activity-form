import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ลงทะเบียนกิจกรรม',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ActivityRegisterForm(),
    );
  }
}

class ActivityRegisterForm extends StatefulWidget {
  const ActivityRegisterForm({super.key});

  @override
  State<ActivityRegisterForm> createState() => _ActivityRegisterFormState();
}

class _ActivityRegisterFormState extends State<ActivityRegisterForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _detailController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  final List<String> _activityTypes = [
    'กิจกรรมบังคับ',
    'กิจกรรมเลือก',
    'บำเพ็ญประโยชน์',
  ];

  String? _selectedType;
  String _selectedMode = 'Onsite';
  final List<String> _selectedSkills = [];
  bool _isUrgent = false;
  DateTime? _selectedDate;

  @override
  void dispose() {
    _nameController.dispose();
    _detailController.dispose();
    _locationController.dispose();
    _emailController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(2030),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      debugPrint('ชื่อกิจกรรม: ${_nameController.text}');
      debugPrint('รายละเอียดกิจกรรม: ${_detailController.text}');
      debugPrint('สถานที่จัดกิจกรรม: ${_locationController.text}');
      debugPrint('อีเมล์ผู้สมัคร: ${_emailController.text}');
      debugPrint('ประเภทกิจกรรม: $_selectedType');
      debugPrint('รูปแบบการเข้าร่วม: $_selectedMode');
      debugPrint('ทักษะที่ได้รับ: $_selectedSkills');
      debugPrint('กิจกรรมเร่งด่วน: $_isUrgent');
      debugPrint('วันที่จัดกิจกรรม: ${_dateController.text}');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('บันทึกข้อมูลสำเร็จ')),
      );
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _nameController.clear();
    _detailController.clear();
    _locationController.clear();
    _emailController.clear();
    _dateController.clear();

    setState(() {
      _selectedType = null;
      _selectedMode = 'Onsite';
      _selectedSkills.clear();
      _isUrgent = false;
      _selectedDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ลงทะเบียนกิจกรรม')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณาระบุชื่อกิจกรรม';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _detailController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'รายละเอียดกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณาระบุรายละเอียดกิจกรรม';
                  }
                  if (value.trim().length < 10) {
                    return 'รายละเอียดกิจกรรมต้องมีความยาวอย่างน้อย 10 ตัวอักษร';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'สถานที่จัดกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณาระบุสถานที่จัดกิจกรรม';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'อีเมล์ผู้สมัคร',
                  hintText: 'student_id@tsu.ac.th',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณาระบุอีเมล์ผู้สมัคร';
                  }
                  final emailRegExp = RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  );
                  if (!emailRegExp.hasMatch(value.trim())) {
                    return 'รูปแบบอีเมล์ไม่ถูกต้อง';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'ประเภทกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                items: _activityTypes.map((String type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedType = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'กรุณาเลือกประเภทกิจกรรม';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const Text('รูปแบบการเข้าร่วม:'),
              RadioGroup<String>(
                groupValue: _selectedMode,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedMode = value;
                    });
                  }
                },
                child: const Column(
                  children: [
                    RadioListTile<String>(
                      value: 'Onsite',
                      title: Text('Onsite'),
                    ),
                    RadioListTile<String>(
                      value: 'Online',
                      title: Text('Online'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text('ทักษะที่ได้รับ (เลือกได้มากกว่า 1):'),
              CheckboxListTile(
                title: const Text('ทักษะผู้นำ'),
                value: _selectedSkills.contains('Leadership'),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _selectedSkills.add('Leadership');
                    } else {
                      _selectedSkills.remove('Leadership');
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('ทักษะจิตอาสา'),
                value: _selectedSkills.contains('Volunteer'),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _selectedSkills.add('Volunteer');
                    } else {
                      _selectedSkills.remove('Volunteer');
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('ทักษะดิจิทัล'),
                value: _selectedSkills.contains('Digital Literacy'),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _selectedSkills.add('Digital Literacy');
                    } else {
                      _selectedSkills.remove('Digital Literacy');
                    }
                  });
                },
              ),
              SwitchListTile(
                title: const Text('กิจกรรมเร่งด่วน'),
                value: _isUrgent,
                onChanged: (bool value) {
                  setState(() {
                    _isUrgent = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: () => _pickDate(context),
                decoration: const InputDecoration(
                  labelText: 'วันที่จัดกิจกรรม',
                  prefixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาเลือกวันที่จัดกิจกรรม';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      child: const Text('บันทึกข้อมูล'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _resetForm,
                      child: const Text('ล้างข้อมูล'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
