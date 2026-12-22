import 'package:flutter/material.dart';
import 'package:pv_simulator_sys/screens/components/storage_info_card.dart';

import 'chart.dart';

class StorageDetails extends StatelessWidget {
  const StorageDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 2),
      height: 500,
      decoration: const BoxDecoration(
        color: Colors.blueGrey,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: const Column(
        children: [
          Text(
            "Storage Details",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(
            height: 8.0,
          ),
          Chart(),
          StorageInfoCard(
            amountOfFiles: '100MB',
            numOfFiles: 1234,
            svgSrc: 'assets/icons/Documents.svg',
            title: 'Docs',
          ),
          StorageInfoCard(
            amountOfFiles: '10GB',
            numOfFiles: 1234,
            svgSrc: 'assets/icons/Media.svg',
            title: 'Media',
          ),
          StorageInfoCard(
            amountOfFiles: '15GB',
            numOfFiles: 1234,
            svgSrc: 'assets/icons/folder.svg',
            title: 'Step by Step Calculation',
          ),
          StorageInfoCard(
            amountOfFiles: '100MB',
            numOfFiles: 1234,
            svgSrc: 'assets/icons/Unkwown.svg',
            title: 'Junk Files',
          ),
        ],
      ),
    );
  }
}
