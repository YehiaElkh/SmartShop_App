import 'package:flutter/material.dart';
import '../utils/log.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Historique des actions'),
        actions: [
          if (Log.actions.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete_sweep),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Effacer l\'historique'),
                    content: Text(
                      'Voulez-vous vraiment effacer tout l\'historique ?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Annuler'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          setState(() => Log.clear());
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: Text('Effacer'),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: Log.actions.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 100, color: Colors.grey[300]),
                  SizedBox(height: 16),
                  Text(
                    'Aucune action enregistrée',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: Log.actions.length,
              itemBuilder: (context, index) {
                final action = Log.actions[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(
                        context,
                      ).primaryColor.withOpacity(0.1),
                      child: Icon(
                        Icons.history,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    title: Text(action, style: TextStyle(fontSize: 14)),
                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        setState(() => Log.remove(index));
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: Log.actions.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Statistiques'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total d\'actions: ${Log.actions.length}'),
                        SizedBox(height: 8),
                        Text(
                          'Première action: ${Log.actions.last}',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              icon: Icon(Icons.bar_chart),
              label: Text('Stats'),
            )
          : null,
    );
  }
}
