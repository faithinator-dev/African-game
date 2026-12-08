import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter/material.dart';

/// Consistent illustrated character portraits. DiceBear portraits are cached
/// on device after the first successful fetch; initials remain available offline.
class CharacterPortrait extends StatelessWidget {
  static final CacheManager _portraitCache = CacheManager(Config('empireCharacterPortraits', stalePeriod: const Duration(days: 3650), maxNrOfCacheObjects: 500));
  const CharacterPortrait({super.key, required this.seed, this.size=56});
  final String seed;
  final double size;

  String get _imageUrl =>
      'https://api.dicebear.com/9.x/lorelei/png?seed=${Uri.encodeComponent(seed)}&backgroundColor=18231f,26352b,35483a';

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(size * .28),
    child: SizedBox(
      width:size,height:size,
      child:CachedNetworkImage(
        imageUrl:_imageUrl,
        cacheManager:_portraitCache,
        cacheKey:'empire-character-${seed.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'),'_')}',
        fit:BoxFit.cover,
        placeholder:(context,url)=>_fallback(),
        errorWidget:(context,url,error)=>_fallback(),
      ),
    ),
  );

  Widget _fallback()=>Container(
    width:size,height:size,
    alignment:Alignment.center,
    decoration:const BoxDecoration(gradient:LinearGradient(colors:[Color(0xFF35483A),Color(0xFF17221D)])),
    child:Text(seed.trim().isEmpty?'?':seed.trim().substring(0,1).toUpperCase(),
      style:TextStyle(color:const Color(0xFFD8B56D),fontSize:size*.38,fontWeight:FontWeight.w800)),
  );
}
