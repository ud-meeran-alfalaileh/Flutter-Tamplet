// import 'package:flutter_templet/src/config/localization/language/languages.dart';
// import 'package:flutter_templet/src/config/sizes/size_box_extension.dart';
// import 'package:flutter_templet/src/config/sizes/sizes.dart';
// import 'package:flutter_templet/src/core/utils/app_colors.dart';
// import 'package:flutter_templet/src/core/utils/extension_navigator.dart';
// import 'package:flutter_templet/src/view/auth/main_auth_page.dart';
// import 'package:flutter_templet/src/view/main/main_screen.dart';
// import 'package:material_ui/material_ui.dart';

// class WhoAreYouScreen extends StatelessWidget {
//   const WhoAreYouScreen({super.key});

//   Widget _buildBrandLogoHeader(BuildContext context, Languages local) {
//     return Column(
//       children: [
//         authLogoHeader(context),
//         const SizedBox(height: 8),
//         // App motto container utilizing localized keys for "خدمات لوجستية وتوصيل ذكي"
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
//           decoration: BoxDecoration(
//             color: AppColors.primary.withValues(alpha: 0.1),
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Text(
//             local.appMotto, // Dynamic App Motto localized key
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.bold,
//               color: AppColors.secondary.withValues(alpha: 0.85),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     Languages? local = Languages.of(context);

//     return Scaffold(
//       // Matching background to the clean modern grey-blue slate texture from AppColors
//       backgroundColor: const Color(0xFFF8FAFC),
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 24.0,
//                 vertical: 20.0,
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: <Widget>[
//                   _buildBrandLogoHeader(context, local!),
//                   (context.screenHeight * 0.06).kH,

//                   Text(
//                     local.welcome.toUpperCase(),
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 2,
//                       color: AppColors.mainText,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     local.whoAreYou,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 26,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.secondary,
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   // A subtle separator representing the modern winding road
//                   Container(
//                     width: 40,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: AppColors.primary,
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),
//                   (context.screenHeight * 0.05).kH,

//                   SelectionButton(
//                     title: local.storeOwnerTitle, // "صاحب متجر / تاجر"
//                     subtitle: local
//                         .storeOwnerSubtitle, // "طلب كابتن وتوصيل طلبات متجرك وشحناتك"
//                     icon: Icons.storefront_outlined,
//                     isPrimary: true, // Uses primary theme purple gradient
//                     onTap: () {
//                       context.push(const MainAuthPage(type: UserTpye.company));
//                     },
//                   ),
//                   const SizedBox(height: 18),

//                   SelectionButton(
//                     title: local.deliveryCaptainTitle, // "كابتن توصيل (سائق)"
//                     subtitle: local
//                         .deliveryCaptainSubtitle, // "سجل ككابتن ومباشرة توصيل شحنات المتاجر"
//                     icon: Icons.delivery_dining_outlined,
//                     isPrimary: false, // Uses sophisticated outlined design
//                     onTap: () {
//                       context.push(const MainAuthPage(type: UserTpye.delivery));
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class SelectionButton extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final IconData icon;
//   final bool isPrimary;
//   final VoidCallback onTap;

//   const SelectionButton({
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.isPrimary,
//     required this.onTap,
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(28),
//         gradient: isPrimary
//             ? const LinearGradient(
//                 colors: [
//                   Color(0xff241a36), // Deep royal purple background
//                   Color(0xff8a46ff), // Electric primary purple gradient top
//                 ],
//                 begin: Alignment.bottomRight,
//                 end: Alignment.topLeft,
//               )
//             : null,
//         color: isPrimary ? null : Colors.white,
//         border: isPrimary
//             ? null
//             : Border.all(color: AppColors.borderColor, width: 2),
//         boxShadow: [
//           BoxShadow(
//             color: isPrimary
//                 ? const Color(0xff8a46ff).withValues(alpha: 0.2)
//                 : Colors.black.withValues(alpha: 0.02),
//             blurRadius: 18,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(28),
//           splashColor: (isPrimary ? Colors.white : AppColors.primary)
//               .withValues(alpha: 0.1),
//           highlightColor: Colors.transparent,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 22.0,
//               vertical: 18.0,
//             ),
//             child: Row(
//               children: <Widget>[
//                 Container(
//                   width: 52,
//                   height: 52,
//                   decoration: BoxDecoration(
//                     color: isPrimary
//                         ? Colors.white.withValues(alpha: 0.15)
//                         : AppColors.primary.withValues(alpha: 0.1),
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     icon,
//                     size: 28,
//                     color: isPrimary ? Colors.white : AppColors.secondary,
//                   ),
//                 ),
//                 const SizedBox(width: 16),

//                 /* Fixed layout logic: Vertical Text Stack for dynamic title + subtitle */
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         title,
//                         style: TextStyle(
//                           color: isPrimary ? Colors.white : AppColors.secondary,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           height: 1.2,
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         subtitle,
//                         style: TextStyle(
//                           color: isPrimary
//                               ? Colors.white.withValues(alpha: 0.7)
//                               : AppColors.mainText,
//                           fontSize: 11,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 /* Elegant directional chevron */
//                 Container(
//                   width: 32,
//                   height: 32,
//                   decoration: BoxDecoration(
//                     color: isPrimary
//                         ? Colors.white.withValues(alpha: 0.1)
//                         : AppColors.background,
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     Icons.arrow_forward_ios_rounded,
//                     size: 14,
//                     color: isPrimary ? Colors.white : AppColors.secondary,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
