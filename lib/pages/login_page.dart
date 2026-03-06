import 'package:flutter/material.dart';
import 'package:pertemuan_widget/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // -- Untuk Logika --
  // ---- Logika Statefull
  bool _isFav = true;
  void _toggleFavorite() {
    setState(() {
      _isFav = !_isFav;
    });
  }

  // ---- Logika Form Input
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  void _handleLogin(String username) {
    // if(_usernameController.text.isEmpty || _passwordController.text.isEmpty){
    //   ScaffoldMessenger.of(
    //     context,
    //   ).showSnackBar(
    //     SnackBar(content: Text("Field Wajib terisi")));
    // }

    // ! Logika Bener
    if (_usernameController.text == "123" &&
        _passwordController.text == "123") {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(content: Text("Berhasil Masuk")));

      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context) => HomePage(username: username))
      );
      
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red, 
          content: Text("Gagal!")
        ),
      );
    }
  }

  // -- Untuk Build --
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Whatsapp test',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Card(
              color: Colors.white,
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Image.asset('assets/images/miayam.jpeg'),
                    SizedBox(height: 16),

                    // -- Icon ---
                    IconButton(
                      onPressed: _toggleFavorite,
                      icon: Icon(
                        Icons.favorite,
                        color: _isFav ? Colors.red : Colors.grey,
                      ),
                    ),
                    SizedBox(height: 20),

                    // -- Username Input --
                    TextField(
                      controller: _usernameController,
                      decoration: InputDecoration(
                        hintText: 'Username',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // -- Password Input --
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: 'Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                    ),

                    SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      // -- Tombol Login --
                      child: ElevatedButton(
                        onPressed: (){
                          _handleLogin(_usernameController.text);
                        },
                        child: Text('Login'),
                      ),
                    ),

                    // -- Tulisan Lupa Password --
                    TextButton(
                      onPressed: () {},
                      child: Text('Forgot password?'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
