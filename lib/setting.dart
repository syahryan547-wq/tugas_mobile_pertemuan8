import 'package:flutter/material.dart';
import 'package:pertemuan8/theme.dart';
import 'package:provider/provider.dart';

class HalamanSetting extends StatefulWidget {
  const HalamanSetting({super.key});

  @override
  State<HalamanSetting> createState() => _HalamanSettingState();
}

class _HalamanSettingState extends State<HalamanSetting> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        leading: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
        title: const Text('Pengaturan Tema'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(50),
                  child: Column(
                    children: [
                      Icon(
                        isDark ? Icons.dark_mode : Icons.light_mode,
                        size: 65,
                        color: isDark ? Colors.amber : Colors.orange,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        isDark ? 'Mode Gelap aktif' : 'Mode Terang aktif',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: SwitchListTile(
                  secondary:
                      Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                  title: const Text('Mode Gelap'),
                  subtitle: Text(isDark ? 'Aktif' : 'Nonaktif'),
                  value: isDark,
                  onChanged: (value) {
                    Provider.of<ThemeProvider>(
                      context,
                      listen: false,
                    ).toggleTheme(value);
                  },
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(Icons.person, size: 50),
                      const SizedBox(height: 10),
                      Text(
                        themeProvider.username.isEmpty
                            ? 'Belum ada nama tersimpan'
                            : 'Halo, ${themeProvider.username}!',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Masukkan nama',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          final name = _nameController.text.trim();
                          if (name.isEmpty) return;
                          Provider.of<ThemeProvider>(
                            context,
                            listen: false,
                          ).saveUsername(name);
                          _nameController.clear();
                          FocusScope.of(context).unfocus();
                        },
                        child: const Text('Simpan'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}