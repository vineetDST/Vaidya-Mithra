import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:ysr_mithra/maps/maproutes_request.dart';
import 'package:url_launcher/url_launcher.dart';

class MyGoogleMaps extends StatefulWidget {
  String? lat;
  String? lng;

  MyGoogleMaps({Key? key, this.lat, this.lng}) : super(key: key);

  @override
  State<MyGoogleMaps> createState() => MyGoogleMapsState();
}

class MyGoogleMapsState extends State<MyGoogleMaps> {
  bool loading = true;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polyLines = {};
  GoogleMapsServices _googleMapsServices = GoogleMapsServices();
  Set<Polyline> get polyLines => _polyLines;
  Completer<GoogleMapController> _controller = Completer();
  static LatLng? latLng;

  static LatLng? latLngwhencamerazoom;
  LocationData? currentLocation;
  LatLng? hospitalhighlight;
  // Future<Position> locateUser() async {
  //   return Geolocator()
  //       .getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  // }

  @override
  void initState() {
    /*  setState(() {
      getLocation();
    });*/
    // loading = true;
    hospitalhighlight =
        LatLng(double.parse(widget.lat ?? ''), double.parse(widget.lng ?? ''));
    getLocation();
    super.initState();
  }

  // getUserLocation() async {
  //   __currentLocation = await locateUser();
  //   setState(() {
  //     latLng = LatLng(__currentLocation.latitude, __currentLocation.longitude);
  //     _onAddMarkerButtonPressed();
  //   });
  //   print('center:====== $latLng');
  // }

  getLocation() async {
    var location = new Location();
    location.onLocationChanged.listen((currentLocation) {
        print(currentLocation.latitude);
        print(currentLocation.longitude);
        setState(() {
          latLng = LatLng(
              currentLocation.latitude!,
              currentLocation.longitude!
          );
        });
        print("getLocation:$latLng"!);
        _onAddMarkerButtonPressed();
        loading = false;

    });
  }



  void _onAddMarkerButtonPressed() {
    if(hospitalhighlight != null){
      setState(() {
        _markers.add(Marker(
          markerId: MarkerId("111"),
          position: hospitalhighlight!,
          icon: BitmapDescriptor.defaultMarker,
        ));
      });
    }
    else {
      print("hospitalhighlight is null, cannot add marker");
    }

  }

  static Future<void> openMap(double latitude, double longitude) async {
    String googleUrl =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    if (await canLaunch(googleUrl) != null) {
      await launch(googleUrl);
    } else {
      throw 'Could not open the map.';
    }
  }

  void onCameraMove(CameraPosition position) {
    latLngwhencamerazoom = position.target;
  }

  List<LatLng> _convertToLatLng(List points) {
    List<LatLng> result = <LatLng>[];
    for (int i = 0; i < points.length; i++) {
      if (i % 2 != 0) {
        result.add(LatLng(points[i - 1], points[i]));
      }
    }
    return result;
  }

  void sendRequest() async {
    LatLng destination =
        LatLng(double.parse(widget.lat ?? ''), double.parse(widget.lng ?? ''));
    String route =
        await _googleMapsServices.getRouteCoordinates(destination, latLng ?? (LatLng(double.parse(''), double.parse(''))));
    createRoute(route);
    _addMarker(latLng ?? (LatLng(double.parse(''), double.parse(''))), "Hospital");
  }

  void createRoute(String encondedPoly) {
    _polyLines.add(Polyline(
        polylineId: PolylineId(hospitalhighlight.toString()),
        width: 4,
        points: _convertToLatLng(_decodePoly(encondedPoly)),
        color: Colors.red));
  }

  //below for destination
  void _addMarker(LatLng location, String address) {
    _markers.add(Marker(
        markerId: MarkerId("112"),
        position: location,
        infoWindow: InfoWindow(title: address, snippet: "go here"),
        icon: BitmapDescriptor.defaultMarker));
  }

  List _decodePoly(String poly) {
    var list = poly.codeUnits;
    var lList = [];
    int index = 0;
    int len = poly.length;
    int c = 0;
    do {
      var shift = 0;
      int result = 0;

      do {
        c = list[index] - 63;
        result |= (c & 0x1F) << (shift * 5);
        index++;
        shift++;
      } while (c >= 32);
      if (result & 1 == 1) {
        result = ~result;
      }
      var result1 = (result >> 1) * 0.00001;
      lList.add(result1);
    } while (index < len);

    for (var i = 2; i < lList.length; i++) lList[i] += lList[i - 2];

    print(lList.toString());

    return lList;
  }

  @override
  Widget build(BuildContext context) {
//    print("getLocation111:$latLng");
    hospitalhighlight =
        LatLng(double.parse(widget.lat ?? ''), double.parse(widget.lng ?? ''));
    return new Scaffold(
      appBar: AppBar(title: Text("Hospital Route"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: latLng == null
          ? Container()
          : GoogleMap(
              polylines: polyLines,
              markers: _markers,
              mapType: MapType.normal,
              initialCameraPosition: CameraPosition(
                target: hospitalhighlight!,
                zoom: 14.4746,
              ),
              onCameraMove: onCameraMove,
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
            ),

      /*floatingActionButton: FloatingActionButton.extended(
        onPressed: (){
          sendRequest();
        },
        label: Text('Destination'),
        icon: Icon(Icons.directions),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,*/

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        // isExtended: true,
        child: Icon(Icons.directions),
        backgroundColor: Colors.orangeAccent,
        onPressed: () {
          // openMap(double.parse(widget.lat), double.parse(widget.lng));

          setState(() {
            GoogleMap(
              polylines: polyLines,
              markers: _markers,
              mapType: MapType.normal,
              initialCameraPosition: CameraPosition(
                target: latLng ?? (LatLng(double.parse(''), double.parse(''))),
                zoom: 14.4746,
              ),
              onCameraMove: onCameraMove,
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
            );

            sendRequest();
          });
        },
      ),
    );
  }
}
