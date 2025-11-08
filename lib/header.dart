import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final void Function(String title) onSearch;

  const Header({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      color: Colors.blueGrey[900],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 100.0),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 300),
                child: TextField(
                  controller: _controller,
                  onSubmitted: (value) {
                    onSearch(value); // Quan prem enter
                  },
                  decoration: InputDecoration(
                    hintText: 'New search...',
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                    prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.7)),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.send, color: Colors.white),
                      onPressed: () {
                        onSearch(_controller.text); // Quan prem la icona de buscar
                      },
                    ),
                    filled: true,
                    fillColor: Colors.blueGrey[700],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
