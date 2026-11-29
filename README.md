# IntercambiosUC

Plataforma web para que estudiantes de la UC **presten e intercambien** apuntes, libros, implementos de laboratorio y servicios entre ellos, en vez de comprarlos o perderlos en grupos de WhatsApp.


---

## Información del curso

| | |
|---|---|
| **Curso** | IIC2143 – Ingeniería de Software |
| **Universidad** | Pontificia Universidad Católica de Chile |
| **Semestre** | 2026-2 |
| **Grupo** | 141 |

### Integrantes

- André Angulo
- Catalina Reyes
- Fernanda Miranda

---

## Funcionalidades

- **Visitantes:** ven la página de inicio y exploran el catálogo con filtros por nombre, modalidad y categoría.
- **Usuarios registrados** (correo `@uc.cl` o `@estudiante.uc.cl`):
  1. Publican lo que ofrecen (préstamo o intercambio), con fotos.
  2. Solicitan publicaciones de otros; el dueño acepta o rechaza.
  3. Coordinan por **chat**, con un mapa para elegir el punto de encuentro.
  4. Ambos confirman la entrega o devolución y se **califican** mutuamente.
  5. Reciben notificaciones, ganan logros, arman su lista de deseos, revisan su historial de transacciones y pueden reportar conductas o publicaciones.
- **Administradores:** gestionan categorías, revisan reportes, ven usuarios con calificación baja y pueden **suspender o reactivar** cuentas.

La interfaz está en español y tiene modo claro y oscuro (interruptor en la barra superior).

### Cuenta de prueba (administrador)

| Correo | Contraseña |
|---|---|
| `admindemo@uc.cl` | `123` |

Esta cuenta existe tanto en producción como en local (la crea `db/seeds.rb`).

---

## Tecnologías

- **Backend:** Ruby 4.0.1, Ruby on Rails 8.1
- **Base de datos:** PostgreSQL
- **Frontend:** Hotwire (Turbo + Stimulus), Importmap, Propshaft
- **Autenticación:** Devise (con separación entre `User` y `Credential`)
- **Búsqueda y filtros:** Ransack
- **Imágenes:** Active Storage + Cloudinary (producción), disco local (desarrollo)
- **Logros:** Merit
- **Tests:** Minitest + SimpleCov
- **Deploy:** Docker en Render

---

## Cómo correrlo de forma local

### 1. Requisitos

- Ruby **4.0.1** (ver `.ruby-version`; se recomienda instalarlo con `rbenv`, `asdf` o `mise`)
- **PostgreSQL** corriendo localmente
- **libvips** (lo usa `image_processing` para las imágenes)
- Git y Bundler

En Ubuntu / WSL:

```bash
sudo apt update
sudo apt install -y postgresql libpq-dev libvips
sudo service postgresql start
```

En macOS (Homebrew):

```bash
brew install postgresql vips
brew services start postgresql
```

### 2. Clonar e instalar dependencias

```bash
git clone https://github.com/IIC2143/2026-2-grupo-141.git
cd 2026-2-grupo-141
bundle install
```

### 3. Configurar la base de datos

La app lee el usuario y la contraseña de PostgreSQL desde las variables de entorno `DB_USER` y `DB_PASSWORD`:

```bash
export DB_USER=tu_usuario_postgres
export DB_PASSWORD=tu_contraseña_postgres
```

> Si aún no tienes un usuario en PostgreSQL, puedes crearlo con:
> `sudo -u postgres createuser -s tu_usuario_postgres --pwprompt`

Luego crea la base de datos, corre las migraciones y carga los datos iniciales (categorías y cuenta de administrador):

```bash
bin/rails db:create db:migrate db:seed
```

### 4. Levantar el servidor

```bash
rails server
```

Abre [http://localhost:3000](http://localhost:3000) e inicia sesión con la cuenta de administrador de prueba, o regístrate con un correo `@uc.cl` / `@estudiante.uc.cl`.

En desarrollo las imágenes se guardan en la carpeta `storage/`, así que **no se necesita Cloudinary** para correrlo localmente.

---

## Tests y calidad de código

```bash
bin/rails test        # corre todos los tests (modelos, controladores e integración)
bin/rubocop           # revisa el estilo del código
bin/brakeman          # análisis estático de seguridad
```

Después de correr los tests, el reporte de cobertura queda en `coverage/index.html`.

---

## Documentación

En la carpeta [`docs/`](docs/) están:

- Diagrama Entidad-Relación
- Historias de Usuario
- Lógica de las Historias de Usuario
- Reglamento Interno del Equipo

---

