import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/date_field.dart';
import 'package:provider/provider.dart';

class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({super.key});

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _thumbnailController = TextEditingController();
  final _startDateController = TextEditingController();
  final _endDateController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isCurrent = false;
  bool _isSubmitting = false;

  String _category = "part-time";

  final Map<String, String> _categories = {
    'Internship': 'internship',
    'Research': 'research',
    'Part-time': 'part-time',
    'Full-time': 'full-time',
    'Freelance': 'freelance',
    'Academics': 'academics',
    'Volunteer': 'volunteer',
  };

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _thumbnailController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || !_formKey.currentState!.validate()) return;

    final thumbnail = _thumbnailController.text.trim();
    final startDate = _startDate!;
    final endDate = _isCurrent ? null : _endDate!;
    final experience = Experience(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _category,
      thumbnail: thumbnail.isEmpty ? null : thumbnail,
      startedAt: _calendarDateToIso(startDate),
      endedAt: endDate == null ? null : _calendarDateToIso(endDate),
    );

    setState(() => _isSubmitting = true);
    try {
      if (!await ensureLoggedIn(context) || !mounted) return;

      final auth = context.read<AuthState>();
      final token = auth.token;
      if (token == null) {
        _showMessage('Silakan login untuk menyimpan pengalaman.');
        return;
      }

      try {
        await context.read<ApiClient>().createExperience(
          experience,
          token: token,
        );
      } on ApiException catch (error) {
        if (!mounted) return;
        if (error.statusCode != 401) {
          _showMessage('Gagal menyimpan pengalaman: $error');
          return;
        }
        if (auth.token == token) {
          try {
            await auth.logout();
          } on Exception {
            // logout() clears the local session even if the request fails.
          }
        }
        if (!mounted) return;
        _showMessage('Sesi berakhir, silakan login lagi.');
        final loggedIn = await ensureLoggedIn(context);
        if (mounted && loggedIn) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        }
        return;
      } on Exception {
        if (!mounted) return;
        _showMessage(
          'Gagal menghubungi server. Periksa koneksi dan coba lagi.',
        );
        return;
      }

      if (!mounted) return;
      await _showSuccess(experience, startDate, endDate);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const ExperienceListScreen()),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _showSuccess(
    Experience experience,
    DateTime startDate,
    DateTime? endDate,
  ) {
    final thumbnail = experience.thumbnail;
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Pengalaman berhasil ditambahkan!'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nama Pengalaman: ${experience.title}'),
              Text('Deskripsi: ${experience.description}'),
              Text('Kategori: ${experience.category}'),
              if (thumbnail != null) Text('Thumbnail: $thumbnail'),
              Text('Tanggal Dimulai: ${DateField.format(startDate)}'),
              Text(
                'Tanggal Berakhir: ${endDate == null ? "Masih berlangsung" : DateField.format(endDate)}',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  String _calendarDateToIso(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day).toIso8601String();

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Add Experience Form')),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      drawer: const LeftDrawer(),

      body: Material(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // === Title ===
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      hintText: "Nama Pengalaman",
                      labelText: "Nama Pengalaman",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    validator: (String? value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Nama pengalaman tidak boleh kosong!";
                      }

                      if (value.trim().length > 100) {
                        return "Nama pengalaman maksimal 100 karakter";
                      }
                      return null;
                    },
                  ),
                ),

                // === Description ===
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: _descriptionController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: "Deskripsi Pengalaman",
                      labelText: "Deskripsi Pengalaman",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    validator: (String? value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Deskripsi pengalaman tidak boleh kosong!";
                      }
                      return null;
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: _thumbnailController,
                    keyboardType: TextInputType.url,
                    decoration: InputDecoration(
                      labelText: 'URL Thumbnail (opsional)',
                      hintText: 'https://example.com/thumbnail.jpg',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    validator: (value) {
                      final url = value?.trim() ?? '';
                      if (url.isEmpty) return null;

                      final uri = Uri.tryParse(url);
                      if (uri == null ||
                          (uri.scheme != 'http' && uri.scheme != 'https') ||
                          uri.host.isEmpty ||
                          RegExp(r'\s').hasMatch(url)) {
                        return 'Masukkan URL thumbnail HTTP atau HTTPS yang valid.';
                      }
                      return null;
                    },
                  ),
                ),

                // === Category ===
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Kategori Pengalaman",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    initialValue: _category,
                    items: _categories.entries
                        .map(
                          (entry) => DropdownMenuItem<String>(
                            value: entry.value,
                            child: Text(entry.key),
                          ),
                        )
                        .toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _category = newValue!;
                      });
                    },
                  ),
                ),

                // === Start date ===
                DateField(
                  label: "Waktu dimulai",
                  controller: _startDateController,
                  initialDate: _startDate,
                  onPicked: (d) => setState(() => _startDate = d),
                  validator: (_) =>
                      _startDate == null ? "Waktu mulai wajib diisi!" : null,
                ),

                SwitchListTile(
                  title: const Text('Masih berlangsung'),
                  value: _isCurrent,
                  onChanged: (v) => setState(() {
                    _isCurrent = v;
                    if (v) {
                      _endDate = null;
                      _endDateController.clear();
                    }
                  }),
                ),
                // === End date ===
                DateField(
                  label: "Waktu berakhir",
                  controller: _endDateController,
                  initialDate: _endDate,
                  enabled: !_isCurrent,
                  onPicked: (d) => setState(() => _endDate = d),
                  validator: (_) {
                    if (_isCurrent) return null;
                    if (_endDate == null) {
                      return "Ended At wajib dipilih, atau aktifkan 'Masih berlangsung'!";
                    }
                    if (_startDate != null && _endDate!.isBefore(_startDate!)) {
                      return "Waktu berakhir tidak boleh lebih awal dari waktu mulai";
                    }
                    return null;
                  },
                ),

                // === Tombol Simpan ===
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.indigo),
                      ),
                      onPressed: _isSubmitting ? null : _submit,
                      child: const Text(
                        "Save",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
