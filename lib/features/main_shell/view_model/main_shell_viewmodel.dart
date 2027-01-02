import '../../../providers/view_model.dart';

/// ViewModel managing the active tab index and transition direction for [MyMainPage].
class MainShellViewModel extends ViewModel {
  int _currentIndex = 0;
  int _previousIndex = 0;

  int get currentIndex => _currentIndex;
  int get previousIndex => _previousIndex;

  /// True when navigating to a tab on the right, false when navigating left.
  bool get isMovingForward => _currentIndex >= _previousIndex;

  void setTab(int index) {
    if (index < 0 || index > 4 || index == _currentIndex) return;
    _previousIndex = _currentIndex;
    _currentIndex = index;
    notifyListeners();
  }

  void resetToHome() => setTab(0);
}
