import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../utils/log.dart';
import 'settings_page.dart';
import 'history_page.dart';

class ProfilePage extends StatefulWidget {
  final Function onThemeToggle;

  const ProfilePage({Key? key, required this.onThemeToggle}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late UserProfile _userProfile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
    Log.add('Ouverture page Profil');
  }

  Future<void> _loadUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userProfile = UserProfile.fromPrefs({
        'name': prefs.getString('name'),
        'email': prefs.getString('email'),
        'phone': prefs.getString('phone'),
        'city': prefs.getString('city'),
        'filiere': prefs.getString('filiere'),
        'etablissement': prefs.getString('etablissement'),
      });
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text('Mon Profil')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Mon Profil'),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () => _showEditDialog(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            SizedBox(height: 20),
            _buildInfoSection(),
            SizedBox(height: 20),
            _buildMenuSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF009688), Color(0xFF00BCD4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 60, color: Color(0xFF009688)),
            ),
          ),
          SizedBox(height: 16),
          Text(
            _userProfile.name,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            _userProfile.filiere,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildInfoTile(
            icon: Icons.email,
            title: 'Email',
            subtitle: _userProfile.email,
          ),
          Divider(height: 1),
          _buildInfoTile(
            icon: Icons.phone,
            title: 'Téléphone',
            subtitle: _userProfile.phone,
          ),
          Divider(height: 1),
          _buildInfoTile(
            icon: Icons.location_on,
            title: 'Ville',
            subtitle: _userProfile.city,
          ),
          Divider(height: 1),
          _buildInfoTile(
            icon: Icons.school,
            title: 'Établissement',
            subtitle: _userProfile.etablissement,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Theme.of(context).primaryColor),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildMenuSection() {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildMenuTile(
            icon: Icons.settings,
            title: 'Paramètres',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      SettingsPage(onThemeToggle: widget.onThemeToggle),
                ),
              );
            },
          ),
          Divider(height: 1),
          _buildMenuTile(
            icon: Icons.history,
            title: 'Historique des actions',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HistoryPage()),
              );
            },
          ),
          Divider(height: 1),
          _buildMenuTile(
            icon: Icons.help_outline,
            title: 'Aide & Support',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Contactez-nous: support@smartshop.ma')),
              );
            },
          ),
          Divider(height: 1),
          _buildMenuTile(
            icon: Icons.info_outline,
            title: 'À propos',
            onTap: () => _showAboutDialog(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).primaryColor),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _showEditDialog() {
    final nameController = TextEditingController(text: _userProfile.name);
    final emailController = TextEditingController(text: _userProfile.email);
    final phoneController = TextEditingController(text: _userProfile.phone);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Modifier mes informations'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Nom',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: 'Téléphone',
                  prefixIcon: Icon(Icons.phone),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString('name', nameController.text);
              await prefs.setString('email', emailController.text);
              await prefs.setString('phone', phoneController.text);
              Navigator.pop(context);
              _loadUserProfile();
              Log.add('Profil modifié');
            },
            child: Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'SmartShop',
      applicationVersion: '1.0.0',
      applicationIcon: Icon(
        Icons.shopping_bag,
        size: 48,
        color: Color(0xFF009688),
      ),
      children: [
        Text('Application de e-commerce moderne développée avec Flutter.'),
        SizedBox(height: 8),
        Text('© 2025 SmartShop. Tous droits réservés.'),
      ],
    );
  }
}
