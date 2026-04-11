import 'package:beltei_is_app/models/menus/contacts/contact_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class ContactController extends GetxController {
  Rx<ContactModel> contactList = ContactModel().obs;
  final Map<String, ContactModel> cacheContactList = {};
  final language = Get.put(ChangeLanguageController());
  final RxInt page = 10.obs;
  var contactListIsLoading = false.obs;
  var contactListErrorMessage = ''.obs;

  // ------------------
  // GET FACEBOOK PAGES
  // ------------------
  Future<void> fetchContacts(final int pagination, final String title, {bool forceRefresh = false}) async {
    final lang = language.langKey();

    contactList.value = ContactModel();

    if (!forceRefresh && cacheContactList.containsKey(lang)) {
      contactList.value = cacheContactList[lang]!;
      return;
    }

    contactListIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/contact?pagination=$pagination&title=$title',
        method: Method.get,
      );
      final model = ContactModel.fromJson(response);
      title.isEmpty ? cacheContactList[lang] = model : null;
      contactList.value = model;
    } catch (e) {
      contactListErrorMessage('something_went_wrong'.tr);
    } finally {
      contactListIsLoading(false);
    }
  }
}
