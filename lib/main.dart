import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      locale: Locale('en'),
      supportedLocales: [Locale('en'), Locale('ar')],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      title: 'Container 1',
      home: MyContainer1(),
      // theme: ThemeData(
      //   primaryColor: Colors.indigo,
      //   brightness: Brightness.dark,
      // ),
      debugShowCheckedModeBanner: false,
      debugShowMaterialGrid: false,
    );
  }
}

class MyContainer1 extends StatelessWidget {
  const MyContainer1({super.key});

  @override
  Widget build(BuildContext context) {
    //ui.window diprecated
    //final viewPadding = ui.window.viewPadding;
    //final pixelRatio = ui.window.devicePixelRatio;

    final view = View.of(context); // view yang aktif sedang merender wigeet ini
    final padding = view.viewPadding;
    final ratio = view.devicePixelRatio;
    /*
    Gunakan View.of(context) setiap kali kamu butuh padding, DPI, atau ukuran layar.
    Gunakan MediaQuery.of(context) untuk kebutuhan UI umum (lebih praktis, dan otomatis update saat orientasi berubah).
    Hanya gunakan fromViewPadding() kalau kamu perlu konversi manual (misalnya bikin SafeArea custom).
    */

    //final insets = EdgeInsets.fromViewPadding(padding, ratio);

    //print('Current text direction: ${Directionality.of(context)}');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Dashboard"),
        actions: const [],
      ),

      // body: SingleChildScrollView(
      //   child: Center(
      //     child: Container(
      //       alignment: AlignmentDirectional.centerStart,
      //       padding: const EdgeInsets.all(20.0),
      //       decoration: BoxDecoration(color: Colors.amber),
      //       child: const Column(children: [Text("Hi Container")]),
      //     ),
      //   ),
      // ),
      //Container
      /* 
      body: Container(
        alignment: Alignment.center,
        color: Colors.orange,
        child: Text("Container"),
      ),
      */
      /* 
      // Child mengikuti alignment container
      body: Container(
        alignment: Alignment.topLeft,
        //constraints: BoxConstraints.expand(),
        color: Colors.amber,
        child: Text("Container"),
      ),
      */
      /*
      body: Container(
        width: 200,
        height: 200,
        color: Colors.amber,
        alignment: Alignment.bottomRight,
        child: Text("Align Test"),
      ),
      */
      /*
      body: Container(
        color: Colors.amber,
        width: double.infinity, // right over flow fixel  , double.infinite
        height: 200,
        //Column (sebagai satu widget) akan diletakkan di kanan tengah container.
        alignment: Alignment.bottomCenter,
        //Tapi teks di dalam Column tidak ikut bergeser ke kanan,
        //karena mereka mengikuti alignment milik Column sendiri (default: center).
        child: Row(children: [Text("text A"), Text('Text B'), Text('Text C')]),
      ),
      */
      // testing cara autosave
      // body : Column(
      //   children: [
      //     Text("text"),
      //     SizedBox(height: 10),
      //     Icon(Icons.home),
      //   ],
      // )

      /*
      body: Padding(
        padding: EdgeInsets.fromViewPadding(padding, ratio),
        child: Container(
          color: Colors.blue,
          child: Center(child: Text("Safe Area Halooo!")),
        ),
      ),
      */

      //margin ruang kosong di luar container
      /*
      body: Container(
        color: Colors.amber,
        margin: EdgeInsets.fromViewPadding(padding, ratio),
        // EdgeInsets.symmetric( vertical: 20.0,horizontal: 10.0,),
        //EdgeInsets.only(10.0)// EdgeInsets.fromLTRB(30, 5, 20, 10), // EdgeInsets.all(10)
      ),
      */
      //test EdgeInsetsDirectional RTL LTR arabic
      /*
      body: Container(
        color: Colors.green,
        padding: const EdgeInsetsDirectional.only(start: 20, top: 10),
        child: const Text('مرحبا Flutter! test'),
      ),
      */
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(8.0),
        crossAxisSpacing: 8.0, // horizontal spacing between grid items
        mainAxisSpacing: 8.0, //vertical spacing between grid items
        children: [
          Container(
            color: Colors.teal,
            child: const Center(
              child: Text(
                "text",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10.0),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          //Container
          Container(
            /*
            GridView yang memegang kendali penuh atas ukuran item agar 
            semua item sejajar dan konsisten. 
            Property width dan height pada Container di dalam grid 
            menjadi tidak berpengaruh.
            Saat Container tidak berada di dalam widget yang membatasi ukurannya, seperti Row, Column, atau Center.
            Kapan width / height berpengaruh ? 
            Saat kita membungkusnya dengan widget lain yang 
            mengizinkan ukuran bebas, misalnya SizedBox
            */
            width: 40, //fixed width (ignored in gridview but illustrative)
            height: 40, // fixed height (ignored in gridview but illustrative)
            color: Colors.blue,
            child: const Center(
              child: Text(
                "Container 2 \n Fixed Size",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.0),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          //3. Container with padding and content alignment
          Container(
            //padding space didalam container disekitar child , margin di luar container
            padding: const EdgeInsets.all(20.0),
            // mengatur posisi child
            alignment: Alignment.bottomLeft,
            color: Colors.orange,
            // child: const Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Text("text"),
            //     SizedBox(width: 10),
            //     Text("text", style: TextStyle(fontSize: 10.0)),
            //   ],
            // ),
            child: const Text(
              "Container 3 Implementasi Padding & Alignment",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10.0),
              textAlign: TextAlign.center,
            ),
          ),
          //4. Container with margin & border
          Container(
            //space di luar container
            margin: const EdgeInsets.all(18.0),
            //color: Colors.teal,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              // jika grey 900 tidak ada tdk akan error, jika tidak ada warna biasa
              border: Border.all(width: 2.0, color: Colors.grey[900]!),
            ),
            child: const Center(
              child: Text(
                "Container 4 \n Margin & Border",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10.0),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          //5. Container with gradien background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [Colors.blue, Colors.red],
              ),
            ),
            child: const Center(
              child: Text(
                "Container 5 \n Gradient",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10.0),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          //6. Container Radial Gradient
          //
          // Container(
          //   height: 180,
          //   margin: const EdgeInsets.all(8),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     borderRadius: BorderRadius.circular(12),
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.grey.withBlue(20),
          //         spreadRadius: 1.0,
          //         blurRadius: 5.0,
          //         offset: const Offset(0, 3),
          //       ),
          //     ],
          //   ),
          //   child: Column(
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: [
          //       // gambar product
          //       Container(
          //         height: 180,
          //         decoration: const BoxDecoration(
          //           borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
          //           image: DecorationImage(
          //             image: NetworkImage(
          //               "https://mills.co.id/cdn/shop/products/14c626bd-cc27-4871-b5df-4dba4f49991e-sportage-cl-04.jpg?v=1706085072&width=1946",
          //             ),
          //             fit: BoxFit.cover,
          //           ),
          //         ),
          //       ),
          //       const Padding(
          //         padding: EdgeInsetsGeometry.all(12),
          //         child: Column(
          //           crossAxisAlignment: CrossAxisAlignment.start,
          //           children: [
          //             Text(
          //               "Sepatu Mils",
          //               style: TextStyle(fontSize: 10.0, fontWeight: FontWeight.bold),
          //             ),
          //             SizedBox(height: 2),
          //             Text("Rp. 150,000", style: TextStyle(color: Colors.green)),
          //           ],
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          Container(
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(20.0), // rounded corners
              boxShadow: const [
                BoxShadow(
                  color: Colors.black87, // Darker shadow color
                  blurRadius: 10.0, // Blur radius lebih besar untuk penonjolan bayangan
                  offset: Offset(6, 6), // Slightly / pegeseran larger shadow offset
                ),
              ],
            ),
            alignment: Alignment.center,
            child: const Text(
              "Container Border Radius ",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10.0),
            ),
          ),
          // Container foregroundDecoration , image network
          Container(
            foregroundDecoration: BoxDecoration(border: Border.all(width: 2.0, color: Colors.red)),
            child: Image.network(
              "https://images.unsplash.com/photo-1484517586036-ed3db9e3749e?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=687&q=80",
              width: 200.0,
              height: 200.0,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.grey[400]!),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                border: InputBorder.none,
                icon: Icon(Icons.search),
              ),
            ),
          ),

          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blue, width: 3),
              image: const DecorationImage(
                image: NetworkImage('https://avatar.iran.liara.run/public/boy?username=Ash'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Contener with Rotate container
          Transform.rotate(
            angle: -0.1,
            child: Container(
              color: Colors.pink,
              child: const Center(
                child: Text(
                  "Container \n Rotate Content",
                  style: TextStyle(
                    fontSize: 12.0,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          // Transform.scale(
          //   //Efeknya mirip seperti zoom in atau zoom out.
          //   // 0.8 mengecil menjadi 80%
          //   scale: 1.2, // Membesarkan ukuran konten 1.2x (20% lebih besar)
          //   child: Container(
          //     color: Colors.pink,
          //     child: const Center(
          //       child: Text(
          //         "Container \n Transformation ",
          //         style: TextStyle(
          //           fontSize: 12.0,
          //           color: Colors.white,
          //           fontWeight: FontWeight.bold,
          //         ),
          //         textAlign: TextAlign.center,
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),

      //body: _ContohAlert(context),
      // body: _ContohArab(),

      //body: _ContoxBoxDecoration1(),

      // body: Container(
      //   decoration: BoxDecoration(color: Colors.orange),
      //   child: Text("text", style: TextStyle(fontSize: 10.0)),
      // ),

      //pengunaan border pada row harus menggunakan
      //body: _ContohRowBorder(),

      //dpt mengcontrol penuh per-child dengan Align
      //body: _ContohAlign(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.ac_unit),
      ),
    );
  }

  //Contoh contoh widget

  static Widget _ContohAlert(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              backgroundColor: Colors.amber[50], // 🎨 warna background
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16), // 🎨 sudut melengkung
              ),
              title: const Row(
                children: [
                  Icon(Icons.warning, color: Colors.orange, size: 28), // ⚠️ ikon
                  SizedBox(width: 8),
                  Text('Peringatan!'),
                ],
              ),
              content: const Text(
                'Apakah Anda yakin ingin menghapus data ini? Tindakan ini tidak dapat dibatalkan.',
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    // aksi hapus di sini
                    Navigator.pop(context);
                  },
                  child: const Text("Hapus"),
                ),
              ],
            ),
          );
        },
        child: const Text("Tampilkan Peringatan"),
      ),
    );
  }

  static Widget _ContohArab(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Dialog Contoh'),
              content: const Text(' Perhatikan bahasa tombol dibawah!'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
              ],
            ),
          );
        },
        child: const Text("tampilkan Dialog"),
      ),
    );
  }

  /* 
  * No.4 Align 
  * dpt mengcontrol penuh per-child dengan Align
  */
  //Align
  static Widget _ContohAlign() {
    return Container(
      color: Colors.amber,
      width: 200,
      height: 200,
      // Align mengkontrol penuh child text
      child: const Align(alignment: AlignmentGeometry.topCenter, child: Text("Container Align")),
    );
  }

  static Widget _ContoxBoxDecoration1() {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.blue[100],
        border: Border.all(color: Colors.blue, width: 3),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(4, 4))],
        gradient: const LinearGradient(
          colors: [Colors.blue, Colors.purple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        image: const DecorationImage(
          image: AssetImage('assets/images/panda.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  /* 
  * No.5 Align 
  * Row dengan border
  */
  static Widget _ContohRowBorder() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Row tanpa border
          const Text('Row tanpa border', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [Text('A'), Text('B'), Text('C')],
          ),
          const Divider(height: 32),

          //Row dibungkus Container (border di luar seluruh Row)
          const Text(
            'Row dibungkus Container (border di luar seluruh Row)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(8),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [Text('Item 1'), Text('Item 2'), Text('Item 3')],
            ),
          ),

          const Divider(height: 32),
          //Setiap item Row punya border sendiri
          const Text(
            'Setiap item Row punya border sendiri',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _borderedItem('Apple', Colors.green),
              _borderedItem('Banana', Colors.orange),
              _borderedItem('Cherry', Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _borderedItem(String text, Color color) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
