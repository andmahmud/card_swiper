class CandidateModel {
  final String name;
  final int age;
  final String image;

  CandidateModel({
    required this.name,
    required this.age,
    required this.image,
  });
}

List<CandidateModel> candidates = [
  CandidateModel(
      name: "John Doe",
      age: 25,
      image:
          "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg"),
  CandidateModel(
      name: "Emma Watson",
      age: 22,
      image:
          "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg"),
  CandidateModel(
      name: "Michael Smith",
      age: 30,
      image:
          "https://images.pexels.com/photos/91227/pexels-photo-91227.jpeg"),
];
