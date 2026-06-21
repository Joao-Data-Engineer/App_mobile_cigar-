# Cigar Store — App Móvil de Ventas

App móvil para catálogo y ventas de cigarros premium, construida con Flutter y Firebase.

## Stack tecnológico

| Capa | Tecnología |
|------|-----------|
| UI | Flutter 3.x |
| Estado | Riverpod 2.x |
| Navegación | go_router |
| Base de datos | Firebase Firestore (tiempo real) |
| Autenticación | Firebase Auth |
| Plataformas | Android (iOS ready) |

## Pantallas

- **Splash** — carga inicial, verifica sesión
- **Login** — correo y contraseña
- **Registro** — crear nueva cuenta
- **Catálogo** — grid de productos con búsqueda y filtro por categoría
- **Detalle** — información completa del producto con badge de disponibilidad

## Configuración inicial

### 1. Prerrequisitos (Windows)

- [Flutter SDK](https://docs.flutter.dev/get-started/install/windows) (canal estable)
- [Android Studio](https://developer.android.com/studio) con Android SDK
- Git

### 2. Configurar Firebase

1. Ve a [console.firebase.google.com](https://console.firebase.google.com)
2. Crea un proyecto → habilita **Authentication** (Email/Contraseña) y **Firestore**
3. Agrega una app Android con package name `com.cigarsales.cigar_store`
4. Descarga `google-services.json` → colócalo en `android/app/`
5. Instala FlutterFire CLI y configura:

```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=<tu-proyecto-firebase>
```

Esto genera `lib/firebase_options.dart` automáticamente (reemplaza el placeholder).

### 3. Instalar dependencias

```bash
flutter pub get
```

### 4. Cargar productos de prueba (opcional)

```bash
# Coloca serviceAccountKey.json en scripts/ (descarga desde Firebase Console → Cuentas de servicio)
pip install firebase-admin
python scripts/seed_firestore.py
```

### 5. Ejecutar la app

```bash
# Modo debug (desarrollo)
flutter run

# Compilar APK release
flutter build apk --release
# APK generado en: build/app/outputs/flutter-apk/app-release.apk
```

## Reglas de seguridad Firestore

Pega esto en Firebase Console → Firestore → Reglas:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /products/{productId} {
      allow read: if request.auth != null;
      allow write: if false;
    }
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

## Modelo de datos (colección `products`)

```json
{
  "nombre": "Cohiba Siglo VI",
  "descripcion": "...",
  "precio": 45.00,
  "disponible": true,
  "imagenUrl": "https://...",
  "categoria": "cubanos",
  "vitola": "Corona Grande",
  "pais": "Cuba",
  "marca": "Cohiba",
  "orden": 1
}
```

> Para marcar un producto como **agotado**, cambia `disponible: false` en la consola de Firebase. La app se actualiza en tiempo real en todos los dispositivos.

## Archivos que NO se deben commitear

```
android/app/google-services.json   ← credenciales Android Firebase
lib/firebase_options.dart          ← generado por flutterfire configure
scripts/serviceAccountKey.json     ← admin SDK key (permisos totales)
*.keystore / *.jks                 ← firma de la app
```

## Estructura del proyecto

```
lib/
├── main.dart
├── firebase_options.dart      (generado por FlutterFire CLI)
├── app/
│   ├── app.dart               (MaterialApp.router)
│   ├── router.dart            (go_router + redirección por auth)
│   └── theme.dart             (tema oscuro premium)
├── core/
│   ├── constants/
│   └── widgets/               (badge disponibilidad, shimmer, error)
└── features/
    ├── auth/                  (login, registro, providers)
    └── catalog/               (catálogo, detalle, modelo, providers)
```
