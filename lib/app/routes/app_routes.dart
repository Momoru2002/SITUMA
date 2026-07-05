// Nama konstanta rute memang sengaja UPPER_CASE (konvensi umum GetX),
// jadi warning "constant_identifier_names" untuk file ini diabaikan.
// ignore_for_file: constant_identifier_names
part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const SPLASH = '/splash';
  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const MAIN = '/main';
  static const TUGAS_FORM = '/tugas-form';
  static const TUGAS_EDIT = '/tugas-edit';
}
