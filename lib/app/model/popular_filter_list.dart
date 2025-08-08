class PopularFilterListData {
  PopularFilterListData({this.titleTxt = '', this.isSelected = false});

  String titleTxt;
  bool isSelected;

  static List<PopularFilterListData> popularFList = <PopularFilterListData>[
    PopularFilterListData(titleTxt: 'all', isSelected: true),
    PopularFilterListData(titleTxt: 'Grooming', isSelected: false),
    PopularFilterListData(titleTxt: 'Boarding', isSelected: false),
    PopularFilterListData(titleTxt: 'Vet', isSelected: false),
    PopularFilterListData(titleTxt: 'Training', isSelected: false),
  ];

  static List<PopularFilterListData> accomodationList = [
    PopularFilterListData(titleTxt: 'All', isSelected: false),
    PopularFilterListData(titleTxt: 'Apartment', isSelected: false),
    PopularFilterListData(titleTxt: 'Home', isSelected: true),
    PopularFilterListData(titleTxt: 'Villa', isSelected: false),
    PopularFilterListData(titleTxt: 'Hotel', isSelected: false),
    PopularFilterListData(titleTxt: 'Resort', isSelected: false),
  ];
}
