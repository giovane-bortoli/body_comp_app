import 'package:body_comp_app/core/di/dependecy_module.dart';
import 'package:body_comp_app/core/utils/log_info.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

class ServiceLocator {
  static final List<DependencyModule> _modules = [];

  static Future<void> init() async {
    for (final module in _modules) {
      await module.registerDependencies(sl);
    }
    successLog('Service Locator initialized with ${_modules.length} modules.');
  }
}
