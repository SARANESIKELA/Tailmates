class PetListData {
  PetListData({
    this.imagePath = '',
    this.titleTxt = '',
    this.subTxt = "",
    this.dist = 1.8,
    this.reviews = 80,
    this.isOpen = true,
    this.rating = 4.5,
    this.perNight = 180,
  });

  String imagePath;
  String titleTxt;
  String subTxt;
  double dist;
  double rating;
  int reviews;
  int perNight;
  bool isOpen;

  static List<PetListData> vetlist = <PetListData>[
    PetListData(
      imagePath: 'assets/petservice/pet_1.png',
      titleTxt: 'Heads Up For Tails ',
      subTxt: 'Wembley, London',
      dist: 2.0,
      reviews: 80,
      rating: 4.4,
      perNight: 180,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_2.png',
      titleTxt: 'Queen Hotel',
      subTxt: 'Wembley, London',
      dist: 4.0,
      reviews: 74,
      rating: 4.5,
      perNight: 200,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_3.png',
      titleTxt: 'Grand Royal Hotel',
      subTxt: 'Wembley, London',
      dist: 3.0,
      reviews: 62,
      rating: 4.0,
      perNight: 60,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_4.png',
      titleTxt: 'Queen Hotel',
      subTxt: 'Wembley, London',
      dist: 7.0,
      reviews: 90,
      rating: 4.4,
      perNight: 170,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_5.png',
      titleTxt: 'Grand Royal Hotel',
      subTxt: 'Wembley, London',
      dist: 2.0,
      reviews: 240,
      rating: 4.5,
      perNight: 200,
    ),
  ];

  static List<PetListData> GroomingList = <PetListData>[
    PetListData(
      imagePath: 'assets/petservice/pet_1.png',
      titleTxt: 'Heads Up For Tails ',
      subTxt: 'Wembley, London',
      dist: 2.0,
      reviews: 80,
      rating: 4.4,
      perNight: 180,
      isOpen: true,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_2.png',
      titleTxt: 'Wiggles.in Pet Clinics',
      subTxt: 'Wembley, London',
      dist: 4.0,
      reviews: 74,
      rating: 4.5,
      perNight: 200,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_3.png',
      titleTxt: 'Max Vets',
      subTxt: 'Wembley, London',
      dist: 3.0,
      reviews: 62,
      rating: 4.0,
      perNight: 60,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_4.png',
      titleTxt: 'Petzz – Veterinary At Home',
      subTxt: 'Wembley, London',
      dist: 7.0,
      reviews: 90,
      rating: 4.4,
      perNight: 170,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_5.png',
      titleTxt: 'Grand Royal Hotel',
      subTxt: 'Wembley, London',
      dist: 2.0,
      reviews: 240,
      rating: 4.5,
      perNight: 200,
    ),
  ];

  static List<PetListData> Boarding = <PetListData>[
    PetListData(
      imagePath: 'assets/petservice/pet_1.png',
      titleTxt: 'Just Dogs',
      subTxt: 'Wembley, London',
      dist: 2.0,
      reviews: 80,
      rating: 4.4,
      perNight: 180,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_2.png',
      titleTxt: 'Queen Hotel',
      subTxt: 'Wembley, London',
      dist: 4.0,
      reviews: 74,
      rating: 4.5,
      perNight: 200,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_3.png',
      titleTxt: 'Grand Royal Hotel',
      subTxt: 'Wembley, London',
      dist: 3.0,
      reviews: 62,
      rating: 4.0,
      perNight: 60,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_4.png',
      titleTxt: 'Queen Hotel',
      subTxt: 'Wembley, London',
      dist: 7.0,
      reviews: 90,
      rating: 4.4,
      perNight: 170,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_5.png',
      titleTxt: 'Grand Royal Hotel',
      subTxt: 'Wembley, London',
      dist: 2.0,
      reviews: 240,
      rating: 4.5,
      perNight: 200,
    ),
  ];

  static List<PetListData> training = <PetListData>[
    PetListData(
      imagePath: 'assets/petservice/pet_1.png',
      titleTxt: 'Grand Royal Hotel',
      subTxt: 'Wembley, London',
      dist: 2.0,
      reviews: 80,
      rating: 4.4,
      perNight: 180,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_2.png',
      titleTxt: 'Queen Hotel',
      subTxt: 'Wembley, London',
      dist: 4.0,
      reviews: 74,
      rating: 4.5,
      perNight: 200,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_3.png',
      titleTxt: 'Grand Royal Hotel',
      subTxt: 'Wembley, London',
      dist: 3.0,
      reviews: 62,
      rating: 4.0,
      perNight: 60,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_4.png',
      titleTxt: 'Queen Hotel',
      subTxt: 'Wembley, London',
      dist: 7.0,
      reviews: 90,
      rating: 4.4,
      perNight: 170,
    ),
    PetListData(
      imagePath: 'assets/petservice/pet_5.png',
      titleTxt: 'Grand Royal Hotel',
      subTxt: 'Wembley, London',
      dist: 2.0,
      reviews: 240,
      rating: 4.5,
      perNight: 200,
    ),
  ];
}
