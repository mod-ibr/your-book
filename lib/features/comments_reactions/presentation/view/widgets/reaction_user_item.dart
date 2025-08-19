import 'package:flutter/material.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/features/posts/data/model/get_post_reaction/user_reaction_model.dart';

class ReactionUserItem extends StatelessWidget {
  const ReactionUserItem({Key? key, required this.userReaction}) : super(key: key);
  final UserReaction userReaction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // image and
        SizedBox(
          width: 46,
          height: 46,
          child: Stack(
            children: [
              Center(
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: userReaction.avatar == null
                      ? Image.asset(
                          AssetsImages.avatarMale,
                          fit: BoxFit.fill,
                        )
                      : FadeInImage(
                          image: NetworkImage(userReaction.avatar!),
                          placeholder: const AssetImage(AssetsImages.avatarMale),
                          fit: BoxFit.cover,
                        ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Text(
          userReaction.name!,
          style: Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.bold),
        )
      ],
    );
  }
}
