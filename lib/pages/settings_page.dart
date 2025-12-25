import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/log.dart';
import 'api_products_page.dart';

class SettingsPage extends StatefulWidget {
  final Function onThemeToggle;

  const SettingsPage({Key? key, required this.onThemeToggle}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  double _textSize = 14.0;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    Log.add('Ouverture page Paramètres');
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('darkMode') ?? false;
      _notificationsEnabled = prefs.getBool('notifications') ?? true;
      _textSize = prefs.getDouble('textSize') ?? 14.0;
    });
  }

  Future<void> _savePreference(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Paramètres')),
      body: ListView(
        children: [
          _buildSectionHeader('Apparence'),
          _buildSwitchTile(
            icon: Icons.dark_mode,
            title: 'Mode sombre',
            subtitle: 'Activer le thème sombre',
            value: _isDarkMode,
            onChanged: (value) {
              setState(() => _isDarkMode = value);
              _savePreference('darkMode', value);
              widget.onThemeToggle();
              Log.add('Mode sombre ${value ? "activé" : "désactivé"}');
            },
          ),
          _buildSliderTile(
            icon: Icons.text_fields,
            title: 'Taille du texte',
            subtitle: 'Ajuster la taille de la police',
            value: _textSize,
            min: 12.0,
            max: 20.0,
            divisions: 8,
            onChanged: (value) {
              setState(() => _textSize = value);
              _savePreference('textSize', value);
            },
          ),
          Divider(),
          _buildSectionHeader('Notifications'),
          _buildSwitchTile(
            icon: Icons.notifications,
            title: 'Notifications',
            subtitle: 'Recevoir des notifications push',
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() => _notificationsEnabled = value);
              _savePreference('notifications', value);
              Log.add('Notifications ${value ? "activées" : "désactivées"}');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    value
                        ? 'Notifications activées'
                        : 'Notifications désactivées',
                  ),
                ),
              );
            },
          ),
          Divider(),
          _buildSectionHeader('API & Données'),
          _buildMenuTile(
            icon: Icons.api,
            title: 'Tester l\'API',
            subtitle: 'Connexion aux services externes',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ApiProductsPage()),
              );
            },
          ),
          _buildMenuTile(
            icon: Icons.cloud_sync,
            title: 'Synchroniser les données',
            subtitle: 'Mettre à jour depuis le cloud',
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Row(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(width: 16),
                      Text('Synchronisation...'),
                    ],
                  ),
                  content: Text('Veuillez patienter...'),
                ),
              );
              Future.delayed(Duration(seconds: 2), () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Synchronisation terminée ✓'),
                    backgroundColor: Colors.green,
                  ),
                );
              });
            },
          ),
          Divider(),
          _buildSectionHeader('Compte'),
          _buildMenuTile(
            icon: Icons.lock_outline,
            title: 'Changer le mot de passe',
            onTap: () => _showPasswordDialog(),
          ),
          _buildMenuTile(
            icon: Icons.delete_outline,
            title: 'Effacer les données',
            titleColor: Colors.red,
            onTap: () => _showClearDataDialog(),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Version 1.0.0',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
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
      title: Text(title),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12)),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }

  Widget _buildSliderTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required Function(double) onChanged,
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
      title: Text(title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(subtitle, style: TextStyle(fontSize: 12)),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            label: '${value.toInt()}',
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Color? titleColor,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (titleColor ?? Theme.of(context).primaryColor).withOpacity(
            0.1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: titleColor ?? Theme.of(context).primaryColor),
      ),
      title: Text(title, style: TextStyle(color: titleColor)),
      subtitle: subtitle != null
          ? Text(subtitle, style: TextStyle(fontSize: 12))
          : null,
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _showPasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Changer le mot de passe'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Ancien mot de passe',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Nouveau mot de passe',
                prefixIcon: Icon(Icons.lock),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Mot de passe modifié avec succès')),
              );
            },
            child: Text('Confirmer'),
          ),
        ],
      ),
    );
  }

  void _showClearDataDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning, color: Colors.orange),
            SizedBox(width: 12),
            Text('Attention'),
          ],
        ),
        content: Text(
          'Êtes-vous sûr de vouloir effacer toutes les données ? Cette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              Navigator.pop(context);
              Log.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Toutes les données ont été effacées'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('Effacer'),
          ),
        ],
      ),
    );
  }
}
