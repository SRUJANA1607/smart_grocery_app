import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_grocery_app/l10n/app_localizations.dart';
import '../services/mock_api.dart';

class AlertsScreen extends StatefulWidget {
  @override
  _AlertsScreenState createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  late Future<List<AlertItem>> _futureAlerts;

  @override
  void initState() {
    super.initState();
    _futureAlerts = ApiService.getAlerts();
  }

  void _reload() {
    setState(() {
      _futureAlerts = ApiService.getAlerts();
    });
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays <= 7) return '${diff.inDays}d ago';
    return DateFormat('yMMMd • HH:mm').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.alerts, style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF2E7D32),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<AlertItem>>(
        future: _futureAlerts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return _buildError();
          }
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return _buildEmpty();
          }
          return ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => SizedBox(height: 8),
            itemBuilder: (context, index) {
              final a = items[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color(0x332E7D32),
                    child: Icon(Icons.notifications, color: Color(0xFF2E7D32)),
                  ),
                  title: Text(a.title, style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4),
                      Text(a.description),
                      SizedBox(height: 6),
                      Text(
                        _formatTime(a.timestamp),
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, color: Colors.redAccent, size: 40),
            SizedBox(height: 12),
            Text(AppLocalizations.of(context)!.alertsLoadError, textAlign: TextAlign.center),
            SizedBox(height: 6),
            Text(AppLocalizations.of(context)!.alertsCheckConnection, textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
            SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _reload,
              icon: Icon(Icons.refresh),
              label: Text(AppLocalizations.of(context)!.retry),
              style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF2E7D32)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.notifications_off, color: Colors.grey, size: 40),
            SizedBox(height: 12),
            Text(AppLocalizations.of(context)!.noAlerts)
          ],
        ),
      ),
    );
  }
}
