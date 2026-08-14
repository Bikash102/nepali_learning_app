import 'package:flutter/material.dart';
import '../data/profile_repository.dart';

class ProfileSelectionScreen extends StatefulWidget {
  const ProfileSelectionScreen({super.key});

  @override
  State<ProfileSelectionScreen> createState() => _ProfileSelectionScreenState();
}

class _ProfileSelectionScreenState extends State<ProfileSelectionScreen> {
  final ProfileRepository _profileRepository = ProfileRepository();
  String? _selectedProfile;

  @override
  Widget build(BuildContext context) {
    final profiles = <String>['Aarav', 'Sita', 'Riya'];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const Text(
                'Choose your profile',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text('Pick a profile so your lessons and progress feel personal.'),
              const SizedBox(height: 24),
              ...profiles.map((profile) {
                final isSelected = _selectedProfile == profile;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedProfile = profile;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.deepPurple.shade50 : Colors.white,
                        border: Border.all(
                          color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.deepPurple.shade100,
                            child: Text(profile.substring(0, 1), style: const TextStyle(fontSize: 20)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(profile, style: const TextStyle(fontSize: 18))),
                          if (isSelected) const Icon(Icons.check_circle, color: Colors.deepPurple),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedProfile == null
                      ? null
                      : () async {
                          final profile = _selectedProfile;
                          if (profile == null) return;
                          await _profileRepository.saveProfile(profile);
                          if (!mounted) return;
                          if (!context.mounted) return;
                          Navigator.of(context).pushReplacementNamed('/');
                        },
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
