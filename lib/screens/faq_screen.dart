import 'package:flutter/material.dart';
import 'package:smart_grocery_app/l10n/app_localizations.dart';
import '../services/mock_api.dart';

class FAQScreen extends StatefulWidget {
  @override
  _FAQScreenState createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  late Future<List<FAQItem>> _futureFaqs;

  @override
  void initState() {
    super.initState();
    _futureFaqs = ApiService.getFAQ();
  }

  void _reload() {
    setState(() {
      _futureFaqs = ApiService.getFAQ();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.faqs, style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF2E7D32),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<FAQItem>>(
        future: _futureFaqs,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return _buildError(snapshot.error);
          }
          final faqs = snapshot.data ?? [];
          if (faqs.isEmpty) {
            return _buildEmpty();
          }
          return ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: faqs.length,
            separatorBuilder: (_, __) => SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = faqs[index];
              return Card(
                child: ExpansionTile(
                  title: Text(
                    item.question,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(item.answer),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildError(Object? error) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, color: Colors.redAccent, size: 40),
            SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)!.faqLoadError,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.faqCheckConnection,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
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
            Icon(Icons.help_outline, color: Colors.grey, size: 40),
            SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)!.noFaqs,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}


