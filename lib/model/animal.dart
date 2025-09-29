class Animal {
  String? nama;
  String? foto;

  Animal({required this.nama, required this.foto});
}

List<Animal> petList = [
  Animal(nama: "Beni", foto: "assets/animal.png"),
  Animal(nama: "Adi", foto: "assets/pets.png"),
  Animal(nama: "Budi", foto: "assets/chameleon.png"),
  Animal(nama: "Ade", foto: "assets/pigeon.png"),
];
