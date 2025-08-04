abstract class BaseRefreshTabKey {
  String toKey();

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BaseRefreshTabKey && other.toKey() == toKey();
  }

  @override
  int get hashCode => toKey().hashCode;
}

class BaseRefreshTabIndexKey extends BaseRefreshTabKey {
  final int index;

  BaseRefreshTabIndexKey(this.index);

  @override
  String toKey() => '$index';
}

// 两层
class BaseRefreshTabIndex2Key extends BaseRefreshTabKey {
  final int index1;
  final int index2;

  BaseRefreshTabIndex2Key(this.index1, this.index2);

  @override
  String toKey() => '$index1-$index2';
}

// 三层
class BaseRefreshTabIndex3Key extends BaseRefreshTabKey {
  final int index1;
  final int index2;
  final int index3;

  BaseRefreshTabIndex3Key(this.index1, this.index2, this.index3);

  @override
  String toKey() => '$index1-$index2-$index3';
}
// 五层
class BaseRefreshTabIndex5Key extends BaseRefreshTabKey {
  final int index1;
  final String index2;
  final int index3;
  final int index4;
  final int index5;

  BaseRefreshTabIndex5Key(this.index1, this.index2, this.index3,this.index4, this.index5);

  @override
  String toKey() => '$index1-$index2-$index3-$index4-$index5';
}
