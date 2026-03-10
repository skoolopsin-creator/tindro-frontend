import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ChatAttachment extends StatefulWidget {
  final void Function(File file)? onSend;

  const ChatAttachment({super.key, this.onSend});

  @override
  State<ChatAttachment> createState() => _ChatAttachmentState();
}

class _ChatAttachmentState extends State<ChatAttachment> {
  File? selectedFile;

  final ImagePicker _picker = ImagePicker();

  /// Open gallery
  Future<void> _pickImage() async {
  try {
    final XFile? file =
        await _picker.pickImage(source: ImageSource.gallery);

    if (file == null) return;

    final picked = File(file.path);
    final sizeMB = picked.lengthSync() / 1024 / 1024;

    if (sizeMB > maxSizeMB) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Image must be under $maxSizeMB MB"),
        ),
      );
      return;
    }

    setState(() => selectedFile = picked);
    Navigator.pop(context);
    _openPreview();
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Failed to pick image")),
    );
  }
}

void _clearSelection() {
  setState(() => selectedFile = null);
}
static const maxSizeMB = 10;

  /// Bottom sheet (Gallery option)
  void _openAttachmentSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Share",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: _pickImage,
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Color(0xFFE3F2FD),
                    child: Icon(Icons.image, color: Colors.blue),
                  ),
                  SizedBox(height: 6),
                  Text("Gallery"),
                ],
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade400,
                shape: const StadiumBorder(),
                minimumSize: const Size.fromHeight(48),
              ),
             onPressed: () {
  _clearSelection();
  Navigator.pop(context);
},
              child: const Text("Cancel"),
            ),
          ],
        ),
      ),
    );
  }

  /// Preview dialog
  void _openPreview() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: SizedBox(
          width: 320,
          height: 420,
          child: Column(
            children: [
              /// Header
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Preview",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.close),
                       onPressed: () {
                            _clearSelection();
                            Navigator.pop(dialogContext);
                          },

                    ),
                  ],
                ),
              ),

              /// Image preview
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: selectedFile != null
                      ? Image.file(
                          selectedFile!,
                          fit: BoxFit.contain,
                        )
                      : const Center(
                          child: Text("No Preview Available"),
                        ),
                ),
              ),

              /// File info
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(
                      selectedFile!.path.split('/').last,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${(selectedFile!.lengthSync() / 1024 / 1024).toStringAsFixed(2)} MB",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              /// Buttons
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade300,
                          shape: const StadiumBorder(),
                        ),
                         onPressed: () {
  _clearSelection();
  Navigator.pop(context);
},
                        child: const Text("Cancel"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: const StadiumBorder(),
                        ),
                       onPressed: () {
  widget.onSend?.call(selectedFile!);
  _clearSelection();
  Navigator.pop(dialogContext);
},

                        icon: const Icon(Icons.send),
                        label: const Text("Send"),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.attach_file, color: Colors.grey),
      onPressed: _openAttachmentSheet,
    );
  }
}
