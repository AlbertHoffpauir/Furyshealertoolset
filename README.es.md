![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

[English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | **Español** | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Sitio web:** guías, vídeos y novedades. [toolset.furyous.me](https://toolset.furyous.me/addons/healer.html) (en inglés)

*Traducción automática del README en inglés. Si hay diferencias, vale el original en inglés. El addon muestra sus textos en el idioma de tu cliente del juego.*

**Aviso sobre IA:** El código de este addon se escribió con la ayuda de IA, a partir de mis diseños e indicaciones. Pruebo cada versión en el juego, en mis propios gremios, antes de publicarla, y me encargo de mantenerlo.

**Lo que te necesita, lo que mantienes, a quién le faltan tus ventajas, qué habilidad toca, y cómo fueron tus combates. En un solo lugar.**

> **Prueba beta.** Este addon aún está en desarrollo. Necesita opiniones reales de sanadores para afinarse. Si algo está mal, falta o te estorba, dímelo en los [comentarios](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Curar en ESO es vigilar muchas cosas a la vez, y las herramientas para ello están repartidas por muchos sitios. Este addon ayuda a un sanador en tres momentos.

- **Antes del combate**: la Revisión de la configuración muestra lo que tus barras, pasivas y equipo dan al grupo, y si estás listo.
- **Durante el combate**: unos pocos cuadros pequeños que puedes mover, para lo que vigila un sanador: lo que te necesita ahora, lo que mantienes, quién tiene tus ventajas y a quién le faltan, y una barra de rotación que muestra cuál de tus propias habilidades toca.
- **Después del combate**: tus últimos combates con una revisión de muertes y lo que hay que corregir, y un examen de sanador de 10 minutos con una tarjeta de cualificación que puedes compartir.

Está hecho para sanadores que empiezan, y sigue ayudando a medida que pasas a mazmorras y pruebas.

Todo empieza desactivado. Nada aparece hasta que lo activas, y una sola ventana, Battle HUD, configura cada cuadro.

**Tutorial en vídeo:** mira cómo funciona todo en mi vídeo. [Verlo en YouTube](https://youtube.com/live/a_ZwAepCIMI) (en inglés).

![La pestaña Resumen de la ventana del Healer Toolset](docs/images/overview.png)

## Lo que necesitas

Necesitas estas bibliotecas gratuitas. En Minion, busca cada una e instálala.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (versión 43 o posterior). Crea la página de ajustes.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.30.10 o posterior). Contiene lo que comparten todos los addons de Fury: el aspecto, las ventanas de ajustes, Battle HUD, los cuadros, la barra de rotación y el lector de combate.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 o posterior), de votan, Sharlikran y Dack. LibFury la necesita.

Opcional: LibGroupBroadcast, solo si quieres compartir tus números de combate con tu grupo. En Minion, busca LibGroupBroadcast.

El addon está hecho para teclado y ratón. No está hecho ni probado para el modo mando.

## Tus primeros cinco minutos

1. Instala el addon y las bibliotecas, y luego inicia el juego.
2. Escribe `/fheal` en el chat y pulsa Intro. Se abre la ventana de Healer Toolset. También puedes hacer clic en el icono de Healer Toolset en el Command Center. La primera vez, primero sale una nota corta sobre la prueba beta, y luego la guía **Empieza aquí** se abre encima. Síguela. Cada paso tiene los interruptores reales.
3. En **¿Dónde sanas?**, elige **Primeros pasos**, **Mazmorras** o **Pruebas**. Ves la lista de cuadros que encajan, y se activan cuando dices que sí.
4. Haz clic en **Abrir Battle HUD**. Arrastra cada cuadro en la imagen de tu pantalla adonde te guste y luego cierra la ventana.
5. En **Barra de rotación**, abre **Mis habilidades** y comprueba para qué sirve cada una de tus habilidades. Haz clic en **Vista previa** para ver la barra en marcha.
6. Ve a curar algo.

## La guía Empieza aquí

Empieza aquí es una guía corta con los interruptores reales del addon. Lo que ajustas en la guía queda ajustado de verdad. Tiene 7 pasos y lleva unos minutos.

- Se abre solo la primera vez que abres la ventana del Healer Toolset.
- **Atrás**, **Siguiente** y **Saltar** están abajo. **Saltar** termina la guía para siempre. La X o Esc la cierra por ahora, y la próxima vez sigue en el mismo paso. Haz clic en un punto para ir a cualquier paso.
- Nada se activa a tus espaldas. Un kit inicial te muestra su lista y pregunta primero, y nunca desactiva nada.
- El primer y el último paso tienen un botón para el vídeo de introducción.
- El último paso muestra qué está activado y qué no.
- ¿La quieres otra vez? Haz clic en **Empieza aquí** en la parte superior de la ventana, o escribe `/fheal start`.

Los 7 pasos:

1. **Te damos la bienvenida a Fury's Healer Toolset**: para qué sirve el toolset, y qué es un cuadro: un pequeño panel en tu pantalla que muestra una sola cosa.
2. **¿Dónde sanas?**: elige **Primeros pasos**, **Mazmorras** o **Pruebas**. La elección es un kit inicial: lista los cuadros que encajan y los activa cuando dices que sí. **Abrir Battle HUD** también está aquí.
3. **Barra de rotación**: qué es la barra de rotación, y el camino a **Mis habilidades**, donde la configuras.
4. **Repasa tus combates**: los interruptores que guardan tus combates, para abrirlos más tarde.
5. **Compartir con tu grupo**: un interruptor, **Compartir mis números de combate**, con las razones para usarlo. Sigue desactivado hasta que haces clic en él.
6. **Haz el examen de sanador**: cómo funciona el examen y dónde están tus tarjetas.
7. **Todo listo**: lo que activaste, y los botones para la ventana, la página sobre lo que hace cada parte y los ajustes.

**Los tres kits iniciales.** Cada uno tiene todo lo del kit anterior.

- **Primeros pasos**: alertas, lo que mantienes, recursos y cuerno, y tus combates guardados, con la revisión de muertes.
- **Mazmorras**: además, ventajas del grupo, desventajas en enemigos, tu ritmo de lanzamiento y la Caja de combate.
- **Pruebas**: además, temporizadores de conjunto y tus propios seguimientos.

Puedes volver a elegir un kit más tarde en Battle HUD, en **Kit inicial**.

## La ventana del Healer Toolset

Escribe `/fheal`. Funciona enseguida, sin nada activado. Seis pestañas. Nada en ellas te dice qué habilidad, conjunto o estrella de campeón usar: muestran lo que hace tu propia configuración, y cómo llegar ahí lo decides tú.

- **Resumen**: tu rol y estadísticas, lo que dan tus barras, pasivas de clase y equipo, qué partes están activadas, tu último combate y tu última tarjeta de sanador. **Abrir Battle HUD** está aquí.
- **Revisión de la configuración**: los tipos de curación en tus barras (instantánea, en el tiempo, en el suelo, escudo de daño, varios jugadores, un solo objetivo), lo que tu configuración da al grupo, las ventajas de tu cuadro Ventajas de grupo que nada tuyo da, tus números, lo que tus estrellas de campeón equipadas hacen por las curaciones de tus barras (comprobado y mostrado, nunca recomendado, como en Tank Toolset), si estás listo (comida, Mundus, equipo, carga del arma, ranuras vacías, puntos sin gastar), y las bonificaciones de conjunto o efectos que solo funcionan desde una barra. **Consultar** (juego en inglés): haz clic en una habilidad equipada o un conjunto puesto para abrir su página en ESO-Skillbook o ESO-Sets, después de que el juego pregunte. **Copiar como texto** para pedir consejo.
- **Tu equipo** (en Revisión de la configuración), solo en términos generales: cuántas piezas aún pueden mejorarse a oro, están por debajo de tu nivel, o no tienen encantamiento o rasgo. Nunca nombra un conjunto.
- **Combates**: tus combates guardados, elegidos de una lista. Arriba, un **gráfico de curación**: una barra por cada 5 segundos de curación bruta, las caídas por debajo de la mitad de tu media en dorado, las muertes como líneas rojas. Señala una barra para ver su momento y la habilidad que más curó.
- **Examen**: el examen de sanador: lo que necesita, los niveles, tu último resultado, **Empezar el examen** y **Mis tarjetas**.
- **Rastreadores**: tus propios rastreadores, elegidos entre los efectos que el juego mostró en tu último combate: en ti, en el grupo o en el enemigo. Sin ids que escribir. Marca un efecto para seguirlo (hasta 12); cada rastreador puede mostrarse solo cuando falta, contar solo los tuyos, reproducir un sonido cuando cae, o mostrarse solo en combate. Cada rastreador también puede tener un **activador**, una habilidad de tus barras o un efecto tuyo de tu último combate (para pasivas), con sus propios segundos restantes. Se muestran en el cuadro **Tus rastreadores** (segundos restantes, en dorado por debajo de 3 segundos, una x roja cuando falta, cuántos miembros del grupo tienen un efecto de grupo), y la pestaña Combates lista el tiempo activo de cada uno.
- **Aprender**: en qué coinciden las guías de curación (los resultados, con dónde los muestra el addon), el camino de Primeros pasos a Pruebas y breves tarjetas de Por qué detrás de los números.

**Empieza aquí** y el engranaje de los ajustes están en la parte de arriba de la ventana.

![La pestaña Revisión de la configuración](docs/images/setup-check.png)

![La pestaña Aprender](docs/images/learn.png)

**Comparar equipo**, en la pestaña Revisión de la configuración, guarda tus números y luego muestra qué subió o bajó al cambiar de equipo.

## Los cuadros

Un cuadro es un pequeño panel en tu pantalla que muestra una sola cosa. Cada cuadro está desactivado hasta que lo activas. Los mismos 15 cuadros están en Fury's Tank, Healer y DPS Toolset, y todos funcionan en cualquier rol, también cuando solo tienes uno de los tres.

**Battle HUD** es el único lugar donde los configuras. Haz clic en **Abrir Battle HUD** en la pestaña Resumen, o escribe `/fheal hud`.

- **A la izquierda**, los cuadros, ordenados por aquello para lo que sirven. Junto a cada cuadro hay un icono por cada rol del que tienes un toolset. Un icono encendido significa que el cuadro está activado en ese rol. Haz clic en él para activar o desactivar el cuadro ahí.
- **En el centro**, una pequeña imagen de tu pantalla con los cuadros activados. Arrastra un cuadro en la imagen y se mueve en tu pantalla.
- **A la derecha**, la ficha del cuadro en el que hiciste clic: las líneas que puede mostrar, cada una con los mismos iconos de rol, su tamaño, y **Más opciones** para sonidos, colores y cuándo aparece.
- **Arriba**: **Kit inicial** activa los cuadros que encajan con donde juegas, después de mostrarte la lista. **Reglas para todas las cajas** fija una vez, para todos los cuadros, cuándo aparecen y qué aspecto tienen. **Buscar una caja o una línea** acepta una palabra, como cuerno o provocación.

**Te dice qué hacer ahora.** Mira estos durante el combate.

- **Alertas**: líneas cortas que aparecen cuando algo te necesita y se van solas: poca salud, un miembro del grupo muerto, una ventaja a punto de caer, un efecto que falta, habilidad máxima lista, recursos casi vacíos, poción lista, golpes fuertes sobre ti o tu grupo, un objetivo que nadie ha provocado, tu provocación a punto de acabarse, algo que purificar, quién está fuera del alcance de tus curas, tu remate, una ventana de burst, y un jefe que perdió Brecha mayor. Una alerta puede llegarte de tres formas, y cada forma es un cuadro propio: la lista **Alertas**, el **Aviso de combate** y el **Aviso de objetivo**.
- **Aviso de combate**: una palabra grande en el centro de la pantalla: los consejos de combate del propio juego (bloquear, esquivar, interrumpir, liberarse) o cualquiera de las alertas. Los consejos necesitan el ajuste del juego: Ajustes > Combate > **Consejos de combate activos** en **Siempre**.
- **Aviso de objetivo**: un icono junto a la retícula mientras se cumpla una de las alertas que elijas. Para un tanque, es un enemigo que nadie ha provocado. Un enemigo provocado por otro tanque no muestra nada.
- **Barra de rotación**: tus propias habilidades en una barra que se desliza con el tiempo: lo que lanzaste, lo que toca ahora con su tecla, y lo que viene después. Tiene su propia sección más abajo.
- **A quién le faltan tus ventajas**: una fila por cada ventaja que das al grupo, con los nombres de los miembros del grupo que no la tienen ahora mismo. Lee tus habilidades, habilidades máximas, conjuntos y pasivas de clase, así que no hay nada que configurar. Una ventaja de otra persona también cuenta: ese jugador la tiene. Solo aparece en grupo, para los jugadores vivos dentro del alcance de tus curas. **Solo ventajas que le faltan a alguien** oculta una ventaja mientras todos la tienen.

**Temporizadores a vigilar.** Lo que está activo y lo que se acabó.

- **Lo que mantienes**: una fila para todo lo que dura en tus barras, con los segundos restantes. Curaciones en el tiempo, ventajas de grupo, desventajas en el jefe, efectos de conjunto, las sinergias que das y las que tomas, y cuatro rastreadores de sobrecuración (Ink-Scribe's Verve, Spell Power Cure, Maligalig's Maelstrom, Enlivening Overflow).
- **Desventajas en enemigos**: el jefe y tu objetivo actual, con los segundos restantes de cada desventaja Major y Minor y de las tuyas. Un «caído» rojo es una desventaja tuya que no está puesta. El juego oculta algunos efectos que aplican otros jugadores, así que algunas filas pueden mostrar solo los tuyos.
- **Ventajas de grupo**: una fila por miembro del grupo, una columna por ventaja. Un número verde es tuyo, azul de otra persona, una x roja falta, un - gris está fuera de tu alcance de curación. **Solo a quien le falta algo** oculta a todos los que están cubiertos.
- **Temporizadores de conjunto**: una línea por cada conjunto que llevas cuya bonificación tiene tiempo de recarga: listo, o los segundos hasta que pueda activarse de nuevo. Fuera del juego en inglés no se puede leer el tiempo de recarga, así que la línea muestra cuánto hace que se activó el conjunto.
- **Lista de provocaciones**: una fila por enemigo con el tiempo restante de su provocación, el contador de provocaciones y la inmunidad. Parpadea en rojo cuando pierdes tu provocación y en naranja cuando tu provocación no surtió efecto. También puede parpadear en azul cuando otro tanque se quedó con el enemigo, mostrar las provocaciones de otros tanques, cuántos enemigos tomaría ahora una provocación de área, y reproducir un sonido cuando a una provocación le quedan 5 segundos.
- **Tus rastreadores**: los efectos que elegiste en la pestaña Rastreadores, con los segundos restantes.

**Tus números.** Para un vistazo rápido, en el combate y después.

- **Caja de combate**: tus números del combate en el que estás. Para un tanque: duración del combate, tiempo con provocación y con bloqueo, daño recibido, golpe más fuerte, curación recibida, escudos, golpes bloqueados, bloqueos fallados, tu media de salud, aguante y magia, **Solo con la base** (el daño solo con tus resistencias), y Brecha, Vulnerabilidad menor y Desequilibrio en tu objetivo. Para un sanador: curación por segundo, la misma con sobrecuración, la parte de sobrecuración y las muertes del grupo. Para un DPS: DPS, DPS al jefe, la parte de tu daño que fue a jefes, golpes críticos y tu golpe más fuerte.
- **Medidor**: tus propios números ahora mismo. Para un tanque: tus resistencias frente al límite, salud máxima, resistencia crítica, mitigación y coste del bloqueo, cuánto de un golpe detienes y en qué se queda un golpe de 100 000. Para un DPS: penetración, también frente a la armadura de tu objetivo, probabilidad de crítico, daño crítico frente al límite, y daño de arma o de hechizo. Para un sanador: curación realizada, curación crítica y curación recibida. La regeneración y los costes de una voltereta y de liberarse están ahí para todos. Verde es en el límite; amarillo y rojo son puntos desperdiciados.
- **Recursos y cuerno**: tu salud, magia, aguante y habilidad máxima, cuánto falta para que tu habilidad máxima esté lista, cuándo puedes beber tu poción, si tu Cuerno de guerra está listo, y Fuerza mayor sobre ti.
- **Ritmo**: habilidades por minuto, cuántas tuvieron un ataque ligero antes, y la parte del tiempo que estuviste lanzando, cada una con su objetivo. Un golpe de escudo no cuenta como ataque ligero ni pesado. También puede mostrarse dentro de la Caja de combate en lugar de en un cuadro propio.

**Elige lo que muestra un cuadro.** En la ficha de un cuadro, cada línea tiene un icono por cada rol. Las líneas hechas para tu rol van primero, luego las de los otros roles. Así un sanador que también hace daño puede poner el DPS en la Caja de combate, y un DPS que aguanta adds puede tener la lista de provocaciones.

**Cuándo aparece un cuadro.** **Reglas para todas las cajas** tiene las mismas opciones para todos: **Solo en combate**, **Seguir mi rol de grupo**, y **Después de un combate**: ocultar al momento, quedarse de 1 a 10 minutos, o quedarse hasta que lo cierres con la pequeña X de encima (o `/fheal close`). Un cuadro que deba ser distinto tiene sus propios interruptores en **Más opciones**.

**Mover y cambiar el tamaño.** Arrastra un cuadro en la imagen de Battle HUD. O haz clic en **Mover mis cuadros** (o escribe `/fheal move`), arrastra un cuadro en la pantalla real y arrastra su esquina para cambiarle el tamaño. Haz clic en **Hecho** o pulsa Esc. **Restablecer posiciones** los devuelve todos a su sitio.

**Contorno del color de tu rol.** Un brillo suave alrededor de tus cuadros: azul para Tanque, verde para Sanador, rojo para DPS. Puedes cambiar cada color. Está desactivado hasta que lo actives.

## La barra de rotación

La barra de rotación es una ayuda para la rotación. Muestra tus propias habilidades en una barra que se desliza con el tiempo: lo que acabas de lanzar, lo que toca ahora con su tecla, y lo que viene después. Le dices una vez, en **Mis habilidades**, para qué sirve cada habilidad, y ella calcula el orden a partir de tus temporizadores.

Nunca elige una habilidad ni un conjunto por ti. Trabaja con lo que hay en tus barras, en cualquier rol.

**Lo que ves**

- Una línea representa el ahora. A la izquierda de la línea está lo que lanzaste. En la línea está la habilidad que toca, con su tecla encima. A la derecha de la línea está lo que viene después.
- **CAMBIO** es una casilla propia: cambia de barra y luego pulsa la habilidad que va detrás.
- **Un ratón pequeño** en el borde delantero de una habilidad es la marca del ataque ligero. Cuando llega a la línea: ataque ligero y luego la tecla de la habilidad. Una **X** en el pasado marca una habilidad que no tuvo un ataque ligero antes.
- **ATAQUE** aparece cuando tienes muy poca magia o aguante para una habilidad.
- Un escudo cubre lo que viene después mientras el enemigo no puede recibir daño. Tus temporizadores siguen corriendo, y ningún tiempo cuenta como perdido.
- Puedes añadir las palabras (la tecla y el nombre de la siguiente habilidad), una cuenta atrás fina bajo la barra, un sonido antes de cada habilidad, la sinergia que se te ofrece, y tu poción cuando puedes beberla.

**Configurarla**

1. Escribe `/fheal hud` para abrir Battle HUD. Haz clic en **Barra de rotación** y luego en el icono de tu rol. La barra está activada.
2. Haz clic en **Mis habilidades** en su ficha, o escribe `/fheal rotation`. Cada habilidad de tus barras aparece con una función. La primera propuesta sale del propio texto de la habilidad, así que la mayoría ya están bien.
3. Revisa las funciones y cambia las que estén mal con el desplegable. Las funciones se listan más abajo.
4. Haz clic en **Vista previa** y luego cierra la ventana. La barra reproduce un combate inventado de un minuto con tus habilidades y tu configuración, para que veas lo que pedirá antes de probarla.
5. Coloca la barra con **Mover mis cuadros**. Mientras la mueves, arrastra su borde izquierdo o derecho para mostrar más o menos segundos.
6. Ve a un muñeco de prácticas y síguela: ataque ligero cuando el ratón llega a la línea, y luego la tecla de la habilidad.

**Las funciones**

- **DoT a mantener**: se muestra un segundo antes de que se acabe.
- **Mejora o perjuicio**: se mantiene como un DoT, sobre ti o sobre el enemigo.
- **Habilidad repetida**: rellena los huecos. Se usa la de arriba.
- **Remate**: una vez empieza la fase de remate, solo se muestra esta. Tú fijas la salud a la que empieza, o lo dejas al texto de la habilidad.
- **Genera cargas** y **Gasta cargas**: la que genera sale hasta que tienes cargas suficientes, la que gasta cuando las tienes.
- **Habilidad máxima**: en cuanto está lista, a partir de un número de puntos de habilidad máxima que tú fijas, o no se muestra.
- **Cura con poca salud**: va antes que todo cuando tu salud está por debajo de la parte que fijas.
- **Recupera recursos**: va primero cuando tu magia o tu aguante están bajos. Solo una cura va antes.
- **Activable**: aparece mientras está apagada.
- **No sugerir nunca**: no está en la barra. Su tecla funciona siempre.

**Más en Mis habilidades**

- **Por grupo** muestra una casilla por cada función. Arrastra una habilidad a otra casilla, o delante de otra habilidad.
- **Mi apertura**: las primeras habilidades de un combate, en tu orden, una vez. Después la barra sigue con lo que toca.
- **Por mi daño** ordena las habilidades con la misma función según tu propio daño por lanzamiento, de los combates que guardaste.
- Una habilidad cuyo temporizador el juego da mal puede tener tus propios segundos.
- **Guardar mi configuración para**: todos tus personajes, este personaje, o las habilidades que hay ahora en tus barras, si usas una habilidad de dos maneras.
- Cuando cambias de habilidades, una pequeña ventana nombra las nuevas y la función que recibieron por ahora.

**Opciones que conviene conocer** (Battle HUD > Barra de rotación > Más opciones)

- **Pulsar antes (ms)**: la barra lleva una habilidad a la línea un poco antes de que puedas lanzarla. El juego guarda una pulsación que llega un poco pronto y lanza la habilidad en el momento en que puede, así que no se pierde tiempo entre dos habilidades. Un ataque ligero pulsado más de unos 0,1 segundos antes se pierde, así que 50 va bien cuando haces un ataque ligero antes de cada habilidad.
- **Renovar antes de cambiar**: antes de pedir un cambio de barra, la barra muestra primero una habilidad con temporizador de la barra en la que estás que se acaba pronto. Cambias menos veces.
- **Cuando tocan varias**: la de menos tiempo restante, los DoT primero, o las mejoras y desventajas primero.
- **Mostrar mejoras antes del combate**: fuera de un combate, la barra muestra las mejoras que no están activas.
- **Ocultar contra jugadores**: sin barra en Cyrodiil, la Ciudad Imperial y los campos de batalla.
- **Retener teclas**: tres interruptores, todos desactivados al principio. Descartan una pulsación tuya: una tecla de habilidad hasta que sale tu ataque ligero, una habilidad de suelo que acabas de colocar, o una habilidad que no toca. Dos pulsaciones rápidas lanzan la habilidad de todos modos, salvo la de suelo. Solo actúan en combate, mientras la barra se muestra, y nunca contra jugadores. Los ataques, el bloqueo, la esquiva, el cambio de barra, las sinergias, las pociones, tu habilidad máxima y tu cura funcionan siempre.

**Sacarle partido**

- Aprende primero la barra y deja **Retener teclas** desactivado. Activa un interruptor más adelante si sigues cometiendo el mismo fallo.
- Mira solo dos cosas: el ratón (ataque ligero ahora) y la tecla en la línea (púlsala después). El resto de la barra está para que puedas mirar por delante.
- No persigas la barra en un combate real. Conoce tus temporizadores, no al jefe. Cuando tengas que moverte, bloquear o esquivar, hazlo, y la barra sigue desde donde estás.
- Practica con un muñeco hasta que tus manos se sepan el orden, y luego llévala a una mazmorra.
- Una X a la izquierda de la línea es un ataque ligero que perdiste. Muchas seguidas significan que pulsas la habilidad antes de que salga el ataque ligero.
- Ayuda más mientras aprendes una rotación, y con un build que no juegas todos los días.

## Combates

Haz clic en la pestaña **Combates**, o escribe `/fheal fights`. Activa primero **Guardar combates** (ajustes de Healer Toolset > Combates, o el paso Combates de Empieza aquí). Tus últimos 10 combates, y hasta 50 más que marques con **Conservar**. Un combate viene en el mismo orden que en Tank y DPS Toolset: Qué corregir, Tus números, Lo que mantuviste, el gráfico, Muertes, Recursos, Tus habilidades y luego las partes propias del sanador. Las filas tienen columnas; señala una fila para ver la frase completa. Para cuánto tiempo estuvo algo activo, verde es el 90 % del tiempo o más, amarillo desde el 70 %, rojo por debajo. **Nombrar** da un nombre a un combate, **Publicar** pone un resumen corto en tu cuadro de chat, **Borrar** lo elimina. Lo que muestra un combate: lanzamientos por minuto, relanzamientos tempranos, curación realizada y sobrecuración, curación bruta por segundo (sobrecuración incluida), tiempo activo, bajones por debajo de la mitad de tu media, cuántas habilidades tuvieron un ataque ligero antes, tiempo en tu barra secundaria, curación por habilidad con el hueco más largo de cada una, lo que absorbieron tus escudos y a quién falló más cada escudo, tus ventajas de grupo sobre cada jugador durante el jefe, lo que mantuviste, las sinergias que diste, y tus recursos (mínimo, tiempo en seco, tiempo llenos). Cada número depende del combate: ninguno es una nota de aprobado.

**Más datos (solo informativos)**: un interruptor por línea, para quien los quiera: proporción de curaciones instantáneas, cuándo apareció cada uno de tus efectos tras el pull, Desequilibrio en el enemigo, tus encantamientos de arma en el enemigo, acumulaciones de tus desventajas acumulables, la armadura que quitan al enemigo las desventajas y encantamientos del grupo (un enemigo de instancia tiene 18 200), jugadores alcanzados por lanzamiento de tus ventajas de grupo, tu magia cuando la salud del grupo cayó rápido, habilidad máxima ganada y lanzada, los efectos de curación hecha sobre ti en tus mayores curaciones, y (en Revisión de la configuración) el número de tu Piedra de Mundus con tus piezas Divines. Nada de esto se califica ni cuenta en el examen de sanador.

**Registro de encuentros en mazmorras y pruebas** activa el registro de encuentros del juego al entrar en una mazmorra de grupo o una prueba, y lo apaga al salir, para quien sube sus registros.

El repaso de muertes muestra, para cada muerte, los últimos 5 segundos de salud de ese jugador y tus curaciones sobre él, y si estaba dentro de tu alcance de curación.

La curación hecha se muestra para que compares tus propios combates. Nunca se califica.

**Tu grupo** muestra los totales de los jugadores que comparten sus números de combate, junto a los tuyos.

**Partes de un combate** activa o desactiva cada parte, y añade las partes de los otros roles cuando su toolset está instalado. Otros interruptores: **Solo combates de jefe**, el combate más corto que se guarda, **Abrir el combate cuando termine**, y **Solo cuando mi rol de grupo es Sanador**.

Los combates y las tarjetas también recuerdan la configuración que tenías cargada en Fury's Armory Toolset, mostrada como **Configuración de Armory Toolset: <nombre>**.

## El examen de sanador

Un examen de 10 minutos con un maniquí en tu casa. Target Centurion, Robust Refabricated es el hecho para ello: un maniquí de mazmorra veterana sin ventajas. Los niveles se cuentan como la tarjeta de cualificación del Tank Toolset.

Haz clic en la pestaña **Examen**, o escribe `/fheal test`. Tienes que estar en una casa, solo (sin grupo, sin compañero fuera), con el registro de encuentros activado. Haz clic en **Empezar el examen**: el reloj arranca cuando empieza tu combate contra el muñeco.

- **Básico**: lanzamientos constantes (40 o más por minuto, 50 a 60 es el objetivo), nunca del todo agotado, y una curación en el tiempo activa el 80 % del tiempo.
- **Avanzado**: Básico, y 3 de tus ventajas, desventajas, sinergias o efectos de conjuntos activos el 50 % o más del tiempo en que podían estarlo.
- **Experto**: Básico, y 5 de ellos al 80 % o más.

**¿Terminó antes?** Pulsa **Detener el examen**, o suspende, y la pestaña del examen muestra tus resultados hasta ahí y el nivel que darían. Un examen que termina antes no da tarjeta.

Si apruebas, recibes una tarjeta de cualificación de sanador: una tarjeta dibujada con el escudo y tu nivel, tres números grandes (lanzamientos por minuto, tu cura en el tiempo, recurso más bajo), lo que mantuviste con una barra para cada cosa, la escala de niveles y un código de verificación. Está hecha para una captura de pantalla. Cualquiera con el addon puede comprobar el código (`/fheal verify CODE @account`), y hay un botón **Copiar para Discord**.

Solo cuentan las ventajas que llegan al grupo. Una ventaja que solo recibes tú no cuenta.

Tus 10 tarjetas más recientes se guardan en **Mis tarjetas**. El código detecta una tarjeta editada. La prueba real es el registro de encuentros de ese combate.

**Página 2 y Conservar.** **Página 2** en una tarjeta muestra cada línea con su marca, la curación, los relanzamientos tempranos y en qué trabajar, y luego todo lo que registró el combate del examen: lanzamientos, muertes, lo que mantuviste, cada habilidad, cada miembro del grupo y los recursos. Las tarjetas obtenidas antes de 2026.12.21.13 no tienen página 2. **Conservar** guarda una tarjeta: hasta 5 tarjetas conservadas se quedan además de las 10 más recientes. Una tarjeta también muestra el build de Armory Toolset con el que se obtuvo.

**Tus tarjetas en cada rol.** Con otro toolset de rol de Fury instalado, la pestaña Examen muestra la tarjeta más reciente de cada rol con su nivel, fecha y comando de verificación.

## Compartir con tu grupo

**Compartir mis números de combate** es un solo interruptor para todos tus toolsets de rol. Con él activado, los jugadores de tu grupo que también comparten ven tus totales de un combate, y tú ves los suyos, en la pestaña Combates, en **Tu grupo**.

- Se envía cada 5 segundos en combate y una vez al final: de un tanque, el daño recibido y cuánto aguantaron las provocaciones; de un sanador, la curación, los escudos y la sobrecuración; de un DPS, el daño y el daño a jefes.
- Solo se envían totales, y no se clasifica a nadie. No se envía nada mientras está desactivado. Está desactivado hasta que lo activas.
- Después de un wipe, el grupo puede mirar qué faltó en lugar de adivinar. Cada jugador que comparte rellena una fila más, para todos.
- Necesita la biblioteca gratuita LibGroupBroadcast. En Minion, busca LibGroupBroadcast.
- Con LibGroupCombatStats también ves la curación y el daño que los jugadores comparten desde otros addons. En Minion, busca LibGroupCombatStats.

## Igual en todos los roles

Fury's Tank, Healer y DPS Toolset tienen la misma ventana, las mismas pestañas, los mismos cuadros, la misma barra de rotación, la misma tarjeta de cualificación, los mismos nombres y las mismas cinco teclas, para que sepas dónde mirar juegues lo que juegues.

- **Un solo Battle HUD** para cada rol del que tienes un toolset. Los iconos de rol junto a cada cuadro y cada línea lo activan o desactivan en ese rol, y **Viendo** elige el rol cuya pantalla ves.
- **Una sola regla de color** para cuánto tiempo estuvo algo activo, en todas las páginas: verde desde el 90 % del tiempo, amarillo desde el 70 %, rojo por debajo.
- **Una sola tarjeta**: la tarjeta de cualificación dibujada con tu nivel, tres números grandes, la escala de niveles y el código de verificación. **Página 2** tiene los detalles. Un examen que termina antes de tiempo muestra tus resultados hasta ese momento.
- Un combate viene en el mismo orden en todas las pestañas Combates: Qué corregir, Tus números, Lo que mantuviste, el gráfico, y luego las partes de ese rol.

Con dos o más de los tres instalados:

- Cada toolset muestra sus cuadros solo mientras juegas su rol. **Seguir mi rol de grupo** lo desactiva.
- Una fila de pestañas de rol (Tanque, Sanador, DPS) está encima de la ventana y cambia entre ellos.
- `/frole` abre el toolset del rol que tienes elegido. Las demás palabras también valen: `/frole fights`, `/frole setup`, etc.
- **Todos los toolsets de rol** es la primera casilla de la página de ajustes. Muestra en un solo sitio lo que está activado en cada uno.
- **Mismas posiciones en estos roles**: un cuadro ocupa el mismo sitio y tamaño en los roles que marques. Mueve uno y se mueve en los demás.
- Cada pestaña **Combates** también muestra lo que los otros guardaron del mismo combate. Con **Partes de un combate** puedes añadir a las tuyas las partes de los otros roles, como las hojas de DPS en un sanador.
- Los rastreadores se pueden copiar de otro rol. Las tarjetas obtenidas en más de un rol comparten un código de verificación.

## Comandos y teclas

- `/fheal` abre la ventana de Healer Toolset.
- `/fheal start` abre Empieza aquí.
- `/fheal hud` abre Battle HUD: cada cuadro, para cada rol.
- `/fheal rotation` abre Mis habilidades, la configuración de la barra de rotación.
- `/fheal guide` abre una página sobre lo que hace cada parte.
- `/fheal close` guarda los cuadros que se quedan visibles tras un combate.
- `/fheal fights` abre la pestaña Combates. `/fheal test` abre la pestaña Examen. `/fheal card` muestra tu última tarjeta, `/fheal cards` lista tus tarjetas.
- `/fheal overview`, `/fheal setup`, `/fheal trackers` y `/fheal learn` abren las otras pestañas.
- `/frole` abre el toolset del rol que tienes elegido (si también está instalado Tank o DPS Toolset).
- `/fheal settings` abre los ajustes. `/fheal options` hace lo mismo.
- `/fheal move` te deja arrastrar los cuadros. Escríbelo otra vez para fijarlos.
- `/fheal verify CODE @account` comprueba la tarjeta de alguien.
- `/fheal skills` muestra lo que el addon leyó de tus barras, tus pasivas de clase y tu equipo.
- `/fheal ids` comprueba los identificadores de efectos con sus nombres en inglés (con el cliente del juego en inglés).
- `/fheal help` los lista todos.
- `/furyheal` hace lo mismo, por si otro addon usa `/fheal`.

**Teclas:** pulsa Esc, haz clic en **Controles** y luego en **Fury's Addons**. En **Fury's Healer Toolset** puedes asignar teclas a la ventana, a la página sobre lo que hace cada parte, a **Mover mis cuadros**, al examen y a apartar los cuadros después de un combate. Empiezan sin tecla.

## Bueno saber

- El juego no dice a los addons quién tomó tus sinergias, así que el resumen cuenta las sinergias que diste, no quién las tomó.
- Las habilidades, ventajas y conjuntos se leen en el idioma de tu cliente del juego. Fuera del inglés esto es nuevo: si falta una de tus habilidades en Lo que mantienes, dilo en los comentarios.
- Si tienes un addon que hace el mismo trabajo que uno de estos cuadros, desactiva uno de los dos para que no choquen.
- `/fheal settings` abre la ventana de ajustes: una fila corta por cada función. Los cuadros de tu pantalla se configuran en Battle HUD. Los ajustes también tienen **Tema** (el aspecto de Fury o el del juego) y **Mensajes del chat**.

**Personajes.** Los ajustes de Healer Toolset tienen un cuadro **Personajes**: Todos los personajes o Solo este personaje, además de Copiar a todos los personajes. Las tarjetas de sanador siguen compartidas entre todos tus personajes.

## Opcional: Fury's Command Center

Con [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) instalado, el Healer Toolset recibe allí un icono que abre su ventana, y una casilla **Antes del pull**: comida o bebida, Mundus, y huecos vacíos de habilidades y de campeón, solo mientras estás en cola o agrupado en una mazmorra o una prueba.

## Datos guardados

`SavedVariables\FurysHealerToolset_SV.lua`. Nada sale de tu PC, a menos que actives **Compartir mis números de combate**: entonces los totales de tus combates van a los jugadores de tu grupo.

## Fuentes

Ideas y datos de, de la A a la Z: Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook y [Healer's Haven](https://discord.com/channels/694302562211463289), una comunidad de sanadores cuyas guías marcan el listón de cómo se enseña a curar. Todo aquí está escrito con nuestras propias palabras y comprobado en el juego.

## Idiomas

El addon sigue a tu cliente del juego: English, Deutsch, Français, Español, Русский, 日本語 y 简体中文. Este README en cada idioma: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Licencia

Consulta [LICENSE](FurysHealerToolset/LICENSE).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
