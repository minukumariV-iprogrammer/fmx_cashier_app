class UploadFile {
  String? id;
  String fileName;
  String filePath;
  String fullImagePath;
  String extension;


  UploadFile({
    required this.fileName, required this.filePath, required this.extension, this.id,
    this.fullImagePath = "",
  });

  @override
  String toString() => 'UploadFile(id: $id, fileName: $fileName, filePath: $filePath, sampleImage : $fullImagePath, extension: $extension)';


  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UploadFile &&
        other.id == id &&
        other.fileName == fileName &&
        other.filePath == filePath &&
        other.extension == extension;
  }

  @override
  int get hashCode => id.hashCode ^
    fileName.hashCode ^
    filePath.hashCode ^
    extension.hashCode;
}
