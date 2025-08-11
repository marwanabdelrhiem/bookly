import 'access_info.dart';
import 'layer_info.dart';
import 'sale_info.dart';
import 'volume_info.dart';

class Book {
	String? kind;
	String? id;
	String? etag;
	String? selfLink;
	VolumeInfo? volumeInfo;
	LayerInfo? layerInfo;
	SaleInfo? saleInfo;
	AccessInfo? accessInfo;

	Book({
		this.kind, 
		this.id, 
		this.etag, 
		this.selfLink, 
		this.volumeInfo, 
		this.layerInfo, 
		this.saleInfo, 
		this.accessInfo, 
	});

	factory Book.fromJson(Map<String, dynamic> json) => Book(
				kind: json['kind'] as String?,
				id: json['id'] as String?,
				etag: json['etag'] as String?,
				selfLink: json['selfLink'] as String?,
				volumeInfo: json['volumeInfo'] == null
						? null
						: VolumeInfo.fromJson(json['volumeInfo'] as Map<String, dynamic>),
				layerInfo: json['layerInfo'] == null
						? null
						: LayerInfo.fromJson(json['layerInfo'] as Map<String, dynamic>),
				saleInfo: json['saleInfo'] == null
						? null
						: SaleInfo.fromJson(json['saleInfo'] as Map<String, dynamic>),
				accessInfo: json['accessInfo'] == null
						? null
						: AccessInfo.fromJson(json['accessInfo'] as Map<String, dynamic>),
			);


}
