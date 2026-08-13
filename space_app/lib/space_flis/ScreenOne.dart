import 'package:flutter/material.dart';

import 'package:space_app/Tools/AppColors.dart';
import 'package:space_app/space_flis/Details.dart';

import '../Planets/Planets.dart';
import '../Tools/Images.dart';

class ScreenOne extends StatefulWidget {
  static const routeName = "one";

  const ScreenOne({super.key});

  @override
  State<ScreenOne> createState() => _ScreenOneState();
}

int currentIndex = 0;
List<Planet> planets = [
  Planet(
    models: "assets/models/mercury.glb",
    name: "Mercury",
    image: Images.mercury,
    about:
        "The Sun is the heart of our solar system, a massive ball"
        " of plasma that provides heat, light, and energy to everything"
        " within its gravitational pull. Its immense size and temperature are"
        " fueled by nuclear fusion, a process that combines hydrogen atoms into helium, "
        "releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing,"
        " influences solar activity like sunspots and solar flares, affecting space weather and potentially"
        " disrupting Earth-based technologies",
    length: "1407.6",
    gravity: "3.7",
    orbital: "0.24",
    radius: "2439.7",
    distance: "57909227",
    mass: " 3.301 × 10²³",
    surface: "7.48 × 10⁷",
  ),
  Planet(
    models: "assets/models/venus.glb",
    name: "Venus",
    image: Images.venus,
    about:
        "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.",
    distance: "108209072",
    length: "5832.2",
    orbital: "0.62",
    radius: "6051.8",
    mass: "4.867 × 10²⁴",
    gravity: "8.87",
    surface: "4.60 × 10⁸",
  ),
  Planet(
    models: "assets/models/earth.glb",
    name: "Earth",
    image: Images.earth,
    about:
        "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",
    length: "1407.6",
    gravity: "3.7",
    orbital: "0.24",
    radius: "2439.7",
    distance: "57909227",
    mass: " 3.301 × 10²³",
    surface: "7.48 × 10⁷",
  ),
  Planet(
    models: "assets/models/mars.glb",
    name: "Mars",
    image: Images.mars,
    about:
        "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface.",
    length: "1407.6",
    gravity: "3.7",
    orbital: "0.24",
    radius: "2439.7",
    distance: "57909227",
    mass: " 3.301 × 10²³",
    surface: "7.48 × 10⁷",
  ),
  Planet(
    models: "assets/models/jupiter.glb",
    name: "Jupiter",
    image: Images.jupiter,
    about:
        "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.",
    length: "1407.6",
    gravity: "3.7",
    orbital: "0.24",
    radius: "2439.7",
    distance: "57909227",
    mass: " 3.301 × 10²³",
    surface: "7.48 × 10⁷",
  ),
  Planet(
    models: "assets/models/saturn.glb",
    name: "saturn",
    image: Images.saturn,
    about:
        "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.",
    length: "1407.6",
    gravity: "3.7",
    orbital: "0.24",
    radius: "2439.7",
    distance: "57909227",
    mass: " 3.301 × 10²³",
    surface: "7.48 × 10⁷",
  ),
  Planet(
    models: "assets/models/neptune.glb",
    name: "neptune",
    image: Images.neptune,
    about:
        "Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.",
    length: "1407.6",
    gravity: "3.7",
    orbital: "0.24",
    radius: "2439.7",
    distance: "57909227",
    mass: " 3.301 × 10²³",
    surface: "7.48 × 10⁷",
  ),
  Planet(
    models: "assets/models/sun.glb",
    name: "sun",
    image: Images.sun,
    about:
        "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",
    length: "1407.6",
    gravity: "3.7",
    orbital: "0.24",
    radius: "2439.7",
    distance: "57909227",
    mass: " 3.301 × 10²³",
    surface: "7.48 × 10⁷",
  ),
  Planet(
    models: "assets/models/uranus.glb",
    name: "uranus",
    image: Images.uranus,
    about:
        "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.",
    length: "1407.6",
    gravity: "3.7",
    orbital: "0.24",
    radius: "2439.7",
    distance: "57909227",
    mass: " 3.301 × 10²³",
    surface: "7.48 × 10⁷",
  ),
];

class _ScreenOneState extends State<ScreenOne> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // image top
          Positioned(
            top: -180,
            left: -80,
            child: Image(image: Images.earth, width: 500),
          ),

          Positioned(
            left: -44,
            top: -200,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [Colors.transparent, Colors.black54, Colors.black],
                ),
              ),
            ),
          ),

          Positioned(
            left: 130,
            top: 100,
            child: Text(
              "Explore",
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
          ),
          Positioned(
            left: 10,
            top: 200,
            child: Text(
              "Which Plants \n would you like to explore",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                height: 0,
              ),
            ),
          ),

          Positioned(
            top: 300,
            left: 30,
            child: Row(
              children: [Image(image: planets[currentIndex].image, width: 350)],
            ),
          ),
          Positioned(
            bottom: 180,
            right: 20,
            child: CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.red,
              child: IconButton(
                onPressed: () {
                  nextPlanets();
                },
                icon: Icon(Icons.arrow_forward, color: AppColors.white),
              ),
            ),
          ),
          Positioned(
            bottom: 180,
            left: 20,
            child: CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.red,
              child: IconButton(
                onPressed: () {
                  previousPlanet();
                },
                icon: Icon(Icons.arrow_back, color: AppColors.white),
              ),
            ),
          ),
          Positioned(
            bottom: 190,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                (planets[currentIndex].name),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 40,
            child: SizedBox(
              height: 65,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          Details(planet: planets[currentIndex]),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(35),
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 10),
                    Text(
                      "Explore ${planets[currentIndex].name}",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void nextPlanets() {
    if (currentIndex < planets.length - 1) {
      setState(() {
        currentIndex++;
      });
    }
  }

  void previousPlanet() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
    }
  }
}
