import 'package:flutter/material.dart';
import 'package:modelhandling/controller/user_controller.dart';
import 'package:modelhandling/model/user.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final controller = UserController();
  List<User> users = [];

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void loadUser() async {
    final data = await controller.getUsers();
    setState(() => users = data);
  }

  void addUser() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty) return;
    final newUser = User(
      name: _nameController.text,
      email: _emailController.text,
    );
    await controller.addUser(newUser);
    _nameController.clear();
    _emailController.clear();
    loadUser();
  }

  void deleteUser(int id) async {
    await controller.deleteUser(id);
    loadUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 30),
              _buildTextField(controller: _nameController, label: 'Name'),
              SizedBox(height: 10),
              _buildTextField(controller: _emailController, label: 'Email'),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => addUser(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shadowColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  ),
                ),
                child: Text('Add User'),
              ),
              Divider(),
              Text(
                'USERS',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return ListTile(
                      title: Text('Name: ${user.name}'),
                      subtitle: Text('Email: ${user.email}'),
                      trailing: IconButton(
                        onPressed: () => deleteUser(user.id!),
                        icon: Icon(Icons.delete),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    String? label,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          label: Text(label ?? 'Textfield'),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.blue),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
