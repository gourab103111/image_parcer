import 'package:go_router/go_router.dart';

import '../features/image_parser/presentation/views/capture_screen.dart';
import '../features/image_parser/presentation/views/details_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'capture',
      builder: (context, state) => const CaptureScreen(),
    ),
    GoRoute(
      path: '/details',
      name: 'details',
      builder: (context, state) {
        // Retrieve the image path passed from CaptureScreen
        final imagePath = state.extra as String;
        return DetailsScreen(imagePath: imagePath);
      },
    ),
  ],
);
