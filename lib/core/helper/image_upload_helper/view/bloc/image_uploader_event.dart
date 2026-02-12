import '../../data/model/upload_file.dart';
import '../upload_image_bottom_sheet.dart';

abstract class ImageUploadEvent {}

class UploadImageRequested extends ImageUploadEvent {
  final UploadFile uploadFile;
  final ImageUploadType type;

  UploadImageRequested(this.uploadFile, this.type);
}
