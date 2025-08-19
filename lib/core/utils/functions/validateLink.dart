import 'package:any_link_preview/any_link_preview.dart';

bool validateLink(String link) {
  return AnyLinkPreview.isValidLink(
    link,
    protocols: ['http', 'https'],
  );
}
