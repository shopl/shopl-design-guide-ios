/// Basic History와 Custom History에서 사용하는 타임라인의 Position입니다.
public enum SDGHistoryPositionType: Equatable, Sendable {
  /// First. 단독 이력이며 연결선을 표시하지 않습니다.
  case first
  /// Top. 목록의 첫 행이며 점 아래에 연결선을 표시합니다.
  case top
  /// Middle. 목록의 중간 행이며 점 위아래에 연결선을 표시합니다.
  case middle
  /// Bottom. 목록의 마지막 행이며 점 위에 연결선을 표시합니다.
  case bottom

  var hasLineAbove: Bool { self == .middle || self == .bottom }
  var hasLineBelow: Bool { self == .top || self == .middle }
}
