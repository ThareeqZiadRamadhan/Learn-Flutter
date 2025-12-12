import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange, // Warna tema orange agar seperti makanan
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// --- 1. MODEL DATA (Kerangka Data Resep) ---
class Recipe {
  final String name;
  final String imageUrl;
  final String description;
  final List<String> ingredients;

  Recipe({
    required this.name,
    required this.imageUrl,
    required this.description,
    required this.ingredients,
  });
}

// --- 2. DATA DUMMY (Data Palsu) ---
final List<Recipe> recipeList = [
  Recipe(
    name: 'Nasi Goreng Spesial',
    imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?q=80&w=1000&auto=format&fit=crop',
    description: 'Nasi goreng khas Indonesia dengan bumbu rempah pilihan dan telur mata sapi.',
    ingredients: ['Nasi Putih', 'Telur', 'Bawang Merah', 'Kecap Manis', 'Garam'],
  ),
  Recipe(
    name: 'Spaghetti Bolognese',
    imageUrl: 'https://images.unsplash.com/photo-1622973536968-3ead9e780960?q=80&w=1000&auto=format&fit=crop',
    description: 'Pasta klasik Italia dengan saus daging tomat yang gurih.',
    ingredients: ['Pasta Spaghetti', 'Daging Cincang', 'Saus Tomat', 'Keju Parmesan', 'Oregano'],
  ),
  Recipe(
    name: 'Salad Buah Segar',
    imageUrl: 'https://images.unsplash.com/photo-1519996529931-28324d1a6390?q=80&w=1000&auto=format&fit=crop',
    description: 'Campuran buah-buahan segar dengan dressing yogurt dan keju.',
    ingredients: ['Apel', 'Anggur', 'Melon', 'Yogurt', 'Susu Kental Manis', 'Keju Parut'],
  ),
];

// --- 3. HALAMAN UTAMA (List Menu) ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resep Masakan', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orangeAccent,
      ),
      body: ListView.builder(
        itemCount: recipeList.length,
        itemBuilder: (context, index) {
          final recipe = recipeList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 4, // Memberi efek bayangan
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(recipe: recipe),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Gambar Resep
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      recipe.imageUrl,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => 
                        const SizedBox(height: 200, child: Center(child: Text("Gagal memuat gambar"))),
                    ),
                  ),
                  // Judul Resep
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipe.name,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          recipe.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- 4. HALAMAN DETAIL ---
class DetailScreen extends StatelessWidget {
  final Recipe recipe;

  const DetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView( // Pakai CustomScrollView agar gambar bisa discroll dengan efek keren
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(recipe.name, style: const TextStyle(color: Colors.white, shadows: [Shadow(color: Colors.black, blurRadius: 10)])),
              background: Image.network(
                recipe.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Deskripsi",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(recipe.description, style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 20),
                    const Text(
                      "Bahan-bahan",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    // Menampilkan list bahan
                    ...recipe.ingredients.map((ingredient) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          const Icon(Icons.circle, size: 8, color: Colors.orange),
                          const SizedBox(width: 10),
                          Text(ingredient, style: const TextStyle(fontSize: 16)),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}