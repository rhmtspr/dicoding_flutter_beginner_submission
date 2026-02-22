import 'package:dicoding_flutter_beginner_app/pages/detail_page.dart';
import 'package:dicoding_flutter_beginner_app/wigets/favorite_button.dart';
import 'package:dicoding_flutter_beginner_app/wigets/parallelogram_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choose Your Bike'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Parallelogram(
                gradient: const LinearGradient(
                  colors: [Color(0xFF282828), Color(0xFF191919)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                child: Image.asset('images/bike_1.png'),
              ),
              // SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailPage(
                              title: 'PEUGEOT - LR01',
                              subtitle: 'Road Bike',
                              price: '\$999.99',
                              imagePath: 'images/bike_2.png',
                            ),
                          ),
                        );
                      },
                      child: Parallelogram(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF282828), Color(0xFF191919)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: FavoriteButton(),
                            ),
                            Center(child: Image.asset('images/bike_2.png')),
                            Text(
                              'Road Bike',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                            Text('PEUGEOT - LR01'),
                            Text(
                              '\$999.99',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DetailPage(
                              title: 'PUOGUT - PT03',
                              subtitle: 'Road Bike',
                              price: '\$799.99',
                              imagePath: 'images/helm.png',
                            ),
                          ),
                        );
                      },
                      child: Parallelogram(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF282828), Color(0xFF191919)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: FavoriteButton(),
                            ),
                            Center(child: Image.asset('images/helm.png')),
                            Text(
                              'Wild Helm',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                            Text('LEMROU - LM02'),
                            Text(
                              '\$999.99',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
