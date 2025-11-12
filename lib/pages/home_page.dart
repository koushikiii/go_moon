import 'package:flutter/material.dart';
import 'package:go_moon/widgets/custom_dropdown_button.dart';

class HomePage extends StatelessWidget {
  late double _deviceHeight, _deviceWidth;

  HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: _deviceHeight,
          width: _deviceWidth,
          padding: EdgeInsets.symmetric(horizontal: _deviceWidth * 0.05),
          child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [_pageTitle(), _bookaRideWidget()],
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: _astroImageWidget(),
                )
              ],
            )
          ),
        ),
    );
  }

    Widget _pageTitle() {
      return const Text(
        "#GoMoon",
        style: TextStyle(
          color: Colors.amber,
          fontSize: 70,
          fontWeight: FontWeight.w800,
        ),
      );
    }

  Widget _astroImageWidget() {
    return Container(
      height: _deviceHeight * 0.50,
      width: _deviceWidth*0.65,
      decoration: const BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage("assets/images/astro_moon.png"),
        ),
      ),
    );
  }

  Widget _destinationDropDownWidget() {
    return CustomDropdownButtonClass(
      items: const ['Select Destination', 'Europa', 'Titan'],
      width: _deviceWidth,
    );
  }

  Widget _travellersCountWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomDropdownButtonClass(
          items: const [
            'No.of Travellers',
            '1 Traveller',
            '2 Travellers',
            '3 Travellers',
          ],
          width: _deviceWidth * 0.40,
        ),
        CustomDropdownButtonClass(
          items: const ['Seats', 'Economy', 'Business', 'First Class'],
          width: _deviceWidth * 0.40,
        ),
      ],
    );
  }

  Widget _rideButtonWidget() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(10),
      ),
      width: _deviceWidth,
      child: MaterialButton(onPressed: () {},
        child: const Text("Book Ride", 
          style: TextStyle(
          color: Colors.black,
          fontSize: 20,),
        ),
      ),
    );
  }

  Widget _bookaRideWidget() {
    return Container(
      height: _deviceHeight * 0.25,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [_destinationDropDownWidget(), _travellersCountWidget(), _rideButtonWidget()],
      ),
    );
  }
}
