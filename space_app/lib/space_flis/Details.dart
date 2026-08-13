import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:space_app/Tools/Images.dart';
import 'package:space_app/Tools/RowDetails.dart';
import '../Planets/Planets.dart';

class Details extends StatelessWidget {
  Planet planet;

  Details({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: -0,
                  top: -180,
                  child: Image(image: Images.earth, width: 400),
                ),

                Container(
                  height: 520,
                  decoration: const BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        Colors.transparent,
                        Colors.black54,
                        Colors.black,
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.red,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                ),

                Positioned(
                  top: 100,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      planet.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),


                Positioned(
                  bottom: -100,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: 400,
                    child: ModelViewer(
                      src: planet.models,
                      alt: 'A 3D model of the Earth',
                      iosSrc: planet.models,
                      ar: true,
                      autoRotate: true,
                      cameraControls: true,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 150),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "About",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    planet.about,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RowDetails(
                        title: 'Distanec from Sun (km)',
                        detail: planet.distance,
                      ),
                      RowDetails(
                        title: 'Length of day (hours)',
                        detail: planet.length,
                      ),
                      RowDetails(
                        title: 'Orbital Period (Earth)',
                        detail: planet.orbital,
                      ),
                      RowDetails(title: 'Radius (km)', detail: planet.radius),
                      RowDetails(title: 'Mess (Kg)', detail: planet.mass),
                      RowDetails(title: 'Gravity(m/s)', detail: planet.gravity),
                      RowDetails(
                        title: 'Surface Area(km)',
                        detail: planet.surface,
                      ),
                      SizedBox(height: 50),
                    ],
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
