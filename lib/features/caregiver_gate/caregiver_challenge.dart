import 'dart:math';

class CaregiverChallenge {
  const CaregiverChallenge({required this.left, required this.right});

  final int left;
  final int right;

  int get answer => left + right;

  factory CaregiverChallenge.generate(Random random) {
    return CaregiverChallenge(
      left: 12 + random.nextInt(8),
      right: 8 + random.nextInt(10),
    );
  }
}
