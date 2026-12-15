import 'package:flutter/material.dart';
import '../widgets/product_image_view.dart';
import 'image_picker_stub.dart' if (dart.library.html) 'image_picker_web.dart' as picker;

class ImagePickerHelper {
  /// Primary method to select an image either from device gallery upload or sample gallery dialog
  static Future<String?> pickImage({BuildContext? context, String? currentUrl}) async {
    // If context is available, show modal image selector dialog
    if (context != null) {
      return await showPhotoPickerDialog(context, currentUrl: currentUrl);
    }
    
    // Direct device picker fallback
    return await picker.pickImageFromDevice();
  }

  /// Opens dialog with option to pick file from device, paste URL, or choose from preset photo gallery
  static Future<String?> showPhotoPickerDialog(BuildContext context, {String? currentUrl}) async {
    String? selectedResult;
    final urlController = TextEditingController(text: currentUrl ?? '');

    final samplePhotos = [
      {
        'category': 'Makanan',
        'items': [
          {'name': 'Baso Aci', 'url': 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Ayam Goreng', 'url': 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Nasi Goreng', 'url': 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Burger Keju', 'url': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Pizza', 'url': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Mie Ramen', 'url': 'https://images.unsplash.com/photo-1552611052-33e04de081de?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Steak', 'url': 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Dimsum', 'url': 'https://images.unsplash.com/photo-1496116218417-1a781b1c416c?auto=format&fit=crop&w=500&q=80'},
        ]
      },
      {
        'category': 'Minuman',
        'items': [
          {'name': 'Kopi Susu', 'url': 'https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Es Teh Manis', 'url': 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Juice Segar', 'url': 'https://images.unsplash.com/photo-1600271886742-f049cd451bba?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Matcha Latte', 'url': 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Boba Tea', 'url': 'https://images.unsplash.com/photo-1558857563-b371033873b8?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Coffee Float', 'url': 'https://images.unsplash.com/photo-1541167760496-1628856ab772?auto=format&fit=crop&w=500&q=80'},
        ]
      },
      {
        'category': 'Cemilan & Dessert',
        'items': [
          {'name': 'Roti Bakar', 'url': 'https://images.unsplash.com/photo-1584776296944-ab6fb57b0bff?auto=format&fit=crop&w=500&q=80'},
          {'name': 'French Fries', 'url': 'https://images.unsplash.com/photo-1576107232684-1279f390859f?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Donut', 'url': 'https://images.unsplash.com/photo-1551024709-8f23befc6f87?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Es Krim', 'url': 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?auto=format&fit=crop&w=500&q=80'},
          {'name': 'Waffle', 'url': 'https://images.unsplash.com/photo-1562376552-0d160a2f238d?auto=format&fit=crop&w=500&q=80'},
        ]
      }
    ];

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: Row(
                children: [
                  const Icon(Icons.photo_library, color: Colors.indigo),
                  const SizedBox(width: 8),
                  const Text('Pilih Foto Produk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () => Navigator.pop(dialogContext),
                  ),
                ],
              ),
              content: SizedBox(
                width: 520,
                child: DefaultTabController(
                  length: samplePhotos.length + 1,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Direct Upload Button Card
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.upload_file, color: Colors.white),
                          label: const Text(
                            '📁 Unggah Foto dari Galeri / Perangkat',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          onPressed: () async {
                            final deviceFile = await picker.pickImageFromDevice();
                            if (deviceFile != null && deviceFile.isNotEmpty) {
                              selectedResult = deviceFile;
                              Navigator.pop(dialogContext);
                            }
                          },
                        ),
                      ),

                      // Tabs for Categories
                      TabBar(
                        isScrollable: true,
                        labelColor: Colors.indigo,
                        unselectedLabelColor: Colors.grey.shade600,
                        indicatorColor: Colors.indigo,
                        indicatorWeight: 3,
                        tabs: [
                          const Tab(text: 'Semua Sampel'),
                          ...samplePhotos.map((cat) => Tab(text: cat['category'] as String)),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Tab Contents Grid
                      SizedBox(
                        height: 280,
                        child: TabBarView(
                          children: [
                            // Tab 1: All
                            _buildPhotoGrid(
                              samplePhotos.expand((c) => c['items'] as List<Map<String, String>>).toList(),
                              (url) {
                                selectedResult = url;
                                Navigator.pop(dialogContext);
                              },
                            ),
                            // Category Tabs
                            ...samplePhotos.map((cat) {
                              final items = cat['items'] as List<Map<String, String>>;
                              return _buildPhotoGrid(items, (url) {
                                selectedResult = url;
                                Navigator.pop(dialogContext);
                              });
                            }),
                          ],
                        ),
                      ),

                      const Divider(height: 24),

                      // Custom URL Input Row
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: urlController,
                              decoration: const InputDecoration(
                                labelText: 'URL Gambar / Base64 Kustom',
                                hintText: 'https://... atau data:image/...',
                                isDense: true,
                                border: OutlineInputBorder(),
                                prefixIcon: Icon(Icons.link, size: 18),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            ),
                            onPressed: () {
                              if (urlController.text.trim().isNotEmpty) {
                                selectedResult = urlController.text.trim();
                                Navigator.pop(dialogContext);
                              }
                            },
                            child: const Text('Gunakan'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );

    return selectedResult;
  }

  static Widget _buildPhotoGrid(List<Map<String, String>> items, Function(String) onSelect) {
    return GridView.builder(
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.1,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        final url = item['url']!;
        final name = item['name']!;

        return InkWell(
          onTap: () => onSelect(url),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: ProductImageView(
                    imageUrl: url,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                    color: Colors.black.withOpacity(0.65),
                    child: Text(
                      name,
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
