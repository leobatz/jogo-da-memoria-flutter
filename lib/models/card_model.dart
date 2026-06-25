class CardModel {
  String value;
  bool isFlipped;
  bool isMatched;

  CardModel({
    required this.value,
    this.isFlipped = false,
    this.isMatched = false,
  });
}