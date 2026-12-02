import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';

// Holds the current logged-in user
final authProvider = StateProvider<User?>((ref) => null);