import 'package:flutter/material.dart';

import '../widgets/CustomApparProfile.dart';
import '../widgets/CustomerStepperProgress.dart';

class ToReceiveProgressPage extends StatelessWidget {
  const ToReceiveProgressPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          children: [


            //الشريط العلوي

            CustomApparProfile(title1: "To Recieve",title2: "Track Your Order",),

            const SizedBox(height: 16),

            //_ProgressBar(),
            Center(child: CustomStepper(currentStep: 0,totalSteps:3 ,)),
        
        
            const SizedBox(height: 24),
            _TrackingNumberBox(),
            const SizedBox(height: 24),

            //يفترض ديناميكي
            _OrderStep(
              title: 'Packed',
              description: 'Your parcel is packed and will be handed over to our delivery partner.',
              date: 'April.19 12:31',
              active: true,
            ),
            _OrderStep(
              title: 'On the Way to Logistic Facility',
              description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed diam nonumy eirmod tempor invidunt ut labore.',
              date: 'April.19 16:20',
              active: true,
            ),
            _OrderStep(
              title: 'Arrived at Logistic Facility',
              description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed diam nonumy eirmod tempor invidunt ut labore.',
              date: 'April.19 19:07',
              active: true,
            ),
            _OrderStep(
              title: 'Shipped',
              description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed diam nonumy eirmod tempor invidunt ut labore.',
              date: 'Expected on April.20',
              active: false,
              isExpected: true,
            ),
          ],
        ),
      ),
    );
  }


}



class _ProgressBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: LinearProgressIndicator(
            value: 0.75,
            backgroundColor: Colors.grey[200],
            color: Colors.blue,
            minHeight: 6,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(width: 12),
        const Icon(Icons.local_shipping, color: Colors.blue),
      ],
    );
  }
}

class _TrackingNumberBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.pink[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Tracking Number\nLGS-92927389300763731',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.list_alt_outlined, color: Color(0xFF2256F2),size: 30,),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _OrderStep extends StatelessWidget {
  final String title;
  final String description;
  final String date;
  final bool active;
  final bool isExpected;
  const _OrderStep({
    required this.title,
    required this.description,
    required this.date,
    required this.active,
    this.isExpected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: active ? Colors.black : Colors.grey,
                  fontSize: 17,
                ),
              ),
              const Spacer(),
              if (!isExpected)
                Container(

                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),


                  child: Text(
                    date,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            description,
            style: TextStyle(color: active ? Colors.black : Colors.grey[400], fontSize: 14),
          ),
          if (isExpected)
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  date,
                  style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
        ],
      ),
    );
  }
}