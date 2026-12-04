# language: es
# Proyecto: FraudShield AI
# Debate semanal: pruebas de aceptación en pseudocódigo BDD (Gherkin)
# Épicas funcionales seleccionadas: EP-01 y EP-02
# Historias no funcionales seleccionadas: RNF-01, RNF-02, RNF-03 y RNF-04
# Integrantes participantes: [COMPLETAR CON LOS NOMBRES REALES DEL EQUIPO]

Característica: Validación de funcionalidades y requisitos de calidad de FraudShield AI
  Como equipo del proyecto FraudShield AI
  Queremos verificar las historias de usuario seleccionadas
  Para comprobar sus criterios de aceptación mediante escenarios observables

  # EP-01: Análisis de contenido sospechoso

  @Funcional @EP01 @HU01
  Escenario: HU01.1 - Análisis exitoso del mensaje
    Dado que el estudiante se encuentra en la pantalla de análisis de mensajes
    Cuando pega o escribe un mensaje sospechoso
    Y presiona el botón "Analizar"
    Entonces el sistema muestra el resultado del análisis

  @Funcional @EP01 @HU01
  Escenario: HU01.2 - Campo de texto vacío
    Dado que el estudiante se encuentra en la pantalla de análisis de mensajes
    Cuando deja el campo de texto vacío
    Y presiona el botón "Analizar"
    Entonces el sistema muestra un mensaje indicando que debe ingresar un texto
    
     Ejemplos:
    | mensaje                         | accion   | resultado_esperado           |
    | Ganaste una beca, envía tu DNI  | Analizar | Riesgo alto: posible fraude  |
    | Mañana tenemos clases           | Analizar | Riesgo bajo                  |
    |                                | Analizar | Error: debe ingresar un texto |

  @Funcional @EP01 @HU02
  Escenario: HU02.1 - Enlace válido
    Dado que el estudiante se encuentra en la pantalla de análisis de enlaces
    Cuando ingresa una URL con formato válido
    Y presiona el botón "Analizar"
    Entonces el sistema muestra el nivel de riesgo sin abrir el enlace en el dispositivo

  @Funcional @EP01 @HU02
  Escenario: HU02.2 - Enlace con formato inválido
    Dado que el estudiante se encuentra en la pantalla de análisis de enlaces
    Cuando ingresa un texto que no es una URL válida
    Y presiona el botón "Analizar"
    Entonces el sistema le indica que corrija el formato del enlace

      Ejemplos:
    | enlace                      | accion   | resultado_esperado             |
    | https://beca-falsa.example  | Analizar | Nivel de riesgo alto           |
    | https://universidad.example | Analizar | Nivel de riesgo bajo           |
    | beca123                     | Analizar | Error: formato inválido        |
    |                             | Analizar | Error: debe ingresar un enlace |

  @Funcional @EP01 @HU03
  Escenario: HU03.1 - Imagen compatible
    Dado que el estudiante se encuentra en la pantalla de análisis de capturas
    Cuando selecciona una imagen compatible
    Y presiona el botón "Subir y analizar"
    Entonces el sistema extrae el texto de la imagen y muestra el resultado del análisis

  @Funcional @EP01 @HU03
  Escenario: HU03.2 - Archivo no compatible
    Dado que el estudiante se encuentra en la pantalla de análisis de capturas
    Cuando selecciona un archivo de formato no compatible
    Y presiona el botón "Subir y analizar"
    Entonces el sistema rechaza el archivo y muestra un mensaje de error
    
      Ejemplos:
    | archivo      | accion           | resultado_esperado        |
    | mensaje.jpg  | Subir y analizar | Texto extraído y análisis |
    | correo.png   | Subir y analizar | Texto extraído y análisis |
    | captura.jpeg | Subir y analizar | Texto extraído y análisis |
    | archivo.pdf  | Subir y analizar | Error: formato inválido   |

  # EP-02: Comprensión y clasificación del riesgo

  @Funcional @EP02 @HU04
  Escenario: HU04.1 - Contenido de riesgo alto
    Dado que el estudiante envió un contenido con señales claras de fraude
    Cuando abre el resultado del análisis
    Entonces el sistema muestra al inicio un indicador de riesgo alto en color rojo
    
      Ejemplos:
    | contenido                   | nivel | color |
    | Solicitud falsa de DNI      | Alto  | Rojo  |
    | Recordatorio de clases      | Bajo  | Verde |

  @Funcional @EP02 @HU04
  Escenario: HU04.2 - Contenido de riesgo bajo
    Dado que el estudiante envió un contenido sin señales de fraude
    Cuando abre el resultado del análisis
    Entonces el sistema muestra al inicio un indicador de riesgo bajo en color verde

  @Funcional @EP02 @HU05
  Escenario: HU05.1 - Contenido con señales de fraude
    Dado que el estudiante analizó un contenido con señales de fraude
    Cuando abre el resultado
    Y presiona la sección "Señales detectadas"
    Entonces el sistema lista las señales y resalta las partes del contenido que las originan


  @Funcional @EP02 @HU05
  Escenario: HU05.2 - Contenido sin señales de fraude
    Dado que el estudiante analizó un contenido sin señales de fraude
    Cuando abre el resultado
    Entonces el sistema indica que no se detectaron señales relevantes
    
        Ejemplos:
    | mensaje                     | resultado_esperado            |
    | Envía tu contraseña         | Solicitud de datos sensibles  |
    | Paga ahora o pierde tu beca | Presión y sentido de urgencia |
    | Mañana tenemos clases       | Sin señales relevantes        |

  @Funcional @EP02 @HU06
  Escenario: HU06.1 - Explicación de riesgo detectado
    Dado que el sistema detectó un riesgo en el contenido analizado
    Cuando el estudiante presiona la opción "Ver explicación"
    Entonces el sistema muestra un texto en lenguaje claro de máximo 150 palabras
    Y la explicación está vinculada a las señales detectadas

  @Funcional @EP02 @HU06
  Escenario: HU06.2 - Explicación sin riesgo detectado
    Dado que el sistema no detectó riesgo en el contenido analizado
    Cuando el estudiante presiona la opción "Ver explicación"
    Entonces el sistema indica por qué el contenido parece seguro
    Y recomienda mantener la precaución

      Ejemplos:
    | nivel | explicacion                           |
    | Alto  | El mensaje solicita datos sensibles   |
    | Bajo  | No se identificaron señales de fraude |

  @Funcional @EP02 @HU07
  Escenario: HU07.1 - Fraude clasificado
    Dado que el contenido analizado fue identificado como riesgoso
    Cuando el estudiante abre el resultado del análisis "<contenido>"
    Entonces el sistema muestra la categoría "<categoria>"

      Ejemplos:
    | contenido                     | categoria           |
    | Solicitud de contraseña       | Phishing            |
    | Identidad institucional falsa | Suplantación        |
    | Oferta de una beca falsa      | Fraude de becas     |
    | Fraude desconocido            | Otro tipo de fraude |

  @Funcional @EP02 @HU07
  Escenario: HU07.2 - Fraude no clasificable
    Dado que el contenido analizado es riesgoso pero no coincide con una categoría conocida
    Cuando el estudiante abre el resultado del análisis
    Entonces el sistema lo muestra como "Otro tipo de fraude"
    Y presenta las señales detectadas

  # EP-07: Calidad y confianza (cuatro historias no funcionales)

  @NoFuncional @RNF01
  Escenario: RNF01.1 - Conexión estable
    Dado que el estudiante tiene conexión 4G
    Y se ejecuta una muestra de solicitudes de análisis en esas condiciones
    Cuando se mide el tiempo transcurrido desde que presiona "Analizar" hasta recibir el resultado
    Entonces el resultado se muestra en menos de 5 segundos en al menos el 90% de los casos

  @NoFuncional @RNF01
  Escenario: RNF01.2 - Conexión deficiente
    Dado que el estudiante tiene una conexión lenta o inestable
    Cuando presiona el botón "Analizar"
    Entonces el sistema muestra un indicador de progreso
    Y ofrece el botón "Reintentar" si se supera el tiempo de espera

  @NoFuncional @RNF02
  Escenario: RNF02.1 - Primer análisis
    Dado que el estudiante abre la aplicación por primera vez
    Cuando realiza su primer análisis
    Entonces lo completa en un máximo de 3 pasos
    Y no necesita ayuda externa

  @NoFuncional @RNF02
  Escenario: RNF02.2 - Ayuda en pantalla
    Dado que el estudiante no sabe cómo continuar
    Cuando presiona el botón "Ayuda"
    Entonces el sistema muestra una guía breve de uso

  @NoFuncional @RNF03
  Escenario: RNF03.1 - Cifrado de datos
    Dado que el estudiante envía contenido o credenciales a la aplicación
    Cuando los datos viajan o se almacenan
    Entonces el sistema los cifra en tránsito mediante TLS
    Y cifra los datos almacenados en reposo
    Y guarda las contraseñas mediante hash

  @NoFuncional @RNF03
  Escenario: RNF03.2 - Sesión inactiva
    Dado que el estudiante deja su sesión inactiva
    Cuando se cumple el tiempo límite establecido
    Entonces el sistema cierra la sesión automáticamente

  @NoFuncional @RNF04
  Escenario: RNF04.1 - Consentimiento
    Dado que el estudiante se registra en la aplicación
    Cuando acepta los términos y condiciones
    Y presiona el botón "Registrarme"
    Entonces el sistema registra su consentimiento

  @NoFuncional @RNF04
  Escenario: RNF04.2 - Eliminación de datos
    Dado que el estudiante solicita eliminar sus datos
    Cuando presiona el botón "Confirmar eliminación"
    Entonces el sistema los borra de forma definitiva
