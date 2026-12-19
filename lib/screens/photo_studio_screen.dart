import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class PhotoStudioScreen extends StatefulWidget {
  const PhotoStudioScreen({super.key});

  @override
  State<PhotoStudioScreen> createState() => _PhotoStudioScreenState();
}

class _PhotoStudioScreenState extends State<PhotoStudioScreen> {
  final _picker = ImagePicker();
  File? _imageFile;
  int _rotation = 0;
  bool _grayscale = false;
  bool _busy = false;

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    setState(() {
      _imageFile = File(picked.path);
      _rotation = 0;
      _grayscale = false;
    });
  }

  Future<File?> _renderEditedFile() async {
    if (_imageFile == null) return null;
    setState(() => _busy = true);
    try {
      final bytes = await _imageFile!.readAsBytes();
      var decoded = img.decodeImage(bytes);
      if (decoded == null) return _imageFile;

      if (_rotation % 360 != 0) {
        decoded = img.copyRotate(decoded, angle: _rotation);
      }
      if (_grayscale) {
        decoded = img.grayscale(decoded);
      }

      final dir = await getTemporaryDirectory();
      final out = File('${dir.path}/eskandarani_edit_${DateTime.now().millisecondsSinceEpoch}.jpg');
      await out.writeAsBytes(img.encodeJpg(decoded, quality: 90));
      return out;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _shareEdited() async {
    final file = await _renderEditedFile();
    if (file == null) return;
    await Share.shareXFiles([XFile(file.path)], text: 'تعديل من إسكندراني AI');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('استوديو الصور')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: _imageFile == null
                    ? const Text('اختار صورة من المعرض عشان تبدأ التعديل')
                    : Transform.rotate(
                        angle: (_rotation * 3.14159265) / 180,
                        child: ColorFiltered(
                          colorFilter: _grayscale
                              ? const ColorFilter.mode(Colors.grey, BlendMode.saturation)
                              : const ColorFilter.mode(Colors.transparent, BlendMode.dst),
                          child: Image.file(_imageFile!, fit: BoxFit.contain),
                        ),
                      ),
              ),
            ),
            if (_busy) const LinearProgressIndicator(),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('اختيار صورة'),
                ),
                OutlinedButton.icon(
                  onPressed: _imageFile == null ? null : () => setState(() => _rotation = (_rotation + 90) % 360),
                  icon: const Icon(Icons.rotate_right),
                  label: const Text('تدوير'),
                ),
                FilterChip(
                  selected: _grayscale,
                  label: const Text('أبيض وأسود'),
                  onSelected: _imageFile == null ? null : (v) => setState(() => _grayscale = v),
                ),
                ElevatedButton.icon(
                  onPressed: _imageFile == null || _busy ? null : _shareEdited,
                  icon: const Icon(Icons.share),
                  label: const Text('مشاركة'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
