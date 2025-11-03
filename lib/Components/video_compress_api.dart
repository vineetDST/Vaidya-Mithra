import 'dart:io';
import 'package:video_compress/video_compress.dart';
import 'package:image_picker/image_picker.dart';

class VideoCompressApi{

  static Future<MediaInfo?> compressVideo(File file) async {
    try {
      await VideoCompress.setLogLevel(0);
      return VideoCompress.compressVideo(
        file.path,
        quality: VideoQuality.LowQuality,
        includeAudio: true,
        deleteOrigin: true,
      );
    }
    catch(e){
      VideoCompress.cancelCompression();
    }
  }

















  static Future<MediaInfo?> compressVideoToLowQuality(XFile file) async {
    try{
      await VideoCompress.setLogLevel(0);

      return VideoCompress.compressVideo(
        file.path,
        quality: VideoQuality.LowQuality,
        includeAudio: false,
      );
    } catch (e) {
      VideoCompress.cancelCompression();
    }
    return null;

  }

  Future<MediaInfo?> compressVideoToMediumQuality(XFile file) async {
    try{
      await VideoCompress.setLogLevel(0);

      return VideoCompress.compressVideo(
        file.path,
        quality: VideoQuality.MediumQuality,
        includeAudio: false,
      );
    } catch (e) {
      VideoCompress.cancelCompression();
    }
    return null;

  }

  Future<MediaInfo?> compressVideoToHighestQuality(XFile file) async {
    try{
      await VideoCompress.setLogLevel(0);

      return VideoCompress.compressVideo(
        file.path,
        quality: VideoQuality.HighestQuality,
        includeAudio: false,
      );
    } catch (e) {
      VideoCompress.cancelCompression();
    }
    return null;

  }

  Future<MediaInfo?> compressVideoToDefaultQuality(XFile file) async {
    try{
      await VideoCompress.setLogLevel(0);

      return VideoCompress.compressVideo(
        file.path,
        quality: VideoQuality.DefaultQuality,
        includeAudio: false,
      );
    } catch (e) {
      VideoCompress.cancelCompression();
    }
    return null;

  }


}