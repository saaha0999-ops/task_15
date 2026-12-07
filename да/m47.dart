import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: WebTabsScreen()));
class ExternalWebView extends StatefulWidget {
  final String url;
  const ExternalWebView(this.url);
  @override
  State<ExternalWebView> createState() => _ExternalWebViewState();
}
class _ExternalWebViewState extends State<ExternalWebView> {
  int _scrolls = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _scrolls++),
      child: Container(color: Colors.blueGrey.shade100, alignment: Alignment.center, child: Text('${widget.url}\nНажатий внутри страницы: $_scrolls', textAlign: TextAlign.center)),
    );
  }
}
class WebTabsScreen extends StatefulWidget {
  const WebTabsScreen({super.key});
  @override
  State<WebTabsScreen> createState() => _WebTabsScreenState();
}
class _WebTabsScreenState extends State<WebTabsScreen> {
  final List<String> _urls = ['https://flutter.dev', 'https://dart.dev'];
  int _selected = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вкладки браузера'),
        actions: [IconButton(icon: const Icon(Icons.swap_horiz), onPressed: () => setState(() => _urls.insert(0, _urls.removeLast())))],
      ),
      body: Column(
        children: [
          Row(
            children: [
              for (int i = 0; i < _urls.length; i++)
                Expanded(child: TextButton(key: ValueKey('tab_${_urls[i]}'), onPressed: () => setState(() => _selected = i), child: Text(_urls[i]))),
            ],
          ),
          Expanded(
            child: Stack(
              children: [
                for (int i = 0; i < _urls.length; i++)
                  KeyedSubtree(
                    key: ValueKey(_urls[i]),
                    child: Offstage(offstage: i != _selected, child: ExternalWebView(_urls[i])),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
