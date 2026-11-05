# IntercambiosUC

DATOS ESTUDIANTES:

- `André Angulo`
- `Catalina Reyes`
- `Fernanda Miranda`

Link del proyecto: [IntercambiosUC](https://intercambiosuc.onrender.com/)

## ¿Qué es?

IntercambiosUC es una plataforma para que estudiantes de la UC (campus San Joaquín) **presten e intercambien** apuntes, libros, implementos y servicios, en vez de comprarlos o perderlos en grupos de WhatsApp.

## ¿Cómo funciona?

- **Visitantes:** pueden ver la página de inicio y explorar el catálogo con filtros por nombre, modalidad y categoría.
- **Usuarios registrados:**
  1. Publican lo que ofrecen (préstamo o intercambio), con fotos.
  2. Solicitan publicaciones de otros; el dueño acepta o rechaza.
  3. Coordinan por **chat**, con un mapa para elegir el punto de encuentro.
  4. Ambos confirman la entrega o devolución y se **califican** mutuamente.
  5. Reciben notificaciones, ganan logros, arman su lista de deseos y pueden reportar conductas o publicaciones.
- **Administradores:** gestionan categorías, revisan reportes, ven usuarios con calificación baja y pueden **suspender o reactivar** cuentas.

La interfaz tiene modo claro y oscuro (interruptor en la barra superior).

## Cuenta de prueba (administrador)

| Correo | Contraseña |
|---|---|
| `admindemo@uc.cl` | `123` |



## Registro De IA

André Angulo

**Herramienta:** Claude (Anthropic)  

**Modelo:** Claude Sonnet 5  

**Parte de la actividad en la que se usó:** Diseño del diagrama entidad-relación e modificación al controlador del registro/autenticación de usuarios con la gema Devise, debido a la separación de privilegios para aislar privilegios y ayuda a la localización de errores puntuales a medida que se iba probando.  

**Prompt principal  :**

```text
Actúa como profesional software developer senior que tiene conocimiento en ruby, rails y bases de datos en postgresql que esta realizando una pagina de intercambios para estudiantes UC (pontificia universidad catolica), donde pueden hacer prestamos de servicios, articulos, o intercambios también (puede ser materiales de laboratiorio, apuntes, servicio como llevar a carrete x cosa, etc). Crea un diagrama entidad-relación que permite representar adecuadamente todo los aspectos minimos que debe tener la pagina. Considera los siguientes enunciados en pdf para un contexto en general. Considera tambíen las historias de usuarios presentadas en el documento que ya fueron revisadas por el product owner.  No crees cosas innecesarias. Considera tambíen la separación de privilegios de la tabla de usuarios (creando una tabla de credenciales) para mayor seguridad. Puedes tomar como en referencia los siguientes diagramas y entrega el link de alguna pagina para poder realizarlos.
```

**Evaluación de la respuesta:** Buena

**Justificación:**

El diagrama entidad-relación propuesto fue demasiado completo, pero no era perfecto y se necesitó hacer algunas modificaciones para que se ajustara a la realidad del proyecto. Se tuvo que modificar el controlador de registro/autenticación de usuarios con la gema Devise, debido a la separación de privilegios y fue realmente util.

**¿Requirió trabajo adicional?:** Si

**Trabajo adicional realizado:**
Se debio modificar las tablas propuestas en el diagrama ya que tenian inconsistencias con el proyecto.

### Reflexión final sobre el uso de IA

**¿Cómo aportó la herramienta de IA al desarrollo de esta actividad?**

Facilitó la creación de un diagrama entidad-relación inicial que sirvió como base para el diseño de la base de datos. Ayudo a mejorar la organización del proyecto tambíen y ayudo a comprender mejor la gema Devise y su funcionamiento.

**¿Cuáles fueron las principales limitaciones de la herramienta en este caso?**

La IA sigue teniendo limitaciones en cuanto a la comprensión completa del contexto del proyecto y la adaptación a cambios específicos en los requerimientos, lo que requirió intervención humana para ajustar y validar el diagrama final.

**¿Qué parte del trabajo final consideras que corresponde principalmente a tu propio aporte intelectual?**

En general todo que tiene que ver con la idea en si de las validaciones, la logica de los controladores y modelos de usuario y credenciales (aprendido en el curso de seguridad computacional) ya que me fui ayudando junto a la capsula de device del curso. Y lo que es en general, el codigo, menos la parte de modificar el controlador de registro/autenticación de usuarios con la gema Devise, debido a la separación de privilegios y ayuda a la localización de errores puntuales a medida que se iba probando.

---
Fernanda Miranda

**Herramienta:** Gemini  
**Modelo:** Gemini 2.5 Pro   
**Parte de la actividad en la que se usó:** Ideación y redacción de contenidos / Definición de producto  
**Prompt:**

```text
estoy trabajando en una pagina web de intercambios o prestamos de apuntes en la universidad, esta orientada a estudiantes de la universidad catolica. Necesito que me ayudes a redactar una propuesta de valor considerando descripcion, funcionalidad e interaccion entre los usuarios. En general, la pagina se llama IntercambiosUC y consiste en una pagina con formato tipo mercado libre, con grillas con publicaciones que haran los usuarios sobre apuntes o cosas que puedan ser útiles de prestar en el entorno universitario, la interaccion entre usuarios consiste en que uno como usuario registrado y con sesion iniciada podra publicar apuntes o lo que sea que desea intercambiar/prestar y otros usuarios registrados podran interactuar con su publicacion, si no se esta registrado solo se podra visualizar el catalogo de publicaciones y la pagina de inicio (donde saldra la propuesta de valor), los usuarios pueden darse calificaciones y enviarse mensajes para coordinar el prestamo/intercambio.

no se si me falto mencionar algo pero al menos usa eso mientras y procura que esté escrito de manera simple, amigable y que sea intuitivo, facil de entender para los visitantes de la pagina, que sea una propiesta de valor, es decir que se entienda que problema existente resolverá
```

**Evaluación de la respuesta:** Muy buena.

**Justificación:**

Organizó y sintetizó de forma clara los requerimientos funcionales y el propósito del proyecto, transformando una descripción informal en una propuesta de valor estructurada, orientada al usuario y con un tono adecuado para el público universitario.

**¿Requirió trabajo adicional?:** Sí

**Trabajo adicional realizado:** Revisar y adaptar la propuesta para integrarla en los componentes visuales de la interfaz (landing page), asegurando que los términos y secciones reflejaran fielmente el flujo y la lógica del sistema web desarrollado.

### Reflexión final sobre el uso de IA

**¿Cómo aportó la herramienta de IA al desarrollo de esta actividad?**

Facilitó la formulación y estructuración de la propuesta de valor de la plataforma, ayudando a comunicar con claridad el problema que aborda el proyecto (acceso oportuno y económico a materiales de estudio) y cómo las funcionalidades del sistema (catálogo, publicaciones, mensajería y calificaciones) resuelven esa necesidad para la comunidad universitaria.

**¿Cuáles fueron las principales limitaciones de la herramienta en este caso?**

La herramienta dependió completamente del nivel de detalle contextual que se le entregó respecto a la lógica de negocio y las restricciones de roles (usuarios registrados versus visitantes), por lo que no podía inferir por sí sola requerimientos técnicos o de diseño no explicitados en el mensaje.

**¿Qué parte del trabajo final consideras que corresponde principalmente a tu propio aporte intelectual?**

La concepción original de la plataforma, la definición de su modelo de interacción (sistema de préstamos e intercambios entre pares con roles diferenciados), el levantamiento de requerimientos y la implementación práctica tanto del diseño frontend como de la arquitectura del software.

---
Catalina Reyes

*Herramienta:* Claude  
*Modelo:* Claude Sonnet 5
*Parte de la actividad en la que se usó:*  Diseño e implementación de modelo Notificación 
*Prompt:* 

 text
Estoy haciendo un proyecto en ruby on rails. Consiste en un modelo de Usuario que envia solicitudes a travéz de un modelo Request. Cuando un usuario 1 manda una solicitud a usuario 2 quiero que le aparezca la solicitud en el perfil de usuario 2. Estaba pensando en crear un modelo Notification para eso.  ¿Como crearía ese modelo y como lo implementaría dentro de los otros modelos? Indicame únicamente lo que debería hacer con Notification


*Evaluación de la respuesta:* Buena.

*Justificación:*

Al momento de crear el modelo no estaba segura de cual era la mejor forma de realizar la conexión entre usuarios al enviar una notificación. Al preguntar me permitió visualizar una posible opción junto con una serie de pasos para lograrlo

*¿Requirió trabajo adicional?:* Sí

*Trabajo adicional realizado:* Analizar la respuesta y evaluar que sugerencias podrían ser útiles para la base del modelo. Además, se realizó la implementación de Notifications de manera independiente.

### Reflexión final sobre el uso de IA

*¿Cómo aportó la herramienta de IA al desarrollo de esta actividad?*

Ayudó a crear el modelo Notification al entregar otra manera de realizarlo, de la cual se . Además, al sugerir un orden para realizar el modelo, facilitó la organización del trabajo.

*¿Cuáles fueron las principales limitaciones de la herramienta en este caso?*

La IA a pesar de entregar soluciones que cumplían con los prompts entregados, estas no siempre eran capaces de agregarse al código existente, no correspondían a las necesidades de la plataforma o diresctamente no funcionaba.

*¿Qué parte del trabajo final consideras que corresponde principalmente a tu propio aporte intelectual?*

El flujo de la plataforma y la implementación en general. Al necesitar una plataforma con características específicas que la IA no era capaz de conocer completamente, solo se podía solicitar una estructura general que no cumplía con las necesidades establecidas.
## Referencias

Ruby on Rails. (s. f.). Comenzando con Rails. Ruby on Rails Guides. https://railsguides.es/getting_started.html

Anthropic. (s. f.). Claude [modelo de lenguaje grande]. https://claude.ai/new

YouTube. (s. f.). Capsulas Ingeniería de Software [IIC2143]. https://www.youtube.com/playlist?list=PL_MEqDaq0SZXyyDoAsgV9HUEF6w6f1l0s
