// created by arif,visakh,shilpa
// created on 22/11/25
class ClassModel {
  String className;

  ClassModel({required this.className});

  Map<String, dynamic> toJson() => {
    "className": className,
  };

  factory ClassModel.fromJson(Map<String, dynamic> json) => ClassModel(
    className: json["className"],
  );
}
