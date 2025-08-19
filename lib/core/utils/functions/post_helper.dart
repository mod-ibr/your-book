
import 'package:yourbook/features/posts/data/model/get_my_posts_response/reaction_data.dart';

class PostHelper {
  static String getReactionCount(List<ReactionData> data) {
    int total = 0;
    for (var element in data) {
      total += element.count ?? 0;
    }
    return total == 0 ? '' : total.toString();
  }
}