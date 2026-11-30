# Architecture blueprint (dummy)

This is the picture for a new Flutter app. Names below are **dummy** (`Acme`, `Item`). Replace them with this product’s names in the first persistence packet.

One Dart package. Folders are the layers. Do not split into multiple packages unless a later packet opens it.

## Arrows

```text
ui / state / features
        │  depend on
        ▼
     domain          ← entities + ports (no Flutter, no Hive, no HTTP)
        ▲
        │  implements
      data           ← storage models, mappers, repository impls
        ▲
        │  constructs
       di            ← composition_root binds ports → impls
```

UI never imports `data/models/` or `package:hive`.

## Day-0 tree (after `Work-Agents/Create/Flutter-App.md`)

```text
App-Acme/
├── lib/
│   ├── main.dart
│   ├── app_identity.dart
│   ├── di/
│   │   └── composition_root.dart
│   ├── domain/
│   │   └── entity_store.dart
│   ├── data/
│   │   ├── local_db_setup.dart
│   │   ├── models/          (empty until first entity)
│   │   ├── mappers/
│   │   └── repositories/
│   ├── features/
│   ├── state/
│   ├── services/
│   ├── theme/
│   └── ui/
│       ├── screens/
│       └── widgets/
└── test/
    └── architecture/
        └── import_boundaries_test.dart
```

## After the first persisted thing (dummy: Item)

Teaching files live in [`example/`](./example/). They are **not** copied into `lib/` automatically.

```text
lib/domain/items/item.dart                 # hive-free entity  ← UI uses this
lib/domain/items/item_repository.dart      # port
lib/data/models/item_record.dart           # Hive / DTO only
lib/data/mappers/item_mapper.dart          # Item ↔ ItemRecord
lib/data/repositories/hive_item_repository.dart
lib/di/composition_root.dart               # itemRepoProvider
lib/state/items_provider.dart              # List<Item>
lib/ui/widgets/item_tile.dart              # takes Item, not ItemRecord
```

## Rules (short)

| Do | Do not |
|---|---|
| UI/state use `Item` | UI import `item_record.dart` |
| Map at the repository | `Hive.box` from a widget or feature |
| Bind in `di/` | `new HiveItemRepository()` inside UI |
| Keep `domain/` free of Flutter/Hive | Grow UI files past 400 lines |

First real entity: copy the **pattern** from `example/`, rename `Item` to the product noun, in an Approved Task packet.
