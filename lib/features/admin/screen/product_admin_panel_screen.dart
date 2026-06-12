import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/admin/controller/product_admin_panel_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BProductAdminPanelScreen extends StatelessWidget {
  const BProductAdminPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(BProductAdminPanelController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Product'),
        leading: BackButton(onPressed: () => Get.back()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(BSizes.defaultSpace),
        child: Form(
          key: ctrl.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail
              _SectionLabel('Thumbnail *'),
              Obx(
                () => GestureDetector(
                  onTap: ctrl.pickThumbnail,
                  child: Container(
                    height: 160,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: BColors.light,
                      border: Border.all(color: BColors.grey),
                      borderRadius: BorderRadius.circular(BSizes.sm),
                      image: ctrl.thumbnail.value != null
                          ? DecorationImage(
                              image: FileImage(ctrl.thumbnail.value!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: ctrl.thumbnail.value == null
                        ? const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_photo_alternate_outlined,
                                size: 48,
                              ),
                              Text('Tap to pick thumbnail'),
                            ],
                          )
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: BSizes.spaceBtwItems),

              // Extra images
              _SectionLabel('Extra Images'),
              Obx(
                () => Wrap(
                  spacing: BSizes.sm,
                  runSpacing: BSizes.sm,
                  children: [
                    // Existing images
                    ...ctrl.extraImages.asMap().entries.map(
                      (entry) => Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(BSizes.sm),
                            child: Image.file(
                              entry.value,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 2,
                            right: 2,
                            child: GestureDetector(
                              onTap: () => ctrl.removeExtraImage(entry.key),
                              child: const CircleAvatar(
                                radius: 10,
                                backgroundColor: Colors.red,
                                child: Icon(
                                  Icons.close,
                                  size: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Add button
                    GestureDetector(
                      onTap: ctrl.pickExtraImages,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: BColors.light,
                          border: Border.all(color: BColors.grey),
                          borderRadius: BorderRadius.circular(BSizes.sm),
                        ),
                        child: const Icon(Icons.add),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: BSizes.spaceBtwSections),

              // Basic info
              _SectionLabel('Product Info'),
              _Field(
                'Title *',
                ctrl.titleCtrl,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              _Field('Description', ctrl.descCtrl, maxLines: 3),
              _Field(
                'Price *',
                ctrl.priceCtrl,
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              _Field(
                'Sale Price (optional)',
                ctrl.salePriceCtrl,
                keyboardType: TextInputType.number,
              ),
              _Field(
                'Stock *',
                ctrl.stockCtrl,
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),

              const SizedBox(height: BSizes.spaceBtwSections),

              // Category & brand
              _SectionLabel('Category & Brand'),
              Obx(() {
                if (ctrl.isLoadingDropdowns.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: BSizes.spaceBtwItems,
                      ),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Dropdown
                    DropdownButtonFormField<Map<String, dynamic>?>(
                      decoration: const InputDecoration(
                        labelText: 'Select Category',
                        border: OutlineInputBorder(),
                      ),
                      value: ctrl.selectedCategory.value,
                      items: [
                        const DropdownMenuItem<Map<String, dynamic>?>(
                          value: null,
                          child: Text('None (Leave Category empty)'),
                        ),
                        ...ctrl.categories.map((cat) {
                          return DropdownMenuItem<Map<String, dynamic>?>(
                            value: cat,
                            child: Text(cat['name'] ?? 'Unnamed Category'),
                          );
                        }),
                      ],
                      onChanged: (val) {
                        ctrl.selectedCategory.value = val;
                      },
                    ),
                    const SizedBox(height: BSizes.spaceBtwItems),

                    // Brand Dropdown
                    DropdownButtonFormField<Map<String, dynamic>?>(
                      decoration: const InputDecoration(
                        labelText: 'Select Brand',
                        border: OutlineInputBorder(),
                      ),
                      initialValue: ctrl.selectedBrand.value,
                      items: [
                        const DropdownMenuItem<Map<String, dynamic>?>(
                          value: null,
                          child: Text('None (Leave Brand empty)'),
                        ),
                        ...ctrl.brands.map((brand) {
                          return DropdownMenuItem<Map<String, dynamic>?>(
                            value: brand,
                            child: Text(brand['name'] ?? 'Unnamed Brand'),
                          );
                        }),
                      ],
                      onChanged: (val) {
                        ctrl.selectedBrand.value = val;
                      },
                    ),
                    const SizedBox(height: BSizes.spaceBtwItems),

                    // Navigation / missing message options
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Expanded(
                          child: Text(
                            'Missing brand or category?',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            Get.toNamed(
                              BRouteNames.brandCategoryAdminScreen,
                            )?.then((_) => ctrl.fetchCategoriesAndBrands());
                          },
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Add Brand/Category'),
                        ),
                      ],
                    ),
                  ],
                );
              }),

              const SizedBox(height: BSizes.spaceBtwSections),

              // Toggles
              _SectionLabel('Options'),
              Obx(
                () => SwitchListTile(
                  title: const Text('Featured Product'),
                  subtitle: const Text('Shows on home screen'),
                  value: ctrl.isFeatured.value,
                  onChanged: (v) => ctrl.isFeatured.value = v,
                ),
              ),
              Obx(
                () => SwitchListTile(
                  title: const Text('Variable Product'),
                  subtitle: const Text('Has size/color variations'),
                  value: ctrl.isVariable.value,
                  onChanged: (v) => ctrl.isVariable.value = v,
                ),
              ),

              // Attributes (only for variable products)
              Obx(
                () => ctrl.isVariable.value
                    ? _AttributeBuilder(ctrl)
                    : const SizedBox.shrink(),
              ),

              const SizedBox(height: BSizes.spaceBtwSections),

              // Upload button
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: ctrl.isUploading.value
                        ? null
                        : ctrl.uploadProduct,
                    child: ctrl.isUploading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Upload Product'),
                  ),
                ),
              ),

              const SizedBox(height: BSizes.spaceBtwSections),
            ],
          ),
        ),
      ),
    );
  }
}

// Private helper widgets

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: BSizes.sm),
    child: Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
    ),
  );
}

class _Field extends StatelessWidget {
  const _Field(
    this.label,
    this.controller, {
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.hint,
    this.validator,
  });
  final String label;
  final TextEditingController controller;
  final int maxLines;
  final TextInputType keyboardType;
  final String? hint;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: BSizes.spaceBtwItems),
    child: TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
    ),
  );
}

// Attribute builder section

class _AttributeBuilder extends StatelessWidget {
  const _AttributeBuilder(this.ctrl);
  final BProductAdminPanelController ctrl;

  @override
  Widget build(BuildContext context) {
    final nameCtrl = TextEditingController();
    final valuesCtrl = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: BSizes.spaceBtwSections),
        _SectionLabel('Attributes (e.g. Color, Size)'),

        // Add attribute row
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Attribute name',
                  hintText: 'Color',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: BSizes.sm),
            Expanded(
              child: TextField(
                controller: valuesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Values (comma-separated)',
                  hintText: 'Red, Blue, Black',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: BSizes.sm),
            IconButton(
              icon: const Icon(Icons.add_circle, color: BColors.primary),
              onPressed: () {
                final name = nameCtrl.text.trim();
                final vals = valuesCtrl.text
                    .split(',')
                    .map((v) => v.trim())
                    .where((v) => v.isNotEmpty)
                    .toList();
                if (name.isNotEmpty && vals.isNotEmpty) {
                  ctrl.addAttribute(name, vals);
                  nameCtrl.clear();
                  valuesCtrl.clear();
                }
              },
            ),
          ],
        ),

        const SizedBox(height: BSizes.spaceBtwItems),

        // Existing attributes
        Obx(
          () => Column(
            children: ctrl.attributes.entries
                .map(
                  (entry) => ListTile(
                    title: Text(entry.key),
                    subtitle: Text(entry.value.join(', ')),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: BColors.error),
                      onPressed: () => ctrl.removeAttribute(entry.key),
                    ),
                  ),
                )
                .toList(),
          ),
        ),

        // Generated variations
        Obx(() {
          if (ctrl.variations.isEmpty) return const SizedBox.shrink();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: BSizes.spaceBtwItems),
              _SectionLabel('Variations (${ctrl.variations.length} generated)'),
              ...ctrl.variations.asMap().entries.map((entry) {
                final i = entry.key;
                final v = entry.value;
                final attrs = (v['attributeValues'] as Map<String, String>)
                    .entries
                    .map((e) => '${e.key}: ${e.value}')
                    .join(' | ');

                return Card(
                  margin: const EdgeInsets.only(bottom: BSizes.sm),
                  child: Padding(
                    padding: const EdgeInsets.all(BSizes.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          attrs,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: BSizes.sm),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                  labelText: 'Price',
                                  border: OutlineInputBorder(),
                                ),
                                keyboardType: TextInputType.number,
                                onChanged: (val) => ctrl.updateVariation(i, {
                                  ...v,
                                  'price': double.tryParse(val) ?? 0.0,
                                }),
                              ),
                            ),
                            const SizedBox(width: BSizes.sm),
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                  labelText: 'Stock',
                                  border: OutlineInputBorder(),
                                ),
                                keyboardType: TextInputType.number,
                                onChanged: (val) => ctrl.updateVariation(i, {
                                  ...v,
                                  'stock': int.tryParse(val) ?? 0,
                                }),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: BSizes.sm),
                        TextField(
                          decoration: const InputDecoration(
                            labelText:
                                'Image URL (optional, paste Cloudinary URL)',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (val) => ctrl.updateVariation(i, {
                            ...v,
                            'image': val.trim(),
                          }),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          );
        }),
      ],
    );
  }
}
