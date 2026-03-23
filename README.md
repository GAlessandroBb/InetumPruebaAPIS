Karate API Automation - POC

Este proyecto es un POC de automatización de APIs usando Karate. La idea es validar endpoints básicos (GET, POST, PUT, DELETE) y dejar una base simple pero escalable para pruebas.

- Prerrequisitos

Antes de ejecutar el proyecto necesitas tener instalado:

IDE: IntelliJ IDEA (recomendado)

JDK (Java Development Kit)
https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html

Una vez instalado:

Configurar variable de entorno:

JAVA_HOME = ruta donde instalaste el JDK

Agregar al PATH:

%JAVA_HOME%\bin

Maven
https://maven.apache.org/download.cgi

Pasos:

Descargar y descomprimir (ej: C:/workspace)

Crear variable de entorno:

MAVEN_HOME = ruta donde descomprimiste Maven

Agregar al PATH:

%MAVEN_HOME%\bin

Plugin:
Cucumber for Java (desde IntelliJ)



- Creación del proyecto (referencia)

Para generar un proyecto base de Karate:

mvn archetype:generate -DarchetypeGroupId=io.karatelabs -DarchetypeArtifactId=karate-archetype -DarchetypeVersion=1.5.0 -DgroupId=com.gbconsultant -DartifactId=karate-poc

- Ejecución de pruebas

Para ejecutar todos los tests: mvn clean test

Esto va a correr todos los runners y generar reportes automáticamente en:

target/karate-reports/karate-summary.html


- Estructura del proyecto
*.feature → donde están los escenarios de prueba
*Runner.java → clases que ejecutan los tests
utils.js → helpers para generación de datos



- Notas
Se usa Background para definir configuración común (como la URL base)
Los escenarios están separados por tipo (positivos / negativos)
Se pueden reutilizar datos usando helpers (utils.js)
Se evita duplicar lógica usando call y callonce cuando aplica


Y listo, con eso deberías poder levantar y correr todo sin problema.
