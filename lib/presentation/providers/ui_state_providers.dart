import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');
final scrollStateProvider = StateProvider<bool>((ref) => false);
