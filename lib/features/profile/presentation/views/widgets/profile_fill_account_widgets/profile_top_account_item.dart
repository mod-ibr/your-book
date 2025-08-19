import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/cashed_image_url_circle.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn_follow.dart';
import '../../../../data/models/get_top_accounts_response/account.dart';
import '../../../manager/profile_cubit/profile_cubit.dart';

class TopAccountItemProfile extends StatefulWidget {
  final Account account;

  const TopAccountItemProfile({super.key, required this.account});

  @override
  State<TopAccountItemProfile> createState() => _TopAccountItemProfileState();
}

class _TopAccountItemProfileState extends State<TopAccountItemProfile> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withOpacity(0.4),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: CachedImageUrlCircle(
              imgUrl: widget.account.avatar!,
            ),
          ),
          Expanded(
            child: Text(
              widget.account.name ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onPrimary),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: ElevatedBtnFollow(
              isFollowed: widget.account.followed == 1,
              isLoading: isLoading,
              onTap: () =>
                  (widget.account.userId != null) ? followUnFollow : null,
            ),
          )
        ],
      ),
    );
  }

  void followUnFollow() async {
    final ProfileCubit profileCubit = getProfileCubit(context);
    setState(() => isLoading = true);

    if (widget.account.followed == 0) {
      bool isDone =
          await profileCubit.followUser(userId: widget.account.userId!);
      if (isDone) {
        widget.account.followed = 1;
      }
    } else if (widget.account.followed == 1) {
      bool isDone =
          await profileCubit.unFollowUser(userId: widget.account.userId!);
      if (isDone) {
        widget.account.followed = 0;
      }
    }
    setState(() => isLoading = false);
    debugPrint(
        "The Account${widget.account.name} is Followed : ${widget.account.followed}");
  }
}
