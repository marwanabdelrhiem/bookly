class Layer {
	String? layerId;
	String? volumeAnnotationsVersion;

	Layer({this.layerId, this.volumeAnnotationsVersion});

	factory Layer.fromJson(Map<String, dynamic> json) => Layer(
				layerId: json['layerId'] as String?,
				volumeAnnotationsVersion: json['volumeAnnotationsVersion'] as String?,
			);


}
