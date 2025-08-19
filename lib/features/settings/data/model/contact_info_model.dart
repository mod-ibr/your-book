import 'package:yourbook/core/constants/assets/assets_icons.dart';

class ContactInfoModel {
  final String icon;
  final String text;

  ContactInfoModel({required this.icon, required this.text});
}

List<ContactInfoModel> contactInfoData = [
  ContactInfoModel(icon: AssetsIcons.location, text: '+201019489487'),
  ContactInfoModel(icon: AssetsIcons.location, text: 'ahmed@gmail.com'),
  ContactInfoModel(icon: AssetsIcons.location, text: 'Cairo, Egypt'),
];
