import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Color(0xFF168C4B),
        title: Row(
          children: [
            Icon(Icons.arrow_back_ios, color: Color(0xFFFFFFFF)),
            SizedBox(width: 10),
            CircleAvatar(child: Icon(Icons.person)),
            SizedBox(width: 10),
            Text(
              "John Safwat",
              style: TextStyle(
                color: Color(0xFFFFFFFF),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        actions: [
          Icon(Icons.call, color: Color(0xFFFFFFFF)),
          SizedBox(width: 15),
          Icon(Icons.videocam, color: Color(0xFFFFFFFF)),
          SizedBox(width: 15),
          Icon(Icons.more_vert, color: Color(0xFFFFFFFF)),
          SizedBox(width: 15),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/iPhone 16 - 1.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Color(0xFF168C4B),
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(15),
                                bottomLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                            ),
                            child: Text(
                              "Hello!",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Color(0xFF168C4B),
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(15),
                                bottomLeft: Radius.circular(15),
                                topLeft: Radius.circular(15),
                              ),
                            ),
                            child: Text(
                              "Hello!",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Container(
                            width: 300,
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Color(0xFF168C4B),
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(15),
                                bottomLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                            ),
                            child: Text(
                              "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? Its like the universe loves to surprise us when we least expect it! ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            width: 300,
                            height: 180,
                            decoration: BoxDecoration(
                              color: Color(0xFF168C4B),
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(15),
                                bottomLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                            ),
                            child: Center(
                              child: Image.asset("assets/images/image4.jpg"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Color(0xFF232D36),
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(15),
                                bottomLeft: Radius.circular(15),
                                topLeft: Radius.circular(15),
                              ),
                            ),
                            child: Text(
                              "What a Great Content Tp learn Flutter",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                        Padding(
                        padding: const EdgeInsets.all(10),
                          child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Container(
                                height: 50,
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.green),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.camera_alt, color: Colors.white,),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: TextField(

                                        decoration: InputDecoration(
                                          hintText: "Type a Message...",
                                          hintStyle: TextStyle(
                                            color: Colors.white,
                                          ),
                                          border: InputBorder.none,
                                        ),
                                      ),
                                    ),
                                    Icon(Icons.send, color: Colors.white),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 10),

                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                color: Color(0xFF168C4B),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.mic,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      //
      //
      // bottomNavigationBar: Container(
      //   height: 100,
      //   decoration: BoxDecoration(
      //     image: DecorationImage(
      //       image: AssetImage("assets/images/iPhone 16 - 1.png"),
      //       fit: BoxFit.cover,
      //     ),
      //   ),
      //   child: Padding(
      //     padding: const EdgeInsets.all(10),
      //     child: Row(
      //       children: [
      //         Expanded(
      //           child: Container(
      //             height: 50,
      //             padding: const EdgeInsets.symmetric(horizontal: 15),
      //             decoration: BoxDecoration(
      //               color: const Color(0xFF232D36),
      //               borderRadius: BorderRadius.circular(30),
      //             ),
      //             child: Row(
      //               children: [
      //                 const Icon(
      //                   Icons.camera_alt,
      //                   color: Colors.white,
      //                 ),
      //
      //                 const SizedBox(width: 10),
      //
      //                 Expanded(
      //                   child: TextField(
      //                     style: const TextStyle(
      //                       color: Colors.white,
      //                     ),
      //                     decoration: const InputDecoration(
      //                       hintText: "Type a Message...",
      //                       hintStyle: TextStyle(
      //                         color: Colors.white,
      //                       ),
      //                       border: InputBorder.none,
      //                     ),
      //                   ),
      //                 ),
      //
      //                 const Icon(
      //                   Icons.send,
      //                   color: Colors.white,
      //                 ),
      //               ],
      //             ),
      //           ),
      //         ),
      //
      //         const SizedBox(width: 10),
      //
      //         Container(
      //           height: 50,
      //           width: 50,
      //           decoration: const BoxDecoration(
      //             color: Color(0xFF168C4B),
      //             shape: BoxShape.circle,
      //           ),
      //           child: const Icon(
      //             Icons.mic,
      //             color: Colors.white,
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}
