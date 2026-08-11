class BaseEntity {
  int id;
  bool? status = true;
  DateTime? created;
  DateTime? updated;

  BaseEntity({this.id = 0, this.status = true, this.created, this.updated});
}
