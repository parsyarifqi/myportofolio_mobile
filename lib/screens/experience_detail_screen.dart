import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final endedAt = experience.endedAt;
    final endedText = endedAt == null ? 'Present' : _dateOnly(endedAt);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar hanya ditampilkan jika URL-nya tidak kosong.
            if (experience.thumbnail?.isNotEmpty == true) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  experience.thumbnail!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) => progress == null
                      ? child
                      : const SizedBox(
                          height: 200,
                          child: Center(child: CircularProgressIndicator()),
                        ),
                  errorBuilder: (context, error, stackTrace) => const SizedBox(
                    height: 200,
                    child: Center(child: Icon(Icons.broken_image, size: 48)),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(experience.title, style: textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text('Category', style: textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(experience.category),
            const SizedBox(height: 12),
            Text('Description', style: textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(experience.description),
            const SizedBox(height: 12),
            Text('Start Date', style: textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(_dateOnly(experience.startedAt)),
            const SizedBox(height: 12),
            Text('End Date', style: textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(endedText),
          ],
        ),
      ),
    );
  }
}

String _dateOnly(String value) =>
    value.length >= 10 ? value.substring(0, 10) : value;
