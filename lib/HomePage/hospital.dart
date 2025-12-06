import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:projects/HomePage/sosScreen.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../theme_provider.dart';

class Hospital extends StatefulWidget {
  const Hospital({super.key});

  @override
  State<Hospital> createState() => _HospitalState();
}

class _HospitalState extends State<Hospital> {
  List<dynamic>? _hospitals;
  bool _isLoading = false;

  Future<void> _fetchHospitals() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // ✅ Get current location
      Position pos = await Geolocator.getCurrentPosition();

      const apiKey = 'pk.d3af21d0a56c2f89b6020d35644e0788'; // LocationIQ key
      const offset = 0.05;

      final url = Uri.parse(
          'https://us1.locationiq.com/v1/search.php?key=$apiKey&q=hospital&bounded=1'
              '&viewbox=${pos.longitude - offset},${pos.latitude + offset},'
              '${pos.longitude + offset},${pos.latitude - offset}'
              '&format=json&normalizecity=1&addressdetails=1');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        setState(() {
          _hospitals = data;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to load hospitals")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _callNumber(String number) async {
    final Uri callUri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Cannot make a call")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark ? [Color(0xFF0A0F1F), Color(0xFF162447)] : [Color(0xFFFFFFFF), Color(0xFFE3F8FF)];
    final textColor = isDark ? Colors.white : const Color(0xFF0D406C);
    final button = isDark ?  Color(0xFF00E0FF) : Color(0xFF0D406C);  // deep blue
    final formBg = isDark ? Color(0xFF1F2A48) : Color(0xFFC6EEFF);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SosScreen()),
                      );
                    },
                    icon: const Icon(
                      Icons.sos,
                      size: 25,
                      color: Colors.red,
                    )),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: IconButton(
                    onPressed: () {
                      theme.toggleTheme(!isDark);
                    },
                    icon: Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      size: 25,
                      color: isDark ? Colors.white : Colors.black,
                    )),
              )
            ],
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: bgColor),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: height * .18),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.arrow_back_ios,
                          color: textColor,
                          size: 20,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      'Calling Hospital in case',
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              Text(
                'of Emergency',
                maxLines: 2,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: height * .07),
              Container(
                height: height * .5,
                width: width * .9,
                decoration: BoxDecoration(
                  color: formBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _isLoading
                          ? const Center(
                          child: CircularProgressIndicator(color: Colors.white))
                          : _hospitals == null
                          ? Center(
                        child: ElevatedButton(
                          onPressed: _fetchHospitals,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: button,
                            foregroundColor:
                            isDark ? Colors.black : Colors.white,
                          ),
                          child: const Text("Show Nearby Hospitals"),
                        ),
                      )
                          : ListView.builder(
                        itemCount: _hospitals!.length,
                        itemBuilder: (context, index) {
                          final hospital = _hospitals![index];
                          final name = hospital['display_name'] ?? 'Unknown';
                          final address = hospital['address']?['road'] ??
                              hospital['address']?['city'] ??
                              'No address';
                          return ListTile(
                            leading: const Icon(Icons.local_hospital,
                                color: Colors.white),
                            title: Text(
                              name,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 14),
                            ),
                            subtitle: Text(
                              address,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 12),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.call,
                                  color:  Color(0xFF3DEF00)),
                              onPressed: () => _callNumber("1122"),
                            ),
                          );
                        },
                      ),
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
