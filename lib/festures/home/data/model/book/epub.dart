class Epub {
	bool? isAvailable;
	String? acsTokenLink;

	Epub({this.isAvailable, this.acsTokenLink});

	factory Epub.fromJson(Map<String, dynamic> json) => Epub(
				isAvailable: json['isAvailable'] as bool?,
				acsTokenLink: json['acsTokenLink'] as String?,
			);


}
