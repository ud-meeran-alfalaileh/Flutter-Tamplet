// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_templet/src/core/utils/assets_manager.dart';
// import 'package:flutter_templet/src/data/settings/presentation/setting/setting_cubit.dart';

// class AppLogoHori extends StatelessWidget {
//   final double? width;
//   final double? height;
//   final bool withSpacing;

//   const AppLogoHori({
//     super.key,
//     this.width,
//     this.height,
//     this.withSpacing = true,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SettingCubit, SettingState>(
//       builder: (context, state) {
//         final info = context.read<SettingCubit>().info;
//         final imageUrl = info?.favicon?.url;

//         final logoWidget = imageUrl != null && imageUrl.isNotEmpty
//             ? CachedNetworkImage(
//                 imageUrl: imageUrl,
//                 width: width,
//                 height: height,
//                 errorWidget: (context, url, error) {
//                   return Image.asset(
//                     AppImages.logoH,
//                     width: width,
//                     height: height,
//                   );
//                 },
//               )
//             : Image.asset(AppImages.logoH, width: width, height: height);

//         return Column(
//           children: [if (withSpacing) const SizedBox(height: 0), logoWidget],
//         );
//       },
//     );
//   }
// }

// class ApplogoMain extends StatelessWidget {
//   final double? width;
//   final double? height;
//   final bool withSpacing;

//   const ApplogoMain({
//     super.key,
//     this.width,
//     this.height,
//     this.withSpacing = true,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SettingCubit, SettingState>(
//       builder: (context, state) {
//         final info = context.read<SettingCubit>().info;
//         final imageUrl = info?.logo?.url;

//         if (imageUrl == null || imageUrl.isEmpty) {
//           return Image.asset(AppImages.logoV, width: width, height: height);
//         }

//         return CachedNetworkImage(
//           imageUrl: imageUrl,
//           width: width,
//           height: height,
//           errorWidget: (context, url, error) {
//             return Image.asset(AppImages.logoV, width: width, height: height);
//           },
//         );
//       },
//     );
//   }
// }
