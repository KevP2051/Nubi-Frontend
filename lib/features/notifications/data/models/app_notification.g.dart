part of 'app_notification.dart';

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: json['id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      payload: json['payload'] as Map<String, dynamic>?,
      read: json['read'] as bool,
      readAt: json['readAt'] as String?,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'message': instance.message,
      'payload': ?instance.payload,
      'read': instance.read,
      'readAt': ?instance.readAt,
      'createdAt': instance.createdAt,
    };

_NotificationPreference _$NotificationPreferenceFromJson(
  Map<String, dynamic> json,
) => _NotificationPreference(
  type: json['type'] as String,
  label: json['label'] as String,
  enabled: json['enabled'] as bool,
);

Map<String, dynamic> _$NotificationPreferenceToJson(
  _NotificationPreference instance,
) => <String, dynamic>{
  'type': instance.type,
  'label': instance.label,
  'enabled': instance.enabled,
};