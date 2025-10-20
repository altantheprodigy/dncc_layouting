import 'package:dncc2/pertemuan3/container.dart';
import 'package:flutter/material.dart';

class ReuseAppBar extends StatelessWidget {
  const ReuseAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pertemuan 3', style: TextStyle(color: Colors.blue)),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back),
          color: Colors.blue,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert),
            color: Colors.blue,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            ReuseContainer(),
            Padding(padding: EdgeInsets.symmetric(vertical: 15)),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
              onPressed: () {},
              child: Text(
                "test button",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(padding: EdgeInsets.symmetric(vertical: 15)),
            Icon(Icons.home, size: 50, color: Colors.brown),
            Padding(padding: EdgeInsets.symmetric(vertical: 15)),
            // Image.asset('assets/placeholder-image.png')
          ],
        ),
      ),
    );
  }
}
