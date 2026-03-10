class MessageAttachment {
  final String? url;        // ✅ nullable
  final String? localPath;  // local temp file
  final int? size;          // bytes
  final int? duration;      // seconds (voice)

  MessageAttachment({
    this.url,
    this.localPath,
    this.size,
    this.duration,
  });
}
