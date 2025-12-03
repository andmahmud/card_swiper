import 'package:flutter/material.dart';
import 'example_card.dart';
import 'example_candidate_model.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Example()));
}

class Example extends StatefulWidget {
  const Example({super.key});

  @override
  State<Example> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<Example> {
  final CardSwiperController controller = CardSwiperController();

  final cards = candidates.map((e) => ExampleCard(candidate: e)).toList();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(
                child: CardSwiper(
                  controller: controller,
                  cardsCount: cards.length,
                  onSwipe: _onSwipe,
                  onUndo: _onUndo,
                  numberOfCardsDisplayed: 3,
                  backCardOffset: const Offset(40, 40),
                  padding: const EdgeInsets.all(20),
                  cardBuilder:
                      (
                        context,
                        index,
                        horizontalThresholdPercentage,
                        verticalThresholdPercentage,
                      ) => cards[index],
                ),
              ),
              // const SizedBox(height: 10),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     FloatingActionButton(
              //       onPressed: controller.undo,
              //       child: const Icon(Icons.rotate_left),
              //     ),
              //     FloatingActionButton(
              //       onPressed: () => controller.swipe(CardSwiperDirection.left),
              //       child: const Icon(Icons.arrow_left),
              //     ),
              //     FloatingActionButton(
              //       onPressed: () => controller.swipe(CardSwiperDirection.right),
              //       child: const Icon(Icons.arrow_right),
              //     ),
              //     FloatingActionButton(
              //       onPressed: () => controller.swipe(CardSwiperDirection.top),
              //       child: const Icon(Icons.arrow_upward),
              //     ),
              //     FloatingActionButton(
              //       onPressed: () => controller.swipe(CardSwiperDirection.bottom),
              //       child: const Icon(Icons.arrow_downward),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  bool _onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) {
    debugPrint(
      'Card $previousIndex swiped to ${direction.name}. Now card $currentIndex is on top.',
    );
    return true;
  }

  bool _onUndo(
    int? previousIndex,
    int currentIndex,
    CardSwiperDirection direction,
  ) {
    debugPrint(
      'Undo! Card $currentIndex was previously swiped to ${direction.name}.',
    );
    return true;
  }
}
