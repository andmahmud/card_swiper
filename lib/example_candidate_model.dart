class CandidateModel {
  final String name;
  final int age;
  final String image;

  CandidateModel({required this.name, required this.age, required this.image});
}

List<CandidateModel> candidates = [
  CandidateModel(
    name: "MD MAHMUDUL HASAN",
    age: 25,
    image:
        "https://nyc3.digitaloceanspaces.com/smtech-space/uploads/file_1764749905_5142.jpg",
  ),
  CandidateModel(
    name: "MAHMUDUL HASAN",
    age: 22,
    image:
        "https://nyc3.digitaloceanspaces.com/smtech-space/uploads/PXL_20251111_074208940PORTRAITORIGINAL_1764750001_5150.jpg",
  ),
  CandidateModel(
    name: "HASAN",
    age: 30,
    image:
        "https://nyc3.digitaloceanspaces.com/smtech-space/uploads/Selected-photo-1_1764750089_8833.jpg",
  ),
];
