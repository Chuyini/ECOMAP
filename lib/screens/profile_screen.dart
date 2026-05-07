import 'package:flutter/material.dart';
import '../services/db_services.dart';
import 'package:kevin_p_2/services/shared_preferences.dart';


class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _user;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final email = await getUserSession(); // lee el email guardado
    if (email != null) {
      // busca el usuario en la DB usando el email

      final res = await  DBService.isUser(email);
      print("Email en sesión: $email");

      if (res != null) {

        print("DB en sesión: $res");
        setState(() {
          _user = res;
        });
      }
    }
  }

  void _logout() async {
    await clearUserSession(); // limpia la sesión
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = const Color(0xFFFF6F00);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Bienvenido al Perfil",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          if (_user != null) ...[

            Card(
              elevation: 4,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: Icon(Icons.person, color: Colors.orange),
                title: Text(
                  "Datos completos",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Text("$_user"),
              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: Icon(Icons.email, color: Colors.blue),
                title: Text(
                  "Email",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Text("${_user!['email']}"),
              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: Icon(Icons.badge, color: Colors.green),
                title: Text(
                  "ID",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Text("${_user!['id']}"),
              ),
            ),
          ] else

            Text("Cargando usuario...", style: TextStyle(
              color: accentColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: _logout,
            child: Text(
              "Cerrar Sesión",
              style: TextStyle(
                color: accentColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

}
