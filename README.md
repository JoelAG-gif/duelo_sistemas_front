# Duelo de Sistemas (App Flutter)

Quiz de Ingeniería de Sistemas para practicar solo o jugar **duelos en tiempo real** contra otra persona. Esta es la app móvil; el servidor está en el repositorio `duelo_backend` (Elixir / Phoenix).

## ¿Qué hace la app?

- **4 temas**: Programación, Sistemas operativos, Inteligencia artificial y Seguridad informática.
- **Práctica sin conexión**: preguntas de opción múltiple con marcador y resultado final. Funciona sin internet.
- **Duelo online**: dos jugadores se unen a una sala con un código y responden las mismas 5 preguntas al mismo tiempo. El servidor valida las respuestas y envía marcador y ganador en tiempo real. También se puede jugar contra un bot.
- **Historial**: los duelos terminados se guardan en el dispositivo y no se pierden al cerrar la app.
- **Mis preguntas (CRUD)**: crear, editar y eliminar preguntas propias, y descargar o publicar preguntas del servidor.
- **Ranking global**: se consulta al backend por GraphQL.
- **Estados de red**: cargando, éxito y error con botón de reintentar.

## Etapas del reto

| Etapa | Qué incluye | Dónde |
|---|---|---|
| 1. App Flutter | Temas, preguntas, duelo con marcador y resultado | `lib/features/` |
| 2. Navegación | GoRouter con 5 rutas, deep link y diseño responsive | `lib/core/router/`, `lib/core/responsive/` |
| 3. Datos locales | Drift + Riverpod, CRUD, migración v1 a v2, provider global de la base | `lib/data/local/`, `lib/providers/` |
| 4. Backend | GraphQL, Phoenix Channels y estados de carga, éxito y error | `lib/data/remote/` |

**Rutas:** `/` inicio, `/practica/:temaId`, `/duelo/:codigo`, `/historial`, `/preguntas/:temaId`.
**Deep link:** `duelosistemas://app/duelo/CODIGO`.

## Tecnologías

Flutter 3.x (Dart 3) · go_router · flutter_riverpod · drift + drift_flutter (SQLite) · http (GraphQL) · web_socket_channel (cliente propio del protocolo de Phoenix Channels).

## Requisitos

- Flutter SDK (canal stable) y VS Code o Android Studio.
- Para Android: un emulador o un celular, y el Android SDK instalado.
- El backend corriendo (ver el README de `duelo_backend`) si quieres probar duelos online, ranking y sincronización de preguntas. La práctica y el CRUD local funcionan sin el backend.

## Cómo levantarlo

**1. Clonar e instalar dependencias**
```bash
git clone <URL-de-este-repositorio> duelo_sistemas
cd duelo_sistemas
flutter pub get
```

**2. Generar el código de Drift**
```bash
dart run build_runner build --delete-conflicting-outputs
```
Genera `lib/data/local/app_database.g.dart`. Si el archivo ya está en el repositorio, este paso no es necesario, pero no hace daño. Repítelo cada vez que cambies las tablas.

**3. Levantar el backend** (en otra terminal, dentro de `duelo_backend`)
```bash
docker compose up --build
```
Debe responder `http://localhost:4000/health`.

**4. Ejecutar la app**

*Emulador de Android (por defecto apunta a `10.0.2.2:4000`, que es tu PC visto desde el emulador):*
```bash
flutter devices
flutter run -d <id-del-emulador>
```

*Chrome (usa `localhost:4000`):*
```bash
flutter run -d chrome
```
En web, Drift necesita `web/sqlite3.wasm` y `web/drift_worker.js`, que ya están en la carpeta `web/`.

*Celular físico en la misma red Wi-Fi:*
```bash
flutter run --dart-define=API_HOST=192.168.1.20:4000
```
Cambia la IP por la de tu PC.

*Backend con HTTPS:*
```bash
flutter run --dart-define=API_HOST=mi-dominio.com --dart-define=API_SEGURO=true
```

## Cómo probar

1. **Práctica**: elige un tema, juega y revisa el resultado.
2. **Persistencia**: cierra la app por completo y ábrela. El historial y las preguntas siguen ahí.
3. **CRUD**: en *Mis preguntas* crea, edita y elimina preguntas.
4. **Duelo con dos jugadores**: abre la app en dos clientes (por ejemplo, emulador y Chrome). En uno crea el duelo sin bot, en el otro escribe el código. Los dos marcan "listo" y juegan.
5. **Errores**: apaga el backend y repite una acción para ver el estado de error con reintento.

## Estructura del proyecto

```
lib/
  main.dart, app.dart
  core/            router (GoRouter), tema, responsive, configuración del backend
  data/
    local/         Drift: tablas, migraciones y datos iniciales
    remote/        GraphQL (HTTP) y cliente de Phoenix Channels (WebSocket)
    repositories/  las pantallas hablan con repositorios, no con Drift directamente
  providers/       providers globales de Riverpod
  features/
    temas/         inicio, modelos y tarjetas
    duelo/         práctica local y duelo online
    historial/     historial local y ranking del servidor
    preguntas/     CRUD de preguntas
```

## Decisiones de diseño

- **Repositorios**: las pantallas no saben si los datos vienen de Drift o del servidor.
- **El servidor manda en el duelo**: la app solo muestra el estado que recibe y envía "listo" y "responder". La respuesta correcta no viaja hasta que se cierra la pregunta.
- **Cliente de Channels propio** (`phoenix_client.dart`): implementa el protocolo de Phoenix (join, push con `ref`, heartbeat) sobre `web_socket_channel`.
- **GraphQL con `http`**: cada consulta es un POST con `query` y `variables`.
- **Migración de Drift**: el esquema está en la versión 2. La versión 1 no tenía la columna `rival` en `Duelos`, y `onUpgrade` la agrega con `addColumn` sin perder datos.

## Uso de inteligencia artificial

Usé **Claude** (Anthropic) como asistente de programación. Generó la base del código a partir de la arquitectura que definí. Yo elegí la idea, los temas y la arquitectura, ejecuté el proyecto, revisé el código y resolví los errores de entorno y compilación que aparecieron. El detalle se explica en el video de la entrega.