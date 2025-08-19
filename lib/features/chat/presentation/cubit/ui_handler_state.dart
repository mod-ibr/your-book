abstract class UIHandlerState {}

class UIHandlerInitialStat extends UIHandlerState {}

class SettingSingleGroupChatState extends UIHandlerState {}

class LoadedSingleGroupChatState extends UIHandlerState {
  bool isGroup;
  LoadedSingleGroupChatState({required this.isGroup});
}
