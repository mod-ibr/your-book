import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/features/chat/presentation/cubit/ui_handler_state.dart';

class UIHandlerCubit extends Cubit<UIHandlerState> {
  bool? isGroup;
  UIHandlerCubit() : super(UIHandlerInitialStat());

  setIsGroup(bool isGroupValue) {
    emit(SettingSingleGroupChatState());
    isGroup = isGroupValue;
    emit(LoadedSingleGroupChatState(isGroup: isGroup!));
  }

  getIsGroup() {
    emit(UIHandlerInitialStat());
    isGroup = false;
    emit(LoadedSingleGroupChatState(isGroup: isGroup!));
  }
}
