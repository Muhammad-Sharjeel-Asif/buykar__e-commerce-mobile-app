// lib/features/admin/screens/category_brand_screen.dart

import 'package:buykar/features/admin/controller/brand_categroy_admin_controller.dart';
import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/constant/sizes.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BBrandCategoryAdminScreen extends StatelessWidget {
  const BBrandCategoryAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(BCategoryBrandAdminController());

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Categories & Brands'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Categories'),
              Tab(text: 'Brands'),
            ],
          ),
        ),
        body: TabBarView(children: [_CategoryTab(ctrl), _BrandTab(ctrl)]),
      ),
    );
  }
}

// Category tab

class _CategoryTab extends StatelessWidget {
  const _CategoryTab(this.ctrl);
  final BCategoryBrandAdminController ctrl;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(BSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Existing categories reference list ─
          _SectionTitle('Existing Categories'),
          const Text(
            'Tap the ID to copy it. Paste it as parentId to create a sub-category.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: BSizes.sm),
          Obx(() {
            if (ctrl.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            if (ctrl.existingCategories.isEmpty) {
              return const Text('No categories yet — add the first one below.');
            }
            return Column(
              children: ctrl.existingCategories
                  .map(
                    (cat) => ListTile(
                      dense: true,
                      leading: cat['image'] != null
                          ? Image.network(
                              cat['image'],
                              width: 36,
                              height: 36,
                              fit: BoxFit.cover,
                            )
                          : const Icon(Icons.category),
                      title: Text(cat['name'] ?? ''),
                      subtitle: GestureDetector(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: cat['id']));
                          BSnackBarHelpers.successSnackBar(
                            title: 'Copied!',
                            message: 'ID copied to clipboard',
                          );
                        },
                        child: Text(
                          'ID: ${cat['id']}  📋',
                          style: const TextStyle(
                            color: BColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      trailing: cat['parentId'] != null && cat['parentId'] != ''
                          ? const Chip(
                              label: Text(
                                'Sub',
                                style: TextStyle(fontSize: 10),
                              ),
                            )
                          : const Chip(
                              label: Text(
                                'Top',
                                style: TextStyle(fontSize: 10),
                              ),
                            ),
                    ),
                  )
                  .toList(),
            );
          }),

          const Divider(height: BSizes.spaceBtwSections),

          // Add new category form
          _SectionTitle('Add New Category'),
          Form(
            key: ctrl.catFormKey,
            child: Column(
              children: [
                // Image picker
                Obx(
                  () => GestureDetector(
                    onTap: ctrl.pickCategoryImage,
                    child: Container(
                      height: 100,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: BColors.light,
                        border: Border.all(color: BColors.grey),
                        borderRadius: BorderRadius.circular(BSizes.sm),
                        image: ctrl.catImage.value != null
                            ? DecorationImage(
                                image: FileImage(ctrl.catImage.value!),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: ctrl.catImage.value == null
                          ? const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_photo_alternate_outlined),
                                Text('Pick category image'),
                              ],
                            )
                          : null,
                    ),
                  ),
                ),

                const SizedBox(height: BSizes.spaceBtwItems),

                TextFormField(
                  controller: ctrl.catNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Category Name *',
                    hintText: 'e.g. Sports',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),

                const SizedBox(height: BSizes.spaceBtwItems),

                TextFormField(
                  controller: ctrl.catParentCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Parent ID (leave empty for top-level)',
                    hintText: 'Paste the parent category document ID here',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: BSizes.spaceBtwItems),

                Obx(
                  () => SwitchListTile(
                    title: const Text('Featured'),
                    value: ctrl.catIsFeatured.value,
                    onChanged: (v) => ctrl.catIsFeatured.value = v,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),

                const SizedBox(height: BSizes.spaceBtwItems),

                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: ctrl.isUploading.value
                          ? null
                          : ctrl.uploadCategory,
                      child: ctrl.isUploading.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Save Category'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Brand tab ─

class _BrandTab extends StatelessWidget {
  const _BrandTab(this.ctrl);
  final BCategoryBrandAdminController ctrl;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(BSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Existing brands reference list ─
          _SectionTitle('Existing Brands'),
          const Text(
            'Tap the ID to copy it. Paste it into the product upload form.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: BSizes.sm),
          Obx(() {
            if (ctrl.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            if (ctrl.existingBrands.isEmpty) {
              return const Text('No brands yet — add the first one below.');
            }
            return Column(
              children: ctrl.existingBrands
                  .map(
                    (brand) => ListTile(
                      dense: true,
                      leading: brand['image'] != null
                          ? Image.network(
                              brand['image'],
                              width: 36,
                              height: 36,
                              fit: BoxFit.cover,
                            )
                          : const Icon(Icons.branding_watermark),
                      title: Text(brand['name'] ?? ''),
                      subtitle: GestureDetector(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: brand['id']));
                          BSnackBarHelpers.successSnackBar(
                            title: 'Copied!',
                            message: 'Brand ID copied to clipboard',
                          );
                        },
                        child: Text(
                          'ID: ${brand['id']}  📋',
                          style: const TextStyle(
                            color: BColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          }),

          const Divider(height: BSizes.spaceBtwSections),

          // Add new brand form ─
          _SectionTitle('Add New Brand'),
          Form(
            key: ctrl.brandFormKey,
            child: Column(
              children: [
                // Logo picker
                Obx(
                  () => GestureDetector(
                    onTap: ctrl.pickBrandImage,
                    child: Container(
                      height: 100,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: BColors.light,
                        border: Border.all(color: BColors.grey),
                        borderRadius: BorderRadius.circular(BSizes.sm),
                        image: ctrl.brandImage.value != null
                            ? DecorationImage(
                                image: FileImage(ctrl.brandImage.value!),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: ctrl.brandImage.value == null
                          ? const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_photo_alternate_outlined),
                                Text('Pick brand logo'),
                              ],
                            )
                          : null,
                    ),
                  ),
                ),

                const SizedBox(height: BSizes.spaceBtwItems),

                TextFormField(
                  controller: ctrl.brandNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Brand Name *',
                    hintText: 'e.g. Nike',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),

                const SizedBox(height: BSizes.spaceBtwItems),

                Obx(
                  () => SwitchListTile(
                    title: const Text('Featured'),
                    value: ctrl.brandIsFeatured.value,
                    onChanged: (v) => ctrl.brandIsFeatured.value = v,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),

                const SizedBox(height: BSizes.spaceBtwItems),

                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: ctrl.isUploading.value
                          ? null
                          : ctrl.uploadBrand,
                      child: ctrl.isUploading.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Save Brand'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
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
