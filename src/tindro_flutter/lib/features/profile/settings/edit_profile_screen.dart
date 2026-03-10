import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../provider/profile_provider.dart';
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final ImagePicker _picker = ImagePicker();

  final List<String> interests = [
    "Gaming",
    "Music",
    "Dancing",
    "Travel",
    "Painting",
    "Cooking",
  ];
late TextEditingController aboutController;
late TextEditingController nameController;
late TextEditingController phoneController;
late TextEditingController dobController;
late TextEditingController languagesController;
late TextEditingController heightController;
@override
void initState() {
  super.initState();

  aboutController = TextEditingController();
  nameController = TextEditingController();
  phoneController = TextEditingController();
  dobController = TextEditingController();
  languagesController = TextEditingController();
heightController = TextEditingController();
}
  List<String> selectedInterests = ["Music", "Travel"];
  List<File?> photos = List.generate(6, (_) => null);

  Future<void> pickImage(int index) async {
    final XFile? file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        photos[index] = File(file.path);
      });
    }
  }

  void removePhoto(int index) {
    setState(() {
      photos[index] = null;
    });
  }

  void toggleInterest(String item) {
    setState(() {
      if (selectedInterests.contains(item)) {
        selectedInterests.remove(item);
      } else {
        selectedInterests.add(item);
      }
    });
  }
@override
void dispose() {
  aboutController.dispose();
  nameController.dispose();
  phoneController.dispose();
  dobController.dispose();
  languagesController.dispose();
heightController.dispose();
  super.dispose();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: const Icon(Icons.chevron_left),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Edit Profile",
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// Photos Section
              const Text(
                "Add your best photos",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                "Profiles with 6 photos get 10× more matches",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (_, i) {
                  return GestureDetector(
                    onTap: () => pickImage(i),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Stack(
                        children: [
                          if (photos[i] != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.file(
                                photos[i]!,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            )
                          else
                            const Center(
                              child: Icon(Icons.camera_alt_outlined,
                                  size: 36, color: Colors.grey),
                            ),

                          if (photos[i] != null)
                            Positioned(
                              top: 6,
                              right: 6,
                              child: GestureDetector(
                                onTap: () => removePhoto(i),
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.6),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.close,
                                      size: 14, color: Colors.white),
                                ),
                              ),
                            )
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 28),

              /// Interests
              const Text(
                "Interests",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: interests.map((item) {
                  final active = selectedInterests.contains(item);
                  return ChoiceChip(
                    label: Text(item),
                    selected: active,
                    selectedColor: Colors.pink,
                    labelStyle: TextStyle(
                      color: active ? Colors.white : Colors.grey.shade700,
                    ),
                    onSelected: (_) => toggleInterest(item),
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              /// About
              _InputLabel("About Me"),
TextField(
  controller: aboutController,
  maxLines: 4,
  decoration: _inputDecoration("Write something about yourself..."),
),
              const SizedBox(height: 16),

_Input("Full Name", nameController),
_Input("Phone Number", phoneController),
_Input("Date of Birth", dobController, type: TextInputType.datetime),

              _Dropdown("Pronouns",
                  ["She/Her", "He/Him", "They/Them", "Custom"]),
              _Dropdown("Looking For",
                  ["Friends", "Dating", "Long-term", "Marriage"]),
              _Dropdown("Relationship Type",
                  ["Monogamy", "Open", "Casual", "Not sure yet"]),
_Input("Languages I Know", languagesController),
_Input("Height", heightController),
              _Dropdown("Smoking", ["No", "Sometimes", "Yes"]),
              _Dropdown("Alcohol", ["No", "Socially", "Often"]),
              _Dropdown("Workout", ["Never", "Sometimes", "Regularly"]),

              const SizedBox(height: 32),

              /// Save Button
              SizedBox(
                width: double.infinity,
                height: 50,
              child: Consumer<ProfileProvider>(
  builder: (context, provider, _) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.purple.shade900,
        shape: const StadiumBorder(),
      ),
      onPressed: provider.loading ? null : () async {

  final selectedFiles =
      photos.whereType<File>().toList();

  // 1️⃣ Update profile text data
  await provider.updateProfile(
    fullName: nameController.text,
    about: aboutController.text,
    interests: selectedInterests,
    phone: phoneController.text,
  );

  if (provider.error != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(provider.error!)),
    );
    return;
  }

  // 2️⃣ Upload photos (Cloudinary + backend)
  if (selectedFiles.isNotEmpty) {
    await provider.uploadPhotos(selectedFiles);
  }

  if (provider.error == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Updated")),
    );

    context.pop();
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(provider.error!)),
    );
  }
},
      child: provider.loading
          ? const SizedBox(
  height: 20,
  width: 20,
  child: CircularProgressIndicator(
    strokeWidth: 2,
    color: Colors.white,
  ),
)
          : const Text(
              "Save Changes",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
            ),
    );
  },
),              ),
            ],
          ),
        ),
      ),
    );
  }
}



Widget _Input(String label, TextEditingController controller,
    {TextInputType type = TextInputType.text}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _InputLabel(label),
      TextField(
        keyboardType: type,
        controller: controller,
        decoration: _inputDecoration(label),
      ),
      const SizedBox(height: 16),
    ],
  );
}

Widget _Dropdown(String label, List<String> options) {
  String selected = options.first;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _InputLabel(label),
      DropdownButtonFormField<String>(
        value: selected,
        items: options
            .map(
              (o) => DropdownMenuItem(value: o, child: Text(o)),
            )
            .toList(),
        onChanged: (_) {},
        decoration: _inputDecoration(label),
      ),
      const SizedBox(height: 16),
    ],
  );
}

Widget _InputLabel(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    ),
  );
}

InputDecoration _inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  );
}
