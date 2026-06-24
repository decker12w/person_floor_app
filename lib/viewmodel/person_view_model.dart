import 'package:flutter/material.dart';

import '../data/person.dart';
import '../data/person_dao.dart';

class PersonViewModel extends ChangeNotifier {
  PersonViewModel(this._personDao);

  final PersonDao _personDao;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  String? errorMessage;

  Stream<List<Person>> get personsStream =>
      _personDao.findAllPersonsAsStream();

  Future<void> addPerson() async {
    final name = nameController.text.trim();
    final ageText = ageController.text.trim();
    final age = int.tryParse(ageText);

    if (name.isEmpty || age == null) {
      errorMessage = 'Informe um nome e uma idade válida.';
      notifyListeners();
      return;
    }

    await _personDao.insertPerson(Person(name: name, age: age));

    nameController.clear();
    ageController.clear();
    errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }
}
