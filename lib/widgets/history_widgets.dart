import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_pref/generated/l10n.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  _HistoryScreenState createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, String>> historyItems = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final historyStrings = prefs.getStringList('history') ?? [];

      setState(() {
        historyItems = historyStrings.map((item) {
          final parts = item.split('|');
          return {
            'action': parts.length > 0 ? parts[0] : '',
            'timestamp': parts.length > 1 ? parts[1] : '',
            'details': parts.length > 2 ? parts[2] : '',
          };
        }).toList();
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _saveHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final historyStrings = historyItems.map((item) {
        return '${item['action']}|${item['timestamp']}|${item['details']}';
      }).toList();
      await prefs.setStringList('history', historyStrings);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).failedToSaveHistory)),
      );
    }
  }

  Future<void> _addHistoryItem(String action, String details) async {
    final timestamp = DateTime.now().toString().substring(0, 19);
    setState(() {
      historyItems.insert(0, {
        'action': action,
        'timestamp': timestamp,
        'details': details,
      });
      // Keep only last 50 items
      if (historyItems.length > 50) {
        historyItems = historyItems.take(50).toList();
      }
    });
    await _saveHistory();
  }

  Future<void> _clearHistory() async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(S.of(context).clearHistory),
          content: Text(S.of(context).areYouSureClearHistory),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(S.of(context).cancel),
            ),
            ElevatedButton(
              onPressed: () async {
                setState(() {
                  historyItems.clear();
                });
                await _saveHistory();
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(S.of(context).historyCleared)),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text(S.of(context).clear),
            ),
          ],
        );
      },
    );
  }

  String _formatTimestamp(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inMinutes < 1) {
        return S.of(context).justNow;
      } else if (difference.inHours < 1) {
        return '${difference.inMinutes}${S.of(context).mAgo}';
      } else if (difference.inDays < 1) {
        return '${difference.inHours}${S.of(context).hAgo}';
      } else {
        return '${difference.inDays}${S.of(context).dAgo}';
      }
    } catch (e) {
      return timestamp;
    }
  }

  IconData _getActionIcon(String action) {
    switch (action.toLowerCase()) {
      case 'added':
      case 'أضيف':
        return Icons.add_circle;
      case 'removed':
      case 'أزيل':
        return Icons.remove_circle;
      case 'updated':
      case 'حُدث':
        return Icons.edit;
      case 'viewed':
      case 'عُرض':
        return Icons.visibility;
      case 'shared':
      case 'شُورك':
        return Icons.share;
      default:
        return Icons.history;
    }
  }

  Color _getActionColor(String action) {
    switch (action.toLowerCase()) {
      case 'added':
      case 'أضيف':
        return Colors.green;
      case 'removed':
      case 'أزيل':
        return Colors.red;
      case 'updated':
      case 'حُدث':
        return Colors.orange;
      case 'viewed':
      case 'عُرض':
        return Colors.blue;
      case 'shared':
      case 'شُورك':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).history),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        actions: [
          if (historyItems.isNotEmpty)
            IconButton(
              onPressed: _clearHistory,
              icon: const Icon(Icons.clear_all),
              tooltip: S.of(context).clearHistory,
            ),
          IconButton(
            onPressed: () => _addHistoryItem(
              S.of(context).added,
              S.of(context).sampleItemForDemonstration,
            ),
            icon: const Icon(Icons.add),
            tooltip: S.of(context).addSampleHistory,
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : historyItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    S.of(context).noHistoryYet,
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    S.of(context).yourActivityWillAppearHere,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: historyItems.length,
              itemBuilder: (context, index) {
                final item = historyItems[index];
                final action = item['action'] ?? '';
                final timestamp = item['timestamp'] ?? '';
                final details = item['details'] ?? '';

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 4.0),
                  child: ListTile(
                    leading: Icon(
                      _getActionIcon(action),
                      color: _getActionColor(action),
                    ),
                    title: Text(
                      action,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (details.isNotEmpty)
                          Text(details, style: const TextStyle(fontSize: 14)),
                        const SizedBox(height: 4),
                        Text(
                          _formatTimestamp(timestamp),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          historyItems.removeAt(index);
                        });
                        _saveHistory();
                      },
                      tooltip: S.of(context).removeItem,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
