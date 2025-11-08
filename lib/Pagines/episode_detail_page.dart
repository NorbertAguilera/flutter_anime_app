import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Objectes/episode.dart';
import 'package:flutter_application_1/Objectes/server.dart';
import 'package:video_player/video_player.dart';
import 'package:webview_flutter/webview_flutter.dart'; 
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:webview_flutter/webview_flutter.dart';

class EpisodeDetailPage extends StatefulWidget {
  final Episode episode;

  const EpisodeDetailPage({super.key, required this.episode});

  @override
  State<EpisodeDetailPage> createState() => _EpisodeDetailPageState();
}

class _EpisodeDetailPageState extends State<EpisodeDetailPage> {
  List<Server> _servers = [];
  bool _isLoadingServers = true;
  String? _errorMessageServers;
  int _selectedServerIndex = 0;

  VideoPlayerController? _videoController;
  bool _isLoadingVideo = true;
  String? _errorMessageVideo;

  bool _showWebView = false;
  String _webViewUrl = '';

  @override
  void initState() {
    super.initState();
    _loadServers();
  }

  Future<void> _loadServers() async {
    setState(() {
      _isLoadingServers = true;
      _errorMessageServers = null;
    });

    try {
      final servers = await widget.episode.getServers();
      if (servers.isNotEmpty) {
        setState(() {
          _servers = servers;
          _selectedServerIndex = 0;
          _isLoadingServers = false;
        });
        _loadVideo(servers[0].url);
      } else {
        setState(() {
          _isLoadingServers = false;
          _errorMessageServers = 'No s\'han trobat servidors.';
        });
      }
    } catch (e) {
      log('Error carregant servidors: $e');
      setState(() {
        _isLoadingServers = false;
        _errorMessageServers = 'Error: $e';
      });
    }
  }

  Future<void> _loadVideo(String url) async {
    if (_videoController != null) {
      await _videoController!.dispose();
      _videoController = null;
    }

    setState(() {
      _isLoadingVideo = true;
      _errorMessageVideo = null;
      _showWebView = false;
    });

    // Si no és un format suportat directament, mostra WebView
    if (!url.endsWith('.mp4') && !url.contains('.m3u8')) {
      setState(() {
        _showWebView = true;
        _webViewUrl = url;
        _isLoadingVideo = false;
      });
      return;
    }

    _videoController = VideoPlayerController.networkUrl(Uri.parse(url));

    try {
      await _videoController!.initialize();
      await _videoController!.setLooping(true);
      await _videoController!.play();
      setState(() {
        _isLoadingVideo = false;
      });
    } catch (e) {
      log('Error reproduint vídeo: $e');
      setState(() {
        _isLoadingVideo = false;
        _errorMessageVideo = 'No s\'ha pogut reproduir el vídeo.\n$e';
      });
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Episodi ${widget.episode.episode}', style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // 🔹 Pestanyes de servidors
          Container(
            color: Colors.black87,
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: _isLoadingServers
                ? const LinearProgressIndicator(color: Colors.cyan)
                : _errorMessageServers != null
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          _errorMessageServers!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      )
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: _servers.asMap().entries.map((entry) {
                            int index = entry.key;
                            Server server = entry.value;
                            bool selected = index == _selectedServerIndex;

                            return GestureDetector(
                              onTap: () {
                                if (!selected) {
                                  setState(() {
                                    _selectedServerIndex = index;
                                  });
                                  _loadWebView(server.code);
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                  color: selected ? Colors.cyan : Colors.transparent,
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(color: Colors.white24),
                                ),
                                child: Text(
                                  server.server,
                                  style: TextStyle(
                                    color: selected ? Colors.black : Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
          ),
          Expanded(
            child: _webViewUrl.isNotEmpty && Uri.tryParse(_webViewUrl)?.hasScheme == true
                ? WebViewWidget(
                    controller: WebViewController()
                      ..loadRequest(Uri.parse(_webViewUrl)),
                  )
                : Center(child: Text('URL no vàlida o buida: $_webViewUrl')),
                
          ),
        ],
      ),
    );
  }
  
  void _loadWebView(String url) {
    setState(() {
      _webViewUrl = url;
      _showWebView = true;
    });
  }
}
