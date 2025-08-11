import 'layer.dart';

class LayerInfo {
	List<Layer>? layers;

	LayerInfo({this.layers});

	factory LayerInfo.fromJson(Map<String, dynamic> json) => LayerInfo(
				layers: (json['layers'] as List<dynamic>?)
						?.map((e) => Layer.fromJson(e as Map<String, dynamic>))
						.toList(),
			);



}
