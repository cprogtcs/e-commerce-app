/// Plain immutable view-model for a single review entry rendered by the
/// reviews screen. Holds only the presentation data the card needs.
class ReviewEntry {
  const ReviewEntry({
    required this.name,
    required this.date,
    required this.body,
    this.rating = 5,
  });

  final String name;
  final String date;
  final String body;
  final int rating;
}
