# ��� Sistema de Rotas - go_router

Sistema de navegação customizado usando **go_router** com arquitetura modular e type-safe.

## ��� Estrutura

```
lib/core/routes/
├── app_routes.dart         # Constantes de paths e names
├── route_module.dart       # Interface para módulos
├── route_manager.dart      # Configuração central do GoRouter
└── navigation.dart         # Helpers de navegação
```

## ��� Como Usar

### 1️⃣ Navegação Básica

```dart
// Usando extension methods (recomendado)
context.toHome();
context.toNewAssessment();

// Ou usando a classe Navigation
Navigation.toHome(context);
```

### 2️⃣ Passando Dados entre Telas

```dart
// Na tela origem (skin_fold_page.dart)
final results = controller.getResults(weight);
context.toSkinFoldResults(results);

// Na tela destino (skin_fold_results_page.dart)
class SkinFoldResultsPage extends StatelessWidget {
  final Map<String, dynamic> resultsData;
  
  const SkinFoldResultsPage({required this.resultsData});
  
  @override
  Widget build(BuildContext context) {
    final percentage = resultsData['bodyFatPercentage'];
    // usar os dados...
  }
}
```

### 3️⃣ Navegação com Paths Dinâmicos

```dart
// Path parameters
context.goToNamed(
  'user-profile',
  pathParameters: {'id': '123'},
);

// Query parameters
context.goToNamed(
  'search',
  queryParameters: {'q': 'flutter', 'page': '1'},
);

// Extra data (objetos complexos)
context.pushToNamed(
  'details',
  extra: {'user': userObject, 'timestamp': DateTime.now()},
);
```

### 4️⃣ Navegação Avançada

```dart
// Push (mantém histórico)
context.pushTo('/profile');

// Replace (substitui tela atual)
context.pushReplacement('/login');

// Pop (voltar)
context.popPage();
if (context.canPopPage) {
  context.popPage(resultData);
}
```

## ��� Adicionando Novo Módulo de Rotas

### Passo 1: Criar arquivo de rotas do módulo

```dart
// lib/modules/my_feature/my_feature_routes.dart
import 'package:go_router/go_router.dart';
import 'package:body_comp_app/core/routes/route_module.dart';

class MyFeatureRoutes implements RouteModule {
  @override
  List<RouteBase> getRoutes() {
    return [
      GoRoute(
        path: '/my-feature',
        name: 'my-feature',
        builder: (context, state) => const MyFeaturePage(),
        routes: [
          // Rotas filhas
          GoRoute(
            path: 'details/:id',
            name: 'my-feature-details',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return MyDetailsPage(id: id);
            },
          ),
        ],
      ),
    ];
  }
}
```

### Passo 2: Registrar no RouteManager

```dart
// lib/core/routes/route_manager.dart
static final List<RouteModule> _modules = [
  NewAssessmentRoutes(),
  MyFeatureRoutes(), // ← adicionar aqui
];
```

### Passo 3: Adicionar constantes em AppRoutes

```dart
// lib/core/routes/app_routes.dart
class AppRoutes {
  static const String myFeaturePath = '/my-feature';
  static const String myFeatureName = 'my-feature';
}
```

### Passo 4: Adicionar helper em Navigation (opcional)

```dart
// lib/core/routes/navigation.dart
static void toMyFeature(BuildContext context, {Object? data}) {
  context.pushNamed(AppRoutes.myFeatureName, extra: data);
}

// No extension
void toMyFeature({Object? data}) {
  Navigation.toMyFeature(this, data: data);
}
```

## ��� Conceitos Importantes

### Path vs Name

- **Path**: URL da rota (`/new-assessment/results`)
- **Name**: Identificador único (`skin-fold-results`)

Use **names** para navegação type-safe e paths para deep linking.

### Rotas Absolutas vs Relativas

```dart
// Absoluta (começa com /)
GoRoute(path: '/settings')

// Relativa (dentro de parent route)
GoRoute(
  path: '/parent',
  routes: [
    GoRoute(path: 'child'), // será /parent/child
  ],
)
```

### Extra Data

Use `extra` para passar objetos complexos que não podem ir na URL:

```dart
// ✅ Bom - usar extra
context.pushNamed('results', extra: complexObject);

// ❌ Ruim - não serializable
context.pushNamed('results?data=$complexObject');
```

## ��� Vantagens desta Arquitetura

✅ **Modular**: Cada feature gerencia suas próprias rotas  
✅ **Type-safe**: Menos erros em runtime  
✅ **Escalável**: Fácil adicionar novos módulos  
✅ **Deep Linking**: Suporta URLs complexas  
✅ **Testável**: Rotas podem ser testadas isoladamente  
✅ **Manutenível**: Código organizado e desacoplado

## ��� Documentação Official

- [go_router package](https://pub.dev/packages/go_router)
- [Flutter Navigation](https://docs.flutter.dev/ui/navigation)
