// login_screen.dart
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailctrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _hidepsword = true;

  @override
  void dispose() {
    _emailctrl.dispose(); // ✅ prevent memory leak
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildBody());
  }

  Widget _buildBody() {
    final bg =
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOc1D7KFRX9rRA9RMJzPZGs8sCcF-8Zw0k3w&s";
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        image: DecorationImage(image: NetworkImage(bg), fit: BoxFit.cover),
      ),
      child: _buildPanel(),
    );
  }

  Widget _buildPanel() {
    return Container(
      constraints: BoxConstraints(maxWidth: 600),
      padding: EdgeInsets.all(8),
      alignment: Alignment.center,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildEmailTextField(),
              SizedBox(height: 8),
              _buildPasswordTextField(),
              _buildLoginButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmailTextField() {
    return TextFormField(
      controller: _emailctrl,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.email),
        hintText: "Enter Email",
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.9),
      ),
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      validator: (text) {
        if (text == null || text.isEmpty) {
          return "Email cannot be blank";
        } else if (!EmailValidator.validate(text)) {
          return "Email format is wrong";
        }
        return null;
      },
    );
  }

  Widget _buildPasswordTextField() {
    return TextFormField(
      controller: _passwordCtrl,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.lock),
        hintText: "Enter password",
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.9),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              _hidepsword = !_hidepsword;
            });
          },
          icon: Icon(_hidepsword ? Icons.visibility : Icons.visibility_off),
        ),
      ),
      obscureText: _hidepsword,
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) => _handleLogin(),
      validator: (text) {
        if (text == null || text.isEmpty) {
          return "Password cannot be blank";
        } else if (text.length < 4) {
          return "Password must be at least 4 characters";
        }
        return null;
      },
    );
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      if (_emailctrl.text.trim() == "ratana@gmail.com" &&
          _passwordCtrl.text == "1234") {
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => MainScreen()));
      } else {
        _showMessage(context, "Login Failed");
      }
    }
  }

  Widget _buildLoginButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.maxFinite,
        child: FilledButton(onPressed: _handleLogin, child: Text("LOGIN")),
      ),
    );
  }
}

void _showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(text),
      action: SnackBarAction(
        label: "DONE",
        onPressed: ScaffoldMessenger.of(context).hideCurrentSnackBar,
      ),
    ),
  );
}
