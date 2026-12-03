import 'dart:convert';
import 'package:flutter_contacts_service/flutter_contacts_service.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactService {
  static Future<List<Map<String, dynamic>>?> getContacts({
    String mode = 'read_all', // 'read_all', 'single', 'multi', 'pick_single', 'pick_multiple'
    String? searchQuery,
    bool withProperties = false,
    bool withThumbnail = false,
    bool withPhoto = false,
    bool withGroups = false,
    bool withAccounts = false,
    bool sorted = true,
  }) async {
    final status = await Permission.contacts.request();
    if (status.isGranted) {
      List<ContactInfo> contacts = [];
      
      if (mode == 'single' || mode == 'pick_single') {
        final contact = await FlutterContactsService.openDeviceContactPicker();
        if (contact != null) {
          contacts = [contact];
        }
      } else if (mode == 'pick_multiple' || mode == 'multi') {
        // flutter_contacts_service does not have a native multi-picker.
        // We fetch all contacts so the application can present a custom multi-select UI.
        contacts = await FlutterContactsService.getContacts(
          withThumbnails: withThumbnail || withPhoto,
        );
      } else {
        if (searchQuery != null && searchQuery.isNotEmpty) {
           contacts = await FlutterContactsService.getContacts(
             query: searchQuery,
             withThumbnails: withThumbnail || withPhoto,
           );
        } else {
           contacts = await FlutterContactsService.getContacts(
             withThumbnails: withThumbnail || withPhoto,
           );
        }
      }
      
      // Filter by search query if provided (if single picker wasn't used)
      if (searchQuery != null && searchQuery.isNotEmpty && mode != 'single' && mode != 'pick_single') {
         contacts = contacts.where((c) {
            final nameMatch = (c.displayName ?? '').toLowerCase().contains(searchQuery.toLowerCase());
            final phoneMatch = (c.phones?.isNotEmpty ?? false) && c.phones!.any((p) => (p.value ?? '').contains(searchQuery));
            return nameMatch || phoneMatch;
         }).toList();
      }

      return contacts.map((c) {
        return {
          'id': c.identifier ?? '',
          'displayName': c.displayName ?? '',
          'thumbnail': c.avatar != null ? base64Encode(c.avatar!) : null,
          'photo': c.avatar != null ? base64Encode(c.avatar!) : null,
          'isStarred': false,
          'name': {
            'first': c.givenName ?? '',
            'last': c.familyName ?? '',
            'middle': c.middleName ?? '',
            'prefix': c.prefix ?? '',
            'suffix': c.suffix ?? '',
            'nickname': '',
            'firstPhonetic': '',
            'lastPhonetic': '',
            'middlePhonetic': ''
          },
          'phones': (c.phones ?? []).map((p) => {
            'number': p.value ?? '', 
            'normalizedNumber': p.value ?? '', 
            'label': p.label ?? 'mobile', 
            'customLabel': '', 
            'isPrimary': false
          }).toList(),
          'emails': (c.emails ?? []).map((e) => {
            'address': e.value ?? '', 
            'label': e.label ?? 'home', 
            'customLabel': '', 
            'isPrimary': false
          }).toList(),
          'addresses': [],
          'organizations': c.company != null ? [{
            'company': c.company, 
            'title': c.jobTitle ?? ''
          }] : [],
          'websites': [],
          'socialMedias': [],
          'events': c.birthday != null ? [{'date': c.birthday?.toString(), 'label': 'birthday'}] : [],
          'notes': c.note != null ? [{'note': c.note}] : [],
          'accounts': [],
          'groups': []
        };
      }).toList();
    } else {
      return null;
    }
  }
}
