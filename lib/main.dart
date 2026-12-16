import 'package:flutter/material.dart';
import 'rent_page.dart';
void main() {
  runApp(const MyApp());
}

String currentLang = 'English';
String tr(String en, String hi) {
  return currentLang == 'Hindi' ? hi : en;
}

List<String> favList = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KAAM AUTO',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE8EEF5),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

// LOGIN PAGE
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginState();
}

class _LoginState extends State<LoginPage> {
  TextEditingController nameC = TextEditingController();
  TextEditingController phoneC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Center(
                  child: Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      gradient: const LinearGradient(colors: [Color(0xFFFF9A6B), Color(0xFF6A8DFF)]),
                    ),
                    child: const Center(child: Text('K', style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900))),
                  ),
                ),
                const SizedBox(height: 16),
                const Center(child: Text('KAAM AUTO', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Color(0xFF1A2A4A)))),
                Center(child: Text(tr('Sab Kaam, Ek App', 'सब काम, एक ऐप'), style: const TextStyle(color: Colors.grey, fontSize: 14))),
                const SizedBox(height: 32),
                Text(tr('Welcome Back!', 'वापस स्वागत है!'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(tr('Login to book all services', 'लॉगिन करके सभी सेवाएं बुक करें'), style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 24),
                Text(tr('Your Name', 'आपका नाम'), style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                  child: TextField(controller: nameC, decoration: const InputDecoration(hintText: 'Ex: Aman Kumar', border: InputBorder.none, icon: Icon(Icons.person, color: Colors.orange))),
                ),
                const SizedBox(height: 16),
                Text(tr('Mobile Number', 'मोबाइल नंबर'), style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                  child: TextField(controller: phoneC, keyboardType: TextInputType.phone, decoration: const InputDecoration(hintText: 'Ex: 98765 43210', border: InputBorder.none, icon: Icon(Icons.phone, color: Colors.orange), prefixText: '+91 ')),
                ),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (c) => const OtpPage()));
                  },
                  child: Container(height: 54, width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), gradient: const LinearGradient(colors: [Color(0xFFFF9A6B), Color(0xFF6A8DFF)])), child: Center(child: Text(tr('Send OTP', 'ओटीपी भेजें'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)))),
                ),
                const SizedBox(height: 14),
                Center(child: Text(tr('By continuing you agree to Terms', 'जारी रखकर आप शर्तों से सहमत हैं'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey, fontSize: 12))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// OTP PAGE
class OtpPage extends StatefulWidget {
  const OtpPage({super.key});
  @override
  State<OtpPage> createState() => _OtpState();
}

class _OtpState extends State<OtpPage> {
  TextEditingController otpC = TextEditingController();
  String msg = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(title: Text(tr('Verify OTP', 'ओटीपी सत्यापित करें')), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Text(tr('Enter OTP', 'ओटीपी डालें'), style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                Text(tr('OTP sent to your mobile number.', 'आपके मोबाइल नंबर पर ओटीपी भेजा गया है।'), style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: const Text('Demo OTP: 1234', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange))),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                  child: TextField(controller: otpC, keyboardType: TextInputType.number, textAlign: TextAlign.center, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 10), decoration: const InputDecoration(hintText: '1234', border: InputBorder.none)),
                ),
                const SizedBox(height: 12),
                Text(msg, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () {
                    if (otpC.text == '1234') {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const HomePage()));
                    } else {
                      setState(() {
                        msg = tr('Wrong OTP! Enter 1234', 'गलत ओटीपी है! 1234 डालें');
                      });
                    }
                  },
                  child: Container(height: 54, width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), gradient: const LinearGradient(colors: [Color(0xFFFF9A6B), Color(0xFF6A8DFF)])), child: Center(child: Text(tr('Verify OTP', 'ओटीपी सत्यापित करें'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)))),
                ),
                const SizedBox(height: 16),
                Center(child: Text(tr('Did not get OTP? Resend OTP', 'ओटीपी नहीं आया? फिर से भेजें'), style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

List<Map<String, dynamic>> allServices = [
  {'t': 'Plumber - Ramesh', 's': 'Bhopal - 4.9 Star', 'pr': 'Rs 199', 'i': Icons.plumbing, 'c': Colors.blue},
  {'t': 'Electrician - Suresh', 's': 'Bhopal - Same Day', 'pr': 'Rs 249', 'i': Icons.electrical_services, 'c': Colors.orange},
  {'t': 'Home Cleaning', 's': 'Bhopal - Deep Cleaning', 'pr': 'Rs 999', 'i': Icons.cleaning_services, 'c': Colors.teal},
  {'t': 'AC Repair', 's': 'Bhopal - All Brands', 'pr': 'Rs 399', 'i': Icons.ac_unit, 'c': Colors.indigo},
  {'t': 'City Bus', 's': 'Bhopal - Bus Stand', 'pr': 'Rs 20', 'i': Icons.directions_bus, 'c': Colors.purple},
  {'t': 'Auto Rickshaw', 's': 'Bhopal - City Area', 'pr': 'Rs 50', 'i': Icons.directions_bike, 'c': Colors.orange},
  {'t': 'Taxi - Bhopal to Indore', 's': 'Bhopal - Full Day', 'pr': 'Rs 3500', 'i': Icons.local_taxi, 'c': Colors.blue},
  {'t': 'Personal Loan', 's': 'Bhopal - 10.5%', 'pr': 'Rs 5 Lakh tak', 'i': Icons.account_balance, 'c': Colors.green},
  {'t': 'Computer Course - Basic', 's': 'Bhopal - 3 Month', 'pr': 'Rs 4999', 'i': Icons.computer, 'c': Colors.blue},
  {'t': 'English Speaking', 's': 'Bhopal - Offline', 'pr': 'Rs 2999', 'i': Icons.language, 'c': Colors.orange},
  {'t': 'Coding - Flutter', 's': 'Bhopal - Online', 'pr': 'Rs 9999', 'i': Icons.code, 'c': Colors.purple},
  {'t': 'Construction Labour', 's': 'Bhopal - Daily Wages', 'pr': 'Rs 500/day', 'i': Icons.construction, 'c': Colors.orange},
  {'t': 'Delivery Boy', 's': 'Bhopal - Bike Must', 'pr': 'Rs 12000/mo', 'i': Icons.delivery_dining, 'c': Colors.blue},
  {'t': 'Sharma General Store', 's': 'Bhopal - Kirana', 'pr': 'Open', 'i': Icons.store, 'c': Colors.green},
  {'t': 'Gupta Mobile Shop', 's': 'Bhopal - Mobile + Repair', 'pr': 'Open', 'i': Icons.smartphone, 'c': Colors.blue},
  {'t': '2 BHK Flat - Arera Colony', 's': 'Bhopal - 950 sq ft', 'pr': 'Rs 45 Lakh', 'i': Icons.home, 'c': Colors.orange},
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _H();
}

class _H extends State<HomePage> {
  int s = 0;
  String selectedLocation = 'Bhopal, Madhya Pradesh';

  Widget homeContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Row(
              children: [
                Container(height: 58, width: 58, decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), gradient: const LinearGradient(colors: [Color(0xFFFF9A6B), Color(0xFF6A8DFF)])), child: const Center(child: Text('K', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)))),
                const SizedBox(width: 10),
                const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('KAAM', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF1A2A4A), height: 0.9)), Text('AUTO', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF1A2A4A), height: 0.9))]),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (c) => const NotificationsPage()));
                  },
                  child: Stack(children: [Container(height: 42, width: 42, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: const Icon(Icons.notifications, color: Colors.grey)), Positioned(right: 6, top: 6, child: Container(height: 12, width: 12, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)))]),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      s = 3;
                    });
                  },
                  child: Container(height: 42, width: 42, decoration: BoxDecoration(color: Colors.orange.withOpacity(0.15), shape: BoxShape.circle, border: Border.all(color: Colors.orange)), child: const Icon(Icons.person, color: Colors.orange)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () async {
                final result = await Navigator.push(context, MaterialPageRoute(builder: (c) => LocationPage(current: selectedLocation)));
                if (result != null) {
                  setState(() {
                    selectedLocation = result;
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: Row(children: [const Icon(Icons.location_on, color: Color(0xFFFF9A6B)), const SizedBox(width: 8), Expanded(child: Text(selectedLocation, style: const TextStyle(fontWeight: FontWeight.w600))), Text(tr('Change', 'बदलें'), style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12)), const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey)]),
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) => const SearchPage()));
              },
              child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Icon(Icons.search, color: Color(0xFFFF9A6B)), const SizedBox(width: 8), Expanded(child: Text(tr('Search for services...', 'सेवाएं खोजें...'), style: const TextStyle(color: Colors.grey)))])),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) => const OffersPage()));
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: const LinearGradient(colors: [Color(0xFFFFE8D9), Color(0xFFD6E2FF)])),
                child: Row(children: [Expanded(child: Text(tr('Premium Services, Trusted Experts', 'प्रीमियम सेवाएं, भरोसेमंद एक्सपर्ट'), style: const TextStyle(fontWeight: FontWeight.bold))), Text(tr('Up to 20% OFF - Tap!', '20% तक छूट - दबाएं!'), style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold))]),
              ),
            ),
            const SizedBox(height: 18),
            Text(tr('Categories', 'श्रेणियां'), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.95,
              children: [
                myCat(context, Icons.home, tr('Real Estate', 'रियल एस्टेट'), Colors.orange, const P1()),
                myCat(context, Icons.build, tr('Home Service', 'होम सर्विस'), Colors.blue, const P2()),
                myCat(context, Icons.headset_mic, tr('Calling Center', 'कॉलिंग सेंटर'), Colors.blue, const P3()),
                myCat(context, Icons.business_center, tr('Business Coaching', 'बिजनेस कोचिंग'), Colors.blue, const P4()),
                myCat(context, Icons.construction, tr('Job Labour', 'जॉब लेबर'), Colors.blue, const P5()),
                myCat(context, Icons.directions_car, tr('Vehicle', 'गाड़ी'), Colors.blue, const P6()),
                myCat(context, Icons.account_balance, tr('Finance Loan', 'लोन'), Colors.blue, const P7()),
                myCat(context, Icons.store, tr('Local Market', 'लोकल दुकान'), Colors.orange, const P8()),
                myCat(context, Icons.school, tr('Education Course', 'पढ़ाई कोर्स'), Colors.blue, const P9()),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [homeContent(), const BookingsPage(), const WalletPage(), const ProfilePage(), RentPage()];
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      body: Center(child: Container(constraints: const BoxConstraints(maxWidth: 430), child: SafeArea(child: pages[s]))),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(14),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [nav(Icons.home, tr('Home', 'होम'), 0), nav(Icons.calendar_month, tr('Bookings', 'बुकिंग'), 1), nav(Icons.wallet, tr('Wallet', 'वॉलेट'), 2), nav(Icons.person, tr('Profile', 'प्रोफाइल'), 3), nav(Icons.key, tr('Rent', 'किराया'), 4)]),
      ),
    );
  }

  Widget nav(IconData i, String l, int idx) {
    bool sel = s == idx;
    return GestureDetector(
      onTap: () {
        setState(() {
          s = idx;
        });
      },
      child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), decoration: BoxDecoration(color: sel ? const Color(0xFFFFE8D9) : Colors.transparent, borderRadius: BorderRadius.circular(22)), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(i, color: sel ? Colors.orange : Colors.grey), Text(l, style: TextStyle(fontSize: 11, color: sel ? Colors.orange : Colors.grey))])),
    );
  }
}

// OFFERS PAGE
class OffersPage extends StatelessWidget {
  const OffersPage({super.key});
  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> offers = [
      {'t': '20% OFF - Home Cleaning', 'c': 'CLEAN20', 's': 'Deep Cleaning pe 20% OFF'},
      {'t': 'Rs 50 Cashback', 'c': 'KAAM50', 's': 'Pehli booking pe Rs 50 cashback'},
      {'t': '10% OFF - Plumber', 'c': 'PLUMB10', 's': 'Plumber booking pe 10% OFF'},
      {'t': 'Free Delivery', 'c': 'FREEDEL', 's': 'Dukaan se Free Delivery'},
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(title: Text(tr('Offers', 'ऑफर्स')), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: offers.length,
            itemBuilder: (c, idx) {
              var o = offers[idx];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    Container(height: 55, width: 55, decoration: BoxDecoration(color: Colors.orange.withOpacity(0.15), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.local_offer, color: Colors.orange, size: 28)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(o['t']!, style: const TextStyle(fontWeight: FontWeight.bold)), Text(o['s']!, style: TextStyle(color: Colors.grey[600], fontSize: 12))])),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Colors.green.withOpacity(0.15), borderRadius: BorderRadius.circular(8)), child: Text(o['c']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// FAVOURITES PAGE
class FavouritesPage extends StatelessWidget {
  const FavouritesPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(title: Text(tr('My Favourites', 'मेरे पसंदीदा')), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: favList.isEmpty
              ? Center(child: Text(tr('No Favourites yet\nTap heart to save!', 'अभी कोई पसंदीदा नहीं है\nदिल दबाकर सेव करें!'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: favList.length,
                  itemBuilder: (c, idx) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                      child: Row(children: [const Icon(Icons.favorite, color: Colors.red), const SizedBox(width: 12), Expanded(child: Text(favList[idx], style: const TextStyle(fontWeight: FontWeight.bold)))]),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

// CHAT PAGE
class ChatPage extends StatefulWidget {
  final String serviceName;
  const ChatPage({super.key, required this.serviceName});
  @override
  State<ChatPage> createState() => _ChatState();
}

class _ChatState extends State<ChatPage> {
  TextEditingController msgC = TextEditingController();
  List<Map<String, dynamic>> msgs = [
    {'t': 'Hello! Main aapki kaise help kar sakta hu?', 'me': false},
    {'t': 'Aap kab aa sakte ho?', 'me': true},
    {'t': 'Aaj shaam 5 baje aa jaunga, address bhej dijiye.', 'me': false},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(title: Text(widget.serviceName), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: msgs.length,
                  itemBuilder: (c, idx) {
                    var m = msgs[idx];
                    bool me = m['me'];
                    return Align(
                      alignment: me ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(color: me ? Colors.orange : Colors.white, borderRadius: BorderRadius.circular(16)),
                        child: Text(m['t'], style: TextStyle(color: me ? Colors.white : Colors.black)),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.white,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(color: const Color(0xFFE8EEF5), borderRadius: BorderRadius.circular(24)),
                        child: TextField(controller: msgC, decoration: InputDecoration(hintText: tr('Type message...', 'संदेश लिखें...'), border: InputBorder.none)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        if (msgC.text.trim().isEmpty) return;
                        setState(() {
                          msgs.add({'t': msgC.text, 'me': true});
                          msgs.add({'t': 'Ok, samajh gaya! Main jaldi reply karta hu.', 'me': false});
                          msgC.clear();
                        });
                      },
                      child: Container(height: 46, width: 46, decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle), child: const Icon(Icons.send, color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(title: Text(tr('Notifications', 'सूचनाएं')), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(tr('Booking Confirmed!', 'बुकिंग कन्फर्म हो गई!'), style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(tr('Rs 50 Cashback received!', '₹50 कैशबैक मिला!'), style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

class LocationPage extends StatelessWidget {
  final String current;
  const LocationPage({super.key, required this.current});
  @override
  Widget build(BuildContext context) {
    List<String> areas = ['Berasia, Madhya Pradesh', 'Bhopal, Madhya Pradesh', 'Kolar Road, Bhopal', 'Arera Colony, Bhopal', 'MP Nagar, Bhopal', 'Hoshangabad Road, Bhopal', 'Indore, Madhya Pradesh', 'Gwalior, Madhya Pradesh'];
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(title: Text(tr('Select Location', 'लोकेशन चुनें')), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(tr('Where are you from?', 'आप कहां से हैं?'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
              const SizedBox(height: 6),
              Text(tr('Select location, services will show accordingly', 'लोकेशन चुनें, सेवाएं उसी के अनुसार दिखेंगी'), style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),
              for (var a in areas)
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context, a);
                  },
                  child: Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: current == a ? Border.all(color: Colors.orange, width: 2) : null), child: Row(children: [const Icon(Icons.location_on, color: Colors.orange), const SizedBox(width: 12), Expanded(child: Text(a, style: const TextStyle(fontWeight: FontWeight.w600))), if (current == a) const Icon(Icons.check_circle, color: Colors.orange)])),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  @override
  State<SearchPage> createState() => _SearchState();
}

class _SearchState extends State<SearchPage> {
  String q = '';
  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filtered = allServices.where((e) {
      return e['t'].toString().toLowerCase().contains(q.toLowerCase());
    }).toList();
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(title: Text(tr('Search', 'खोजें')), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(padding: const EdgeInsets.symmetric(horizontal: 14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: TextField(autofocus: true, onChanged: (v) {
                  setState(() {
                    q = v;
                  });
                }, decoration: InputDecoration(hintText: tr('Search Plumber, Bus, Loan...', 'प्लंबर, बस, लोन खोजें...'), border: InputBorder.none, icon: const Icon(Icons.search, color: Colors.orange)))),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? Center(child: Text(tr('Nothing found', 'कुछ नहीं मिला')))
                    : ListView.builder(padding: const EdgeInsets.all(16), itemCount: filtered.length, itemBuilder: (c, idx) {
                        var e = filtered[idx];
                        return myCard(c, e['t'], e['s'], e['pr'], e['i'], e['c']);
                      }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(tr('My Bookings', 'मेरी बुकिंग'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        const SizedBox(height: 16),
        bookingCard('City Bus', 'Bhopal - Bus Stand', 'Rs 20', 'Confirmed', Colors.purple, Icons.directions_bus),
        bookingCard('Home Cleaning', 'Bhopal - Deep Cleaning', 'Rs 999', 'Completed', Colors.teal, Icons.cleaning_services),
        bookingCard('Plumber - Ramesh', 'Bhopal - 4.9 Star', 'Rs 199', 'Confirmed', Colors.blue, Icons.plumbing),
      ],
    );
  }

  Widget bookingCard(String t, String s, String pr, String st, Color c, IconData i) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Row(children: [Container(height: 55, width: 55, decoration: BoxDecoration(color: c.withOpacity(0.15), borderRadius: BorderRadius.circular(12)), child: Icon(i, color: c, size: 28)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), Text(s, style: TextStyle(color: Colors.grey[600], fontSize: 12)), Text(st, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green))])), Text(pr, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))]),
    );
  }
}

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});
  @override
  State<WalletPage> createState() => _WalletState();
}

class _WalletState extends State<WalletPage> {
  int balance = 500;
  List<String> txns = ['Wallet Recharge + Rs 500', 'City Bus Booking - Rs 20', 'Cashback + Rs 50'];
  void addMoney(int amt) {
    setState(() {
      balance += amt;
      txns.insert(0, 'Add Money + Rs $amt');
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(tr('My Wallet', 'मेरा वॉलेट'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        const SizedBox(height: 16),
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(colors: [Color(0xFFFF9A6B), Color(0xFF6A8DFF)])), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(tr('Total Balance', 'कुल बैलेंस'), style: const TextStyle(color: Colors.white70)), const SizedBox(height: 6), Text('Rs $balance', style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900)), const SizedBox(height: 6), Text(tr('Cashback Earned: Rs 50', 'कैशबैक मिला: ₹50'), style: const TextStyle(color: Colors.white))])),
        const SizedBox(height: 16),
        Text(tr('Add Money', 'पैसे जोड़ें'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Row(children: [moneyBtn(100), moneyBtn(200), moneyBtn(500)]),
        const SizedBox(height: 16),
        Text(tr('Recent Transactions', 'हाल की लेनदेन'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        for (var t in txns) Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold))),
      ],
    );
  }

  Widget moneyBtn(int amt) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          addMoney(amt);
        },
        child: Container(margin: const EdgeInsets.only(right: 8), height: 52, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.orange)), child: Center(child: Text('+ Rs $amt', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)))),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(tr('My Profile', 'मेरी प्रोफाइल'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: const Row(children: [CircleAvatar(radius: 35, child: Text('A', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold))), SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Aman Kumar', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text('+91 98765 43210', style: TextStyle(color: Colors.grey)), Text('Bhopal, Madhya Pradesh', style: TextStyle(color: Colors.grey, fontSize: 12))]))]),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (c) => const FavouritesPage()));
          },
          child: Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Icon(Icons.favorite, color: Colors.red), const SizedBox(width: 12), Expanded(child: Text(tr('My Favourites', 'मेरे पसंदीदा'), style: const TextStyle(fontWeight: FontWeight.w600))), const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey)])),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (c) => const SettingsPage()));
          },
          child: Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Icon(Icons.settings, color: Colors.orange), const SizedBox(width: 12), Expanded(child: Text(tr('Settings', 'सेटिंग्स'), style: const TextStyle(fontWeight: FontWeight.w600))), const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey)])),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (c) => const SettingsPage()));
          },
          child: Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Icon(Icons.language, color: Colors.orange), const SizedBox(width: 12), Expanded(child: Text(tr('Language', 'भाषा') + ' - ' + currentLang, style: const TextStyle(fontWeight: FontWeight.w600))), const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey)])),
        ),
        profileRow(Icons.location_on, tr('My Addresses', 'मेरे पते')),
        profileRow(Icons.help, tr('Help and Support', 'मदद और सहायता')),
        profileRow(Icons.info, tr('About KAAM AUTO', 'काम ऑटो के बारे में')),
        profileRow(Icons.logout, tr('Logout', 'लॉगआउट')),
      ],
    );
  }

  Widget profileRow(IconData i, String t) {
    return Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [Icon(i, color: Colors.orange), const SizedBox(width: 12), Expanded(child: Text(t, style: const TextStyle(fontWeight: FontWeight.w600))), const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey)]));
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsState();
}

class _SettingsState extends State<SettingsPage> {
  bool notif = true;
  bool sound = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(title: Text(tr('Settings', 'सेटिंग्स')), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(tr('General', 'सामान्य'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Icon(Icons.notifications, color: Colors.orange), const SizedBox(width: 12), Expanded(child: Text(tr('Notifications', 'सूचनाएं'), style: const TextStyle(fontWeight: FontWeight.w600))), Switch(value: notif, activeColor: Colors.orange, onChanged: (v) {
                setState(() {
                  notif = v;
                });
              })])),
              const SizedBox(height: 10),
              Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Icon(Icons.volume_up, color: Colors.orange), const SizedBox(width: 12), Expanded(child: Text(tr('Sound', 'आवाज़'), style: const TextStyle(fontWeight: FontWeight.w600))), Switch(value: sound, activeColor: Colors.orange, onChanged: (v) {
                setState(() {
                  sound = v;
                });
              })])),
              const SizedBox(height: 20),
              Text(tr('Language', 'भाषा'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () {
                  currentLang = 'Hindi';
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const HomePage()), (route) => false);
                },
                child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Text('हिन्दी - Hindi', style: TextStyle(fontWeight: FontWeight.w600)), const Spacer(), Icon(currentLang == 'Hindi' ? Icons.radio_button_checked : Icons.radio_button_off, color: Colors.orange)])),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  currentLang = 'English';
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const HomePage()), (route) => false);
                },
                child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Text('English', style: TextStyle(fontWeight: FontWeight.w600)), const Spacer(), Icon(currentLang == 'English' ? Icons.radio_button_checked : Icons.radio_button_off, color: Colors.orange)])),
              ),
              const SizedBox(height: 12),
              Text(tr('Select language to change full app language', 'पूरी ऐप की भाषा बदलने के लिए चुनें'), style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 20),
              GestureDetector(onTap: () {
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const LoginPage()), (route) => false);
              }, child: Container(height: 52, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(14)), child: Center(child: Text(tr('Logout', 'लॉगआउट'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))))),
            ],
          ),
        ),
      ),
    );
  }
}

Widget myCat(BuildContext c, IconData i, String t, Color col, Widget p) {
  return GestureDetector(onTap: () {
    Navigator.push(c, MaterialPageRoute(builder: (c) => p));
  }, child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(i, size: 34, color: col), const SizedBox(height: 8), Text(t, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600))])));
}

Widget myCard(BuildContext c, String t, String s, String pr, IconData i, Color col) {
  return GestureDetector(
    onTap: () {
      Navigator.push(c, MaterialPageRoute(builder: (c) => DetailPage(t: t, s: s, pr: pr, i: i, col: col)));
    },
    child: Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Row(children: [Container(height: 55, width: 55, decoration: BoxDecoration(color: col.withOpacity(0.15), borderRadius: BorderRadius.circular(12)), child: Icon(i, color: col, size: 28)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), Text(s, style: TextStyle(color: Colors.grey[600], fontSize: 12))])), Text(pr, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))])),
  );
}

Widget myPage(String t, Color col, List<Widget> it) {
  return Scaffold(backgroundColor: const Color(0xFFE8EEF5), appBar: AppBar(title: Text(t), backgroundColor: col, foregroundColor: Colors.white), body: Center(child: Container(constraints: const BoxConstraints(maxWidth: 430), child: ListView(padding: const EdgeInsets.all(16), children: it))));
}

class DetailPage extends StatefulWidget {
  final String t;
  final String s;
  final String pr;
  final IconData i;
  final Color col;
  const DetailPage({super.key, required this.t, required this.s, required this.pr, required this.i, required this.col});
  @override
  State<DetailPage> createState() => _DetailState();
}

class _DetailState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    bool isFav = favList.contains(widget.t);
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      appBar: AppBar(
        title: Text(widget.t),
        backgroundColor: widget.col,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : Colors.white),
            onPressed: () {
              setState(() {
                if (isFav) {
                  favList.remove(widget.t);
                } else {
                  favList.add(widget.t);
                }
              });
            },
          ),
        ],
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 220, width: double.infinity, decoration: BoxDecoration(color: widget.col.withOpacity(0.15), borderRadius: BorderRadius.circular(20)), child: Icon(widget.i, size: 110, color: widget.col)),
                const SizedBox(height: 16),
                Text(widget.t, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(widget.s, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(tr('Price', 'कीमत'), style: const TextStyle(color: Colors.grey)), const SizedBox(height: 4), Text(widget.pr, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.green)), const SizedBox(height: 12), Text(tr('About this service', 'इस सेवा के बारे में'), style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 6), Text(tr('Trusted and Verified Provider', 'भरोसेमंद और सत्यापित प्रदाता')), Text(tr('Same Day Service Available', 'उसी दिन सेवा उपलब्ध')), Text(tr('Best Price Guarantee', 'सबसे अच्छी कीमत की गारंटी'))]),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (c) => ChatPage(serviceName: widget.t)));
                        },
                        child: Container(height: 52, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: widget.col)), child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.chat, color: widget.col), const SizedBox(width: 6), Text(tr('Chat', 'चैट'), style: TextStyle(color: widget.col, fontWeight: FontWeight.bold, fontSize: 15))]))),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (c) {
                              return AlertDialog(
                                title: Text(tr('Call', 'कॉल') + ' ${widget.t}?'),
                                content: Text(tr('Call provider?', 'प्रदाता को कॉल करें?')),
                                actions: [
                                  TextButton(onPressed: () {
                                    Navigator.pop(c);
                                  }, child: Text(tr('Cancel', 'रद्द करें'))),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                    onPressed: () {
                                      Navigator.pop(c);
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Calling...', 'कॉल हो रही है...'))));
                                    },
                                    child: Text(tr('Call', 'कॉल'), style: const TextStyle(color: Colors.white)),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: Container(height: 52, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.green)), child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.call, color: Colors.green, size: 20), const SizedBox(width: 6), Text(tr('Call Now', 'कॉल करें'), style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 15))]))),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (c) => BookingSuccess(t: widget.t, pr: widget.pr, i: widget.i, col: widget.col)));
                  },
                  child: Container(height: 52, width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), gradient: const LinearGradient(colors: [Color(0xFFFF9A6B), Color(0xFF6A8DFF)])), child: Center(child: Text(tr('Book Now', 'अभी बुक करो'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)))),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isFav) {
                        favList.remove(widget.t);
                      } else {
                        favList.add(widget.t);
                      }
                    });
                  },
                  child: Container(height: 52, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.red)), child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.red), const SizedBox(width: 8), Text(isFav ? tr('Favourited - Saved!', 'पसंदीदा - सेव हो गया!') : tr('Add to Favourites', 'पसंदीदा में जोड़ें'), style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))]))),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BookingSuccess extends StatelessWidget {
  final String t;
  final String pr;
  final IconData i;
  final Color col;
  const BookingSuccess({super.key, required this.t, required this.pr, required this.i, required this.col});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EEF5),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(height: 110, width: 110, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle), child: const Icon(Icons.check, color: Colors.white, size: 70)),
                const SizedBox(height: 20),
                Text(tr('Booking Successful!', 'बुकिंग सफल हुई!'), style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                Text(tr('Your booking has been confirmed.', 'आपकी बुकिंग कन्फर्म हो गई है।'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                const SizedBox(height: 24),
                Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Column(children: [Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), const SizedBox(height: 14), const Divider(), const SizedBox(height: 6), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(tr('Booking ID', 'बुकिंग आईडी'), style: const TextStyle(color: Colors.grey)), const Text('KAAM-48291', style: TextStyle(fontWeight: FontWeight.bold))]), const SizedBox(height: 10), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(tr('Amount', 'राशि'), style: const TextStyle(color: Colors.grey)), Text(pr, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))]), const SizedBox(height: 10), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(tr('Status', 'स्थिति'), style: const TextStyle(color: Colors.grey)), Text(tr('Confirmed', 'कन्फर्म'), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))])])),
                const SizedBox(height: 24),
                GestureDetector(onTap: () {
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const HomePage()), (route) => false);
                }, child: Container(height: 52, width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), gradient: const LinearGradient(colors: [Color(0xFFFF9A6B), Color(0xFF6A8DFF)])), child: Center(child: Text(tr('Back to Home', 'होम पर वापस'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class P1 extends StatelessWidget {
  const P1({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Real Estate', Colors.orange, [myCard(context, '2 BHK Flat - Arera Colony', 'Bhopal - 950 sq ft', 'Rs 45 Lakh', Icons.home, Colors.orange), myCard(context, 'Plot - Kolar Road', 'Bhopal - 1200 sq ft', 'Rs 25 Lakh', Icons.landscape, Colors.green)]);
  }
}

class P2 extends StatelessWidget {
  const P2({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Home Service', Colors.blue, [myCard(context, 'Plumber - Ramesh', 'Bhopal - 4.9 Star', 'Rs 199', Icons.plumbing, Colors.blue), myCard(context, 'Electrician - Suresh', 'Bhopal - Same Day', 'Rs 249', Icons.electrical_services, Colors.orange), myCard(context, 'Home Cleaning', 'Bhopal - Deep Cleaning', 'Rs 999', Icons.cleaning_services, Colors.teal), myCard(context, 'AC Repair', 'Bhopal - All Brands', 'Rs 399', Icons.ac_unit, Colors.indigo)]);
  }
}

class P3 extends StatelessWidget {
  const P3({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Calling Center', Colors.blue, [myCard(context, 'Telecaller Job - Day Shift', 'Bhopal - Hindi - Fresher', 'Rs 15000/mo', Icons.headset_mic, Colors.blue), myCard(context, 'Customer Support - Night', 'Bhopal - English', 'Rs 18000/mo', Icons.support_agent, Colors.green)]);
  }
}

class P4 extends StatelessWidget {
  const P4({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Business Coaching', Colors.blue, [myCard(context, 'Business Start Workshop', 'Bhopal - Offline', 'Rs 999', Icons.business_center, Colors.orange), myCard(context, 'Digital Marketing Course', 'Bhopal - Online', 'Rs 4999', Icons.trending_up, Colors.blue)]);
  }
}

class P5 extends StatelessWidget {
  const P5({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Job Labour', Colors.blue, [myCard(context, 'Construction Labour', 'Bhopal - Daily Wages', 'Rs 500/day', Icons.construction, Colors.orange), myCard(context, 'Delivery Boy', 'Bhopal - Bike Must', 'Rs 12000/mo', Icons.delivery_dining, Colors.blue)]);
  }
}

class P6 extends StatelessWidget {
  const P6({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Vehicle', Colors.blue, [myCard(context, 'City Bus', 'Bhopal - Bus Stand', 'Rs 20', Icons.directions_bus, Colors.purple), myCard(context, 'Auto Rickshaw', 'Bhopal - City Area', 'Rs 50', Icons.directions_bike, Colors.orange), myCard(context, 'Taxi - Bhopal to Indore', 'Bhopal - Full Day', 'Rs 3500', Icons.local_taxi, Colors.blue)]);
  }
}

class P7 extends StatelessWidget {
  const P7({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Finance Loan', Colors.blue, [myCard(context, 'Personal Loan', 'Bhopal - 10.5%', 'Rs 5 Lakh tak', Icons.account_balance, Colors.green), myCard(context, 'Business Loan', 'Bhopal - Low Interest', 'Rs 10 Lakh tak', Icons.business, Colors.blue)]);
  }
}

class P8 extends StatelessWidget {
  const P8({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Dukaan Local Market', Colors.orange, [myCard(context, 'Sharma General Store', 'Bhopal - Kirana', 'Open', Icons.store, Colors.green), myCard(context, 'Gupta Mobile Shop', 'Bhopal - Mobile + Repair', 'Open', Icons.smartphone, Colors.blue)]);
  }
}

class P9 extends StatelessWidget {
  const P9({super.key});
  @override
  Widget build(BuildContext context) {
    return myPage('Education Course', Colors.blue, [myCard(context, 'Computer Course - Basic', 'Bhopal - 3 Month', 'Rs 4999', Icons.computer, Colors.blue), myCard(context, 'English Speaking', 'Bhopal - Offline', 'Rs 2999', Icons.language, Colors.orange), myCard(context, 'Coding - Flutter', 'Bhopal - Online', 'Rs 9999', Icons.code, Colors.purple)]);
  }
}