// Manggala Budi Wiguno_1462300032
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
      home: const WelcomePage(),
    );
  }
}

// ======================= WELCOME PAGE =======================

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 30,
            vertical: 40,
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: const [
                  Text(
                    "Welcome to",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "PRAKTIKUM PAB 2026",
                    style: TextStyle(
                      fontSize: 22,
                    ),
                  ),
                ],
              ),

              const Text(
                "1462300032",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Image.network(
                'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
                height: 220,
              ),

              const Text(
                "Manggala Budi Wiguno",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(
                      255,
                      8,
                      236,
                      148,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainPage(),
                      ),
                    );
                  },

                  child: const Text(
                    "Masuk",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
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

// ======================= MAIN PAGE =======================

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  String selectedTitle = "Pengabdi Setan";
  String selectedGenre = "Horror";
  String selectedYear = "2017";

  String selectedImage =
      "https://m.media-amazon.com/images/M/MV5BZWQ5ZTcwNDEtYTQ1MS00MTlmLTlhYTUtNWU1YWFkMDMwMjAzXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg";

  String selectedPemain = "Tara Basro, Bront Palarae";
  String selectedDurasi = "1 jam 47 menit";
  String selectedStream = "Netflix";
  String selectedRating = "6.6 IMDb";

  @override
  Widget build(BuildContext context) {
    final pages = [
      CineFramePage(
        onMovieSelected: (
          title,
          genre,
          year,
          image,
          pemain,
          durasi,
          stream,
          rating,
        ) {
          setState(() {
            selectedTitle = title;
            selectedGenre = genre;
            selectedYear = year;
            selectedImage = image;
            selectedPemain = pemain;
            selectedDurasi = durasi;
            selectedStream = stream;
            selectedRating = rating;

            currentIndex = 1;
          });
        },
      ),

      DetailPage(
        title: selectedTitle,
        genre: selectedGenre,
        year: selectedYear,
        image: selectedImage,
        pemain: selectedPemain,
        durasi: selectedDurasi,
        stream: selectedStream,
        rating: selectedRating,
      ),

      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: Container(
        height: 75,
        color: const Color(0xff29A9FF),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navItem(Icons.home, "Home", 0),
            navItem(Icons.movie, "Movie", 1),
            navItem(Icons.person_outline, "Profile", 2),
          ],
        ),
      ),
    );
  }

  Widget navItem(IconData icon, String title, int index) {
    bool active = currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: active ? Colors.black : Colors.black54,
            size: 30,
          ),

          const SizedBox(height: 5),

          Text(
            title,
            style: TextStyle(
              color: active ? Colors.black : Colors.black54,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ======================= HOME PAGE =======================

class CineFramePage extends StatelessWidget {
  final Function(
    String,
    String,
    String,
    String,
    String,
    String,
    String,
    String,
  ) onMovieSelected;

  const CineFramePage({
    super.key,
    required this.onMovieSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          "CINEFRAME",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),

                  child: Image.network(
                    "https://th.bing.com/th/id/R.a1175a02a39a2af0bb1a046f414d370f?rik=yLH7YmmHYgVzew&riu=http%3a%2f%2fcarifilms.com%2fwp-content%2fuploads%2f2019%2f10%2fMV5BZmIwOTU1NDctODU1Ni00YTFjLThlMGEtNmY1ZDJlZGM0YTlmXkEyXkFqcGdeQXVyNTA5OTk4MjA%40.jpg&ehk=ZLB86UHsQbqR4YUR6cuEIo07vlGz16oulwSgWDjRekM%3d&risl=&pid=ImgRaw&r=0",
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(width: 15),

                const Text(
                  "Joko Anwar",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 20,
                childAspectRatio: 0.62,

                children: [

                  movieCard(
                    context,
                    "Pengabdi Setan",
                    "Horror",
                    "2017",
                    "https://m.media-amazon.com/images/M/MV5BZWQ5ZTcwNDEtYTQ1MS00MTlmLTlhYTUtNWU1YWFkMDMwMjAzXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
                    "Tara Basro, Bront Palarae",
                    "1 jam 47 menit",
                    "Netflix",
                    "6.6 IMDb",
                  ),

                  movieCard(
                    context,
                    "Perempuan Tanah Jahanam",
                    "Thriller",
                    "2019",
                    "https://cdn.shopify.com/s/files/1/0019/2105/6881/files/perempuan_tanah_jahanam.jpg?v=1701302432",
                    "Tara Basro, Ario Bayu",
                    "1 jam 46 menit",
                    "Disney Hotstar",
                    "6.9 IMDb",
                  ),

                  movieCard(
                    context,
                    "Siksa Kubur",
                    "Drama",
                    "2024",
                    "https://cinemags.org/wp-content/uploads/2024/01/Teaser-Poster-Siksa-Kubur-1.jpg",
                    "Faradina Mufti, Reza Rahadian",
                    "1 jam 57 menit",
                    "Bioskop",
                    "7.0 IMDb",
                  ),

                  movieCard(
                    context,
                    "Gundala",
                    "Action",
                    "2019",
                    "https://ecs7.tokopedia.net/blog-tokopedia-com/uploads/2019/08/poster-film-gundala-2019.jpg",
                    "Abimana Aryasatya",
                    "2 jam 3 menit",
                    "Netflix",
                    "6.2 IMDb",
                  ),

                  movieCard(
                    context,
                    "Janji Joni",
                    "Comedy",
                    "2005",
                    "https://m.media-amazon.com/images/M/MV5BMTU1NDk3MzUwOF5BMl5BanBnXkFtZTcwMDE3MDkyMQ@@._V1_UY1200_CR114,0,630,1200_AL_.jpg",
                    "Nicholas Saputra",
                    "1 jam 25 menit",
                    "Netflix",
                    "7.1 IMDb",
                  ),

                  movieCard(
                    context,
                    "Kala",
                    "Mystery",
                    "2007",
                    "https://upload.wikimedia.org/wikipedia/id/8/8d/Poster_kala.jpg",
                    "Fachri Albar",
                    "1 jam 46 menit",
                    "Disney Hotstar",
                    "7.0 IMDb",
                  ),

                  movieCard(
                    context,
                    "Modus Anomali",
                    "Thriller",
                    "2012",
                    "https://obsessionb.com/wp-content/uploads/2012/12/modus-anomali-poster032212.jpg",
                    "Rio Dewanto",
                    "1 jam 27 menit",
                    "Netflix",
                    "6.4 IMDb",
                  ),

                  movieCard(
                    context,
                    "A Copy of My Mind",
                    "Drama",
                    "2015",
                    "https://media.fstatic.com/IKRtcBmLFuB5Wp5T9VTd9uQnTZY=/322x478/smart/filters:format(webp)/media/movies/covers/2015/08/a-copy-of-my-mind_t130201.jpg",
                    "Chicco Jerikho",
                    "1 jam 56 menit",
                    "Prime Video",
                    "6.8 IMDb",
                  ),

                  movieCard(
                    context,
                    "Pintu Terlarang",
                    "Horror",
                    "2009",
                    "https://m.media-amazon.com/images/M/MV5BOTQ3NzMzNjk0OF5BMl5BanBnXkFtZTcwMzcxMzQ5MQ@@._V1_FMjpg_UX1000_.jpg",
                    "Fachri Albar",
                    "1 jam 55 menit",
                    "Netflix",
                    "7.0 IMDb",
                  ),

                  movieCard(
                    context,
                    "Dead Time",
                    "Action",
                    "2007",
                    "https://www.themoviedb.org/t/p/original/LrhncQStB9IH3jDeQVe00m4MHf.jpg",
                    "Winky Wiryawan",
                    "1 jam 30 menit",
                    "Disney Hotstar",
                    "6.5 IMDb",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget movieCard(
    BuildContext context,
    String title,
    String genre,
    String year,
    String image,
    String pemain,
    String durasi,
    String stream,
    String rating,
  ) {
    return GestureDetector(
      onTap: () {
        onMovieSelected(
          title,
          genre,
          year,
          image,
          pemain,
          durasi,
          stream,
          rating,
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),

                child: Image.network(
                  image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),

              child: Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      genre,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================= MOVIE PAGE =======================

class DetailPage extends StatelessWidget {
  final String title;
  final String genre;
  final String year;
  final String image;
  final String pemain;
  final String durasi;
  final String stream;
  final String rating;

  const DetailPage({
    super.key,
    required this.title,
    required this.genre,
    required this.year,
    required this.image,
    required this.pemain,
    required this.durasi,
    required this.stream,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "Movie",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),

                child: Image.network(
                  image,
                  height: 260,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              detailItem("Tahun", year),
              detailItem("Durasi", durasi),
              detailItem("Genre", genre),
              detailItem("Pemain", pemain),
              detailItem("Stream", stream),
              detailItem("Rating", rating),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),

                  onPressed: () {},

                  child: const Text(
                    "WATCH",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: OutlinedButton(
                  onPressed: () {},

                  child: const Text(
                    "MORE DETAILS",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget detailItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: Text(
        "$title : $value",
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// ======================= PROFILE PAGE =======================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget profileItem(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),

      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.black12,
          ),
        ),
      ),

      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.blue,
            size: 30,
          ),

          const SizedBox(width: 20),

          Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [
          Container(
            height: 220,
            width: double.infinity,

            decoration: const BoxDecoration(
              color: Color(0xffE9EEFF),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(150),
                bottomRight: Radius.circular(150),
              ),
            ),

            child: const Center(
              child: Text(
                "Profile",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Transform.translate(
            offset: const Offset(0, -60),

            child: CircleAvatar(
              radius: 55,
              backgroundColor: Colors.white,

              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey.shade200,

                child: const Icon(
                  Icons.person_outline,
                  size: 60,
                  color: Colors.blue,
                ),
              ),
            ),
          ),

          profileItem(Icons.badge_outlined, "PAB 2026"),
          profileItem(Icons.phone_outlined, "1462300032"),
          profileItem(Icons.email_outlined, "manggala.budi81@gmail.com"),
          profileItem(Icons.location_on_outlined, "Surabaya"),
          profileItem(Icons.camera_alt_outlined, "pab2026"),
        ],
      ),
    );
  }
}