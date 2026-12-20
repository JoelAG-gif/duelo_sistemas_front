import '../../../features/temas/models/pregunta.dart';
import '../../../features/temas/models/tema.dart';

/// Datos iniciales: se insertan en Drift la primera vez que se crea la base.
const temasSeed = [
  Tema(id: 'programacion', nombre: 'Programación', icono: 'code'),
  Tema(id: 'so', nombre: 'Sistemas operativos', icono: 'memory'),
  Tema(id: 'ia', nombre: 'Inteligencia artificial', icono: 'psychology'),
  Tema(id: 'seguridad', nombre: 'Seguridad informática', icono: 'security'),
];

const preguntasSeed = [
  // Programación
  Pregunta(
    id: 1,
    temaId: 'programacion',
    texto: '¿Qué principio de POO permite que una clase herede de otra?',
    opciones: ['Encapsulamiento', 'Herencia', 'Abstracción', 'Polimorfismo'],
    respuestaCorrecta: 1,
  ),
  Pregunta(
    id: 2,
    temaId: 'programacion',
    texto: '¿Qué complejidad tiene la búsqueda binaria en un arreglo ordenado?',
    opciones: ['O(1)', 'O(n)', 'O(log n)', 'O(n²)'],
    respuestaCorrecta: 2,
  ),
  Pregunta(
    id: 3,
    temaId: 'programacion',
    texto: '¿Qué estructura de datos funciona con el principio LIFO?',
    opciones: ['Cola', 'Pila', 'Árbol', 'Grafo'],
    respuestaCorrecta: 1,
  ),
  Pregunta(
    id: 4,
    temaId: 'programacion',
    texto: 'En Dart, ¿qué palabra declara una constante en tiempo de compilación?',
    opciones: ['var', 'final', 'static', 'const'],
    respuestaCorrecta: 3,
  ),
  Pregunta(
    id: 5,
    temaId: 'programacion',
    texto: '¿Qué paradigma se basa en funciones puras e inmutabilidad?',
    opciones: ['Orientado a objetos', 'Funcional', 'Estructurado', 'Orientado a eventos'],
    respuestaCorrecta: 1,
  ),

  // Sistemas operativos
  Pregunta(
    id: 6,
    temaId: 'so',
    texto: '¿Qué componente del SO gestiona directamente el hardware y la memoria?',
    opciones: ['Shell', 'Kernel', 'Compilador', 'Firewall'],
    respuestaCorrecta: 1,
  ),
  Pregunta(
    id: 7,
    temaId: 'so',
    texto: '¿Qué comparten los hilos de un mismo proceso?',
    opciones: ['Su espacio de memoria', 'Su contador de programa', 'Su pila', 'Sus registros'],
    respuestaCorrecta: 0,
  ),
  Pregunta(
    id: 8,
    temaId: 'so',
    texto: '¿Qué algoritmo de planificación asigna un quantum de tiempo por turnos?',
    opciones: ['FCFS', 'SJF', 'Prioridades', 'Round Robin'],
    respuestaCorrecta: 3,
  ),
  Pregunta(
    id: 9,
    temaId: 'so',
    texto: '¿Qué es un interbloqueo (deadlock)?',
    opciones: [
      'Un proceso que termina antes de tiempo',
      'Procesos que esperan indefinidamente recursos que se retienen entre sí',
      'Un disco que se llena',
      'Un proceso que usa demasiada CPU',
    ],
    respuestaCorrecta: 1,
  ),
  Pregunta(
    id: 10,
    temaId: 'so',
    texto: '¿Para qué sirve la memoria virtual?',
    opciones: [
      'Acelerar el procesador',
      'Cifrar archivos del disco',
      'Ejecutar programas más grandes que la RAM usando el disco',
      'Conectar dispositivos externos',
    ],
    respuestaCorrecta: 2,
  ),

  // Inteligencia artificial
  Pregunta(
    id: 11,
    temaId: 'ia',
    texto: '¿Qué tipo de aprendizaje usa datos etiquetados?',
    opciones: ['No supervisado', 'Supervisado', 'Por refuerzo', 'Generativo'],
    respuestaCorrecta: 1,
  ),
  Pregunta(
    id: 12,
    temaId: 'ia',
    texto: '¿Qué es una red neuronal artificial?',
    opciones: [
      'Un modelo inspirado en neuronas que aprende patrones de los datos',
      'Una base de datos distribuida',
      'Un protocolo de comunicación',
      'Un lenguaje de programación',
    ],
    respuestaCorrecta: 0,
  ),
  Pregunta(
    id: 13,
    temaId: 'ia',
    texto: '¿Qué es el sobreajuste (overfitting)?',
    opciones: [
      'Que el modelo entrena demasiado rápido',
      'Que faltan datos de prueba',
      'Que el modelo memoriza el entrenamiento y generaliza mal',
      'Que el modelo usa muy poca memoria',
    ],
    respuestaCorrecta: 2,
  ),
  Pregunta(
    id: 14,
    temaId: 'ia',
    texto: '¿Qué resuelve el procesamiento de lenguaje natural (PLN)?',
    opciones: [
      'Comprimir imágenes',
      'Optimizar consultas SQL',
      'Cifrar mensajes',
      'Entender y generar lenguaje humano',
    ],
    respuestaCorrecta: 3,
  ),
  Pregunta(
    id: 15,
    temaId: 'ia',
    texto: '¿Qué técnica agrupa datos similares sin etiquetas previas?',
    opciones: ['Clasificación', 'Regresión', 'Clustering', 'Backpropagation'],
    respuestaCorrecta: 2,
  ),

  // Seguridad informática
  Pregunta(
    id: 16,
    temaId: 'seguridad',
    texto: '¿Qué ataque inserta código SQL malicioso en un campo de entrada?',
    opciones: ['XSS', 'Inyección SQL', 'Phishing', 'DDoS'],
    respuestaCorrecta: 1,
  ),
  Pregunta(
    id: 17,
    temaId: 'seguridad',
    texto: '¿Qué tres propiedades forman la tríada CIA de la seguridad?',
    opciones: [
      'Control, Identidad, Acceso',
      'Cifrado, Inspección, Autenticación',
      'Copia, Instalación, Actualización',
      'Confidencialidad, Integridad, Disponibilidad',
    ],
    respuestaCorrecta: 3,
  ),
  Pregunta(
    id: 18,
    temaId: 'seguridad',
    texto: '¿Qué es el phishing?',
    opciones: [
      'Suplantar a una entidad confiable para robar datos',
      'Saturar un servidor con tráfico',
      'Cifrar archivos y pedir rescate',
      'Instalar un programa sin permiso',
    ],
    respuestaCorrecta: 0,
  ),
  Pregunta(
    id: 19,
    temaId: 'seguridad',
    texto: '¿Qué función cumple un firewall?',
    opciones: [
      'Acelerar la conexión a internet',
      'Respaldar los archivos',
      'Filtrar el tráfico de red según reglas',
      'Descifrar contraseñas',
    ],
    respuestaCorrecta: 2,
  ),
  Pregunta(
    id: 20,
    temaId: 'seguridad',
    texto: '¿Qué caracteriza a la autenticación multifactor?',
    opciones: [
      'Usa una contraseña muy larga',
      'Cambia la contraseña cada día',
      'Solo funciona con huella digital',
      'Pide dos o más pruebas de identidad distintas',
    ],
    respuestaCorrecta: 3,
  ),
];
