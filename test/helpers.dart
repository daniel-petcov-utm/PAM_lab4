import 'dart:convert';
import 'dart:io';

/// Reads a JSON fixture (a real response saved from the API).
String fixture(String name) => File('test/fixtures/$name').readAsStringSync();

Map<String, dynamic> fixtureJson(String name) =>
    jsonDecode(fixture(name)) as Map<String, dynamic>;
