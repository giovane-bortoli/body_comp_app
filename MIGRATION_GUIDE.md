# ��� Guia de Migração - Navigator → go_router

## ⚠️ Mudanças Importantes

### Antes (Navigator)
```dart
Navigator.of(context).pushNamed('/route', arguments: data);
```

### Depois (go_router)
```dart
context.pushToNamed('route-name', extra: data);
```

## ��� Tabela de Conversão

| Ação | Antes (Navigator) | Depois (go_router) |
|------|------------------|-------------------|
| **Push com nome** | `Navigator.pushNamed(context, '/route')` | `context.pushToNamed('route-name')` |
| **Push com args** | `Navigator.pushNamed(context, '/route', arguments: data)` | `context.pushToNamed('route-name', extra: data)` |
| **Go (replace)** | `Navigator.pushReplacementNamed(context, '/route')` | `context.goToNamed('route-name')` |
| **Pop** | `Navigator.pop(context)` | `context.popPage()` |
| **Can pop** | `Navigator.canPop(context)` | `context.canPopPage` |

## ��� Exemplos Práticos

### Exemplo 1: Navegação Simples
```dart
// ❌ Antigo
Navigator.of(context).pushNamed(AppRoutes.newAssessment);

// ✅ Novo
context.toNewAssessment();
```

### Exemplo 2: Passando Dados
```dart
// ❌ Antigo
Navigator.of(context).pushNamed(
  AppRoutes.skinFoldPageResults,
  arguments: {'result': data},
);

// ✅ Novo
context.toSkinFoldResults({'result': data});
```

### Exemplo 3: Recebendo Dados
```dart
// ❌ Antigo
@override
Widget build(BuildContext context) {
  final args = ModalRoute.of(context)?.settings.arguments as Map?;
  final data = args?['result'];
}

// ✅ Novo - Dados vêm pelo construtor
class SkinFoldResultsPage extends StatelessWidget {
  final Map<String, dynamic> resultsData;
  
  const SkinFoldResultsPage({required this.resultsData});
  
  @override
  Widget build(BuildContext context) {
    final result = resultsData['result'];
  }
}
```

## ���️ Como Migrar Código Existente

### Passo 1: Encontrar Navegação Antiga
Busque por padrões como:
- `Navigator.of(context).pushNamed`
- `Navigator.pushNamed`
- `Navigator.pop`

### Passo 2: Substituir por Helpers
Use os helpers do `navigation.dart`:
- `context.toHome()`
- `context.toNewAssessment()`
- `context.toSkinFoldResults(data)`
- `context.popPage()`

### Passo 3: Atualizar Recepção de Dados
Mude de `ModalRoute.of(context)?.settings.arguments` para parâmetros do construtor.

## ✅ Checklist de Migração

- [ ] Atualizar app_widget.dart (MaterialApp → MaterialApp.router)
- [ ] Substituir Navigator.pushNamed por context.pushToNamed
- [ ] Substituir Navigator.pop por context.popPage
- [ ] Mudar argumentos de arguments para extra
- [ ] Atualizar widgets que recebem dados via arguments
- [ ] Testar todas as navegações
- [ ] Verificar deep links (se aplicável)

## ��� Benefícios da Migração

✅ **Type-safe**: Menos erros em runtime  
✅ **Deep Linking**: URLs automáticas  
✅ **Web Support**: Navegação funciona na web  
✅ **Declarativo**: Rotas mais fáceis de ler  
✅ **Testável**: Simples mockar rotas  

## ��� Problemas Comuns

### Problema: "Cannot find context"
**Solução**: Importe `package:body_comp_app/core/routes/navigation.dart`

### Problema: "extra is null"
**Solução**: Use operador null-aware:
```dart
final data = state.extra as Map<String, dynamic>? ?? {};
```

### Problema: Rotas não funcionam
**Solução**: Verifique se o módulo está registrado em `RouteManager._modules`
