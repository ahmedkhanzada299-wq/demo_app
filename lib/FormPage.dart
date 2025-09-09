import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import './data/model/listing_model.dart';
import './data/utils/listing_database_service.dart';
import './data/utils/app_database.dart';


class FormPage extends StatefulWidget {
  final ListingModel? listingToEdit;
  const FormPage({super.key, this.listingToEdit});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  late AutovalidateMode _autoValidateMode = AutovalidateMode.disabled;


  bool _isFormValid() {
    return _formKey.currentState?.validate() == true && _selectedImages.isNotEmpty;
  }


  // Controllers

  final _itemNameController = TextEditingController();
  final _descriptionController =  TextEditingController();
  late final _priceController = TextEditingController();
  final _colorController =  TextEditingController();
  final _noteController = TextEditingController();
  bool _isNegotiable = false;

  String? _selectedCategory;
  final List<String> _categories = [
    'Electronics',
    'Clothing',
    'Books',
    'Groceries',
    'Shoes'
  ];


  String? _selectedCondition;
  final List<String> _condition = [
    'Used',
    'Used but like new',
    'Brand New',
    'Box Pack',
  ];


  String? _selectedLocation;
  final List<String> _location = [
    'Multan',
    'Lahore',
    'Islamabad',
    'Karachi',
    'Jhang',
  ];

  String? _selectedMaterial;
  final List<String> _material = [
    'Rubber',
    'Glass',
    'Cloths',
    'Wood',
    'Plastic',
  ];
  List<String> _selectedImages = [];

  late final ListingDatabaseService _listingService;





  @override
  void initState() {
    super.initState();
    final db = AppDatabase();
    _listingService = ListingDatabaseService(db);

    if (widget.listingToEdit != null) {
      final listing = widget.listingToEdit!;
      _itemNameController.text = listing.itemName;
      _descriptionController.text = listing.description;
      _priceController.text = listing.price.toString();
      _colorController.text = listing.color;
      _noteController.text = listing.note ?? '';
      _isNegotiable = listing.isNegotiable;
      _selectedCategory = listing.category;
      _selectedCondition = listing.condition;
      _selectedLocation = listing.location;
      _selectedMaterial = listing.material;
      _selectedImages = List.from(listing.images); // copy images
    }
  }




  void _submitForm() async {
    if (!_formKey.currentState!.validate() || _selectedImages.isEmpty) return;

    final listing = ListingModel(
      id: widget.listingToEdit?.id, // 👈 keep id if editing
      itemName: _itemNameController.text.trim(),
      description: _descriptionController.text.trim(),
      price: double.tryParse(_priceController.text.trim()) ?? 0.0,
      category: _selectedCategory ?? "",
      condition: _selectedCondition ?? "",
      location: _selectedLocation ?? "",
      material: _selectedMaterial ?? "",
      color: _colorController.text.trim(),
      note: _noteController.text.trim().isEmpty ? null : _noteController.text.trim(),
      isNegotiable: _isNegotiable,
      images: _selectedImages,
    );

    try {
      if (widget.listingToEdit != null) {
        // update existing
        await _listingService.update(listing.id!, listing);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Listing updated successfully")),
        );
      } else {
        // create new
        await _listingService.create(listing);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Listing saved to database")),
        );
      }

      Navigator.of(context).pop(true); // go back and refresh list
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving listing: $e")),
      );
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.listingToEdit == null ? "Create Listing" : "Update Listing"),
      ),
      body: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: _autoValidateMode,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImagePickerRowWidget(
                initialImages: _selectedImages,
                onImagesChanged: (paths) {
                  setState(() {
                    _selectedImages = paths;
                  });
                },
              ),
              const SizedBox(height: 36),

              CustomDropDownWidget(
            hintText: "Choose category*",
            items: _categories,
            selectedValue: _selectedCategory,
            onChanged: (value){
              setState(() {
                _selectedCategory = value;
              });
            },
            validator: (value){
              if (value ==  null) return "Please Select a Category!";
            },

          ),
              const SizedBox(height: 48),
        
            CustomTextField(
              controller: _itemNameController,
              hintText: "Item name*",
              errorMessage: "Enter Item name",
              onChanged: (_) => setState(() {}),
            ),
              const SizedBox(height: 48),
        
              CustomTextField(
                controller: _descriptionController,
                hintText: "Description*",
                errorMessage: "Please Enter the Description",
                onChanged: (_) => setState(() {}),

              ),
              const SizedBox(height: 48),
              CustomTextField(
                controller: _priceController,
                hintText: "Price in USD*",
                errorMessage: "Please Enter the Description",
                onChanged: (_) => setState(() {}),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      "Check the box if you are flexible to negotiate the price.",
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Transform.scale(
                    scale: 0.8,
                    child: Checkbox(
                      value: _isNegotiable,
        
                      side: BorderSide(
                        color: Color(0xFF9CA3AF)
                      ),
        
                      onChanged: (val) {
                        setState(() => _isNegotiable = val ??  false
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
        
              CustomDropDownWidget(
                hintText: "Choose condition*",
                items: _condition,
                selectedValue: _selectedCondition,
                onChanged: (value){
                  setState(() {
                    _selectedCondition = value;
                  });
                },
                validator: (value){
                  if (value ==  null) return "Please Select a Condition!";
                },
              ),
              const SizedBox(height: 48),

              CustomDropDownWidget(
                hintText: "Location*",
                items: _location,
                selectedValue: _selectedLocation,
                onChanged: (value){
                  setState(() {
                    _selectedLocation = value;
                  });
                },
                validator: (value){
                  if (value ==  null) return "Please Select a Location!";
                },
              ),

              const SizedBox(height: 48),

              CustomDropDownWidget(
                hintText: "Choose material*",
                items: _material,
                selectedValue: _selectedMaterial,
                onChanged: (value){
                  setState(() {
                    _selectedMaterial = value;
                  });
                },
                validator: (value){
                  if (value ==  null) return "Please Select a Material!";
                },
              ),
              const SizedBox(height: 48),

              CustomTextField(
                controller: _colorController,
                hintText: "Color*",
                errorMessage: "Enter Item Color",
                onChanged: (_) => setState(() {}),
              ),

              const SizedBox(height: 48),

              CustomTextField(
                controller: _noteController,
                hintText: "Add note(Optional)",
                errorMessage: null,
                onChanged: (_) => setState(() {}),
              ),

              const SizedBox(height: 64),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF32B780),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _submitForm(); // ✅ submit only if valid
                } else {
                  setState(() {
                    _autoValidateMode = AutovalidateMode.always; // ✅ show errors after button press
                  });
                }
              },
              child: Text(
                widget.listingToEdit != null ? "Update Listing" : "Create Listing",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),







              const SizedBox(height: 64),



            ]
          ),
        
        )
        ),
      ),
    );
  }

}

class CustomDropDownWidget extends StatelessWidget {
  final String hintText;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?> onChanged;
  final String? Function(String?)? validator;

  const CustomDropDownWidget({
    super.key,
    required this.hintText,
    required this.items,
    this.selectedValue,
    required this.onChanged,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    bool hasStar = hintText.contains("*");
    String mainText = hasStar ? hintText.replaceAll("*", "") : hintText;

    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        label: hasStar
            ? RichText(
          text: TextSpan(
            text: mainText,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
            children: const [
              TextSpan(
                text: " *",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        )
            : Text(
          mainText,
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
      initialValue: items.contains(selectedValue) ? selectedValue : null,
      items: items.toSet()
          .map((category) => DropdownMenuItem(
        value: category,
        child: Text(category),
      ))
          .toList(),
      onChanged: onChanged,
      validator: validator ??
              (value) => value == null || value.isEmpty ? "Please select $mainText" : null,
    );
  }
}


class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? errorMessage;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.errorMessage,
    required this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    bool hasStar = hintText.contains("*");
    String mainText = hasStar ? hintText.replaceAll("*", "") : hintText;

    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        label: hasStar
            ? RichText(
          text: TextSpan(
            text: mainText,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
            children: const [
              TextSpan(
                text: " *",
                style: TextStyle(
                  color: Colors.red, // red star
                  fontSize: 14,
                ),
              ),
            ],
          ),
        )
            : Text(
          mainText,
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
      cursorColor: Colors.black,
      // ✅ Required field validation only if * is present
      validator: (value) {
        if (hasStar && (value == null || value.isEmpty)) {
          return errorMessage ?? "Field required";
        }
        return null; // optional field ke liye hamesha valid
      },
    );
  }
}



class ImagePickerRowWidget extends StatefulWidget {
  final int maxImages;
  final ValueChanged<List<String>>? onImagesChanged;
  final List<String>? initialImages;

  const ImagePickerRowWidget({
    super.key,
    this.maxImages = 5,
    this.onImagesChanged,
    this.initialImages,
  });

  @override
  State<ImagePickerRowWidget> createState() => _ImagePickerRowWidgetState();
}

class _ImagePickerRowWidgetState extends State<ImagePickerRowWidget> {
  late List<String> _images;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _images = widget.initialImages != null ? List.from(widget.initialImages!) : [];
  }

  Future<void> _pickImage(int index) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (_images.length > index) {
          _images[index] = image.path;
        } else {
          _images.add(image.path);
        }
      });
      widget.onImagesChanged?.call(_images);
    }
  }


  void _removeImage(int index) {
    setState(() {
      _images.removeAt(index);
    });
    widget.onImagesChanged?.call(_images);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            text: "Add images",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
            children: [
              TextSpan(
                text: " *",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        Center(
          child: Wrap(
            spacing: 20,
            runSpacing: 8,

            children: List.generate(widget.maxImages, (index) {
              if (_images.length > index) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                File(_images[index]),
                height: 48,
                width: 48,
                fit: BoxFit.cover,
              ),
                ),
                    Positioned(
                      top: -10,
                      right: -10,
                      child: GestureDetector(
                        onTap: ()=> _removeImage(index),
                        child:  Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: SvgPicture.asset("assets/images/vector/multiplication-sign.svg"),
                          width: 20,
                          height: 20,
                        ),
                      ),
                      // child: IconButton(
                      //   icon: const Icon(Icons.close, color: Colors.red, size: 20),
                      //   onPressed: () => _removeImage(index),
                      // ),
                    ),
                  ],
                );
              } else {
                return GestureDetector(
                  onTap: () => _pickImage(index),
                  child: Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEEDED),
                    ),
                    child: const Icon(Icons.add, color: Color(0xFFD1D5DB), size: 32),
                  ),
                );
              }
            }),
          ),
        ),
      ],
    );
  }
}
