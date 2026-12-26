class AccessInfo {
  String? country;
  String? viewability;
  bool? embeddable;
  bool? publicDomain;

  AccessInfo({
    this.country,
    this.viewability,
    this.embeddable,
    this.publicDomain,
  });

  factory AccessInfo.fromJson(Map<String, dynamic> json) => AccessInfo(
    country: json['country'] as String?,
    viewability: json['viewability'] as String?,
    embeddable: json['embeddable'] as bool?,
    publicDomain: json['publicDomain'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'country': country,
    'viewability': viewability,
    'embeddable': embeddable,
    'publicDomain': publicDomain,
  };
}
