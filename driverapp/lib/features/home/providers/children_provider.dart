import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/child.dart';
import '../../../services/mock_data_service.dart';

final childrenProvider = StateNotifierProvider<ChildrenNotifier, List<Child>>((ref) {
  return ChildrenNotifier();
});

class ChildrenNotifier extends StateNotifier<List<Child>> {
  ChildrenNotifier() : super([]) {
    loadChildren();
  }

  void loadChildren() {
    state = MockDataService.getMockChildren('parent1');
  }

  void updateChildStatus(String childId, String newStatus) {
    state = [
      for (final child in state)
        if (child.id == childId)
          Child(
            id: child.id,
            name: child.name,
            grade: child.grade,
            school: child.school,
            parentId: child.parentId,
            vanId: child.vanId,
            homeLocation: child.homeLocation,
            status: newStatus,
            photoUrl: child.photoUrl,
          )
        else
          child,
    ];
  }
}
