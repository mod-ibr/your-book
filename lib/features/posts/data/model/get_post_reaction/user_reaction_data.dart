
import 'package:yourbook/features/posts/data/model/get_post_reaction/user_reaction_model.dart';

class UserReactionData {
  final String name ;
  final List<UserReaction> userReactions ;

  UserReactionData({
    required this.name,required this.userReactions,
});

  factory UserReactionData.fromJson(Map<String,dynamic> json){
    List<UserReaction> users = [];
    for(var item in json.values.first){
      users.add(UserReaction.fromJson(item));
       }
    return UserReactionData(name: json.keys.first,userReactions: users );
  }

  Map<String,dynamic> toJson(){
    return {name: userReactions};
  }
}