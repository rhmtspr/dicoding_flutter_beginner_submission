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
              ParallelogramClipperWidget(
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
                      child: SmallParallelogramWidget(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: FavoriteButton(),
                            ),
                            Center(child: Image.asset('images/bike_2.png')),
                            Text('Road Bike'),
                            Text('PEUGEOT - LR01'),
                            Text('\$999.99'),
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
                              title: 'PEUGEOT - LR01',
                              subtitle: 'Road Bike',
                              price: '\$999.99',
                              imagePath: 'images/helm.png',
                            ),
                          ),
                        );
                      },
                      child: SmallParallelogramWidget(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: FavoriteButton(),
                            ),
                            Center(child: Image.asset('images/helm.png')),
                            Text('Road Bike'),
                            Text('PEUGEOT - LR01'),
                            Text('\$999.99'),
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
