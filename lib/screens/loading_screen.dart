import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LoadingScreen')),
      body: const Center(child: Text('LoadingScreen')),
    );
  }
}

// class LoadingScreen extends StatelessWidget {
//   final String? message;
//   final String imageUrl;

//   const LoadingScreen({
//     super.key,
//     this.message,
//     this.imageUrl =
//         'https://cdn.pixabay.com/animation/2023/10/08/03/19/03-19-26-213_256.gif',
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.network(
//               imageUrl,
//               height: 150,
//               width: 150,
//               fit: BoxFit.contain,
//               loadingBuilder: (context, child, loadingProgress) {
//                 if (loadingProgress == null) return child;
//                 return const CircularProgressIndicator(
//                   color: Colors.blueAccent,
//                 );
//               },
//               errorBuilder: (context, error, stackTrace) =>
//                   const Icon(Icons.broken_image, size: 100, color: Colors.grey),
//             ),
//             const SizedBox(height: 30),
//             const CircularProgressIndicator(
//               color: Colors.blueAccent,
//               strokeWidth: 4,
//             ),
//             const SizedBox(height: 20),
//             Text(
//               message ?? 'Cargando...',
//               style: const TextStyle(
//                 fontSize: 18,
//                 color: Colors.black87,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
