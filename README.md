# 🚗 MoveNow - Aplicación de Movilidad y Transporte

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

## 📱 Descripción del Proyecto

**MoveNow** es una aplicación completa de movilidad y transporte desarrollada en **Flutter y Dart**, diseñada para facilitar la solicitud y reserva de viajes. Funciona como una plataforma integrada que conecta pasajeros con conductores, similar a aplicaciones como Uber.

El proyecto está construido siguiendo **principios de arquitectura limpia**, con énfasis en la **reutilización de componentes** y **diseño responsivo** para garantizar una experiencia óptima en cualquier dispositivo.

---

## ✨ Principales Características

### Para Pasajeros
- 🗺️ **Solicitud de viajes en tiempo real** - Solicita viajes con un clic
- 💳 **Múltiples métodos de pago** - Efectivo, tarjeta, cartera digital
- 👤 **Perfil personalizado** - Gestiona tu información y preferencias
- 🔔 **Notificaciones en tiempo real** - Recibe actualizaciones de tu viaje
- 🚌 **Transporte público integrado** - Consulta opciones de transporte público

---

## 🏗️ Arquitectura del Proyecto

La aplicación sigue una **arquitectura limpia y modular**:

```
lib/
├── main.dart                    # Punto de entrada
├── src/
│   ├── app/                     # Configuración de la aplicación
│   ├── core/                    # Lógica compartida y utilidades
│   ├── features/                # Módulos de funcionalidad
│   │   ├── splash/              # Pantalla de carga inicial
│   │   ├── onboarding/          # Flujo de bienvenida
│   │   ├── auth/                # Autenticación
│   │   ├── dashboard/           # Pantalla principal
│   │   ├── ride_request/        # Solicitud de viajes
│   │   ├── booking/             # Reserva de viajes
│   │   ├── maps/                # Mapas y ubicación
│   │   ├── driver/              # Panel de conductor
│   │   ├── trip/                # Detalles del viaje
│   │   ├── payments/            # Procesamiento de pagos
│   │   ├── wallet/              # Cartera digital
│   │   ├── notifications/       # Sistema de notificaciones
│   │   ├── support_chat/        # Chat de soporte
│   │   ├── profile/             # Perfil de usuario
│   │   └── public_transport/    # Integración transporte público
│   └── shared/                  # Componentes reutilizables
```

---

## 📋 Requisitos Previos

- **Flutter SDK** 3.0 o superior
- **Dart SDK** 3.0 o superior
- **Git** instalado
- Una cuenta de desarrollador (según la plataforma objetivo)

---

## 🚀 Instalación y Configuración

### 1. Clonar el repositorio
```bash
git clone <repository-url>
cd Flutter_APP
```

### 2. Instalar dependencias
```bash
flutter pub get
```

### 3. Generar código (si es necesario)
```bash
flutter pub run build_runner build
```

### 4. Ejecutar la aplicación
```bash
# En desarrollo
flutter run

# Con modo release
flutter run --release
```

---

## 🛠️ Dependencias Principales

| Dependencia | Versión | Propósito |
|------------|---------|-----------|
| **flutter_map** | 8.2.2 | Mapas interactivos basados en ubicación |
| **latlong2** | 0.9.1 | Manejo de coordenadas geográficas |
| **lucide_icons** | - | Librería de iconos moderna |
| **cupertino_icons** | - | Iconos estándar de Flutter |

Para ver todas las dependencias, consulta [pubspec.yaml](pubspec.yaml).

---

## 🎨 Diseño y Experiencia de Usuario

- **Tema Material 3** con paleta de colores personalizada
- **Color principal**: Azul oscuro (#0B1F3A)
- **Diseño responsivo** compatible con diferentes tamaños de pantalla
- **Componentes reutilizables** para mantener consistencia visual

---

## 📂 Estructura del Proyecto

- `android/` - Código específico para Android
- `ios/` - Código específico para iOS
- `web/` - Código para plataforma web
- `windows/` - Código específico para Windows
- `macos/` - Código específico para macOS
- `linux/` - Código específico para Linux
- `lib/` - Código Dart principal
- `test/` - Tests y pruebas unitarias

---

## 🧪 Testing

Para ejecutar los tests del proyecto:

```bash
flutter test
```

---
## 📄 Licencia

Este proyecto está bajo licencia MIT.

---

**Última actualización**: Abril 2026
