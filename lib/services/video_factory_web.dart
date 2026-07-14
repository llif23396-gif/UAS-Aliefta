// #8 Camera Video - pembuat controller video untuk Web (memakai blob URL).
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

VideoPlayerController buatVideoController(XFile file) {
  return VideoPlayerController.networkUrl(Uri.parse(file.path));
}
