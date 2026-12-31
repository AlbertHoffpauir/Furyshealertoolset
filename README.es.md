![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

[English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | **Español** | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Sitio web:** guías, vídeos y novedades. [toolset.furyous.me](https://toolset.furyous.me/addons/healer.html) (en inglés)

*Traducción automática del README en inglés. Si hay diferencias, vale el original en inglés. El addon muestra sus textos en el idioma de tu cliente del juego.*

**Aviso sobre IA:** El código de este addon se escribió con la ayuda de IA, a partir de mis diseños y mi dirección. Pruebo cada versión en el juego en mis propias hermandades antes de publicarla, y yo la mantengo.

**Lo que te necesita, lo que mantienes, quién tiene tus ventajas y cómo fueron tus combates. En un solo lugar.**

> **Prueba beta.** Este addon aún está en desarrollo. Necesita opiniones reales de sanadores para afinarse. Si algo está mal, falta o te estorba, dímelo en los [comentarios](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Curar en ESO significa vigilar muchas cosas a la vez, y las herramientas para ello están repartidas en muchos sitios. Este addon pone lo que vigila un sanador en unos pocos cuadros pequeños que puedes mover, guarda tus últimos combates con un repaso de muertes y tiene un examen de sanador de 10 minutos con una tarjeta que puedes compartir.

Está hecho para sanadores que empiezan, y sigue ayudando a medida que pasas a mazmorras y pruebas.

Todo empieza desactivado. No aparece nada hasta que lo activas.

**Tutorial en vídeo:** mira cómo funciona todo en mi vídeo. [Verlo en YouTube](https://youtube.com/live/a_ZwAepCIMI) (en inglés).

![La pestaña Resumen de la ventana del Healer Toolset](docs/images/overview.png)

## Lo que necesitas

Necesitas estas bibliotecas gratuitas. En Minion, busca cada una e instálala.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (versión 43 o posterior). Crea la página de ajustes.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.24.13 o más reciente). Contiene el aspecto, las ventanas emergentes y las ventanas de ajustes que comparten todos los addons de Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 o posterior), de votan, Sharlikran y Dack. LibFury la necesita.

El addon está hecho para teclado y ratón. No está hecho ni probado para el modo mando.

## Tus primeros cinco minutos

1. Instala el addon y las bibliotecas, y luego inicia el juego.
2. Escribe `/fheal` en el chat y pulsa Intro (o haz clic en el icono del Healer Toolset en el Command Center). Se abre la ventana del Healer Toolset. La primera vez sale antes una nota corta sobre la prueba beta, y luego **Empieza aquí** se abre encima de la ventana: un recorrido en su propia ventana, una parte por paso, con los interruptores reales dentro.
3. En **¿Dónde sanas?**, elige **Primeros pasos**, **Mazmorras** o **Pruebas**. No se activa nada. En los pasos siguientes, los interruptores de tu nivel llevan la marca **(recomendado)**, y tú haces clic en los que quieras.
4. En **Mantén a tu grupo en marcha**, haz clic en **Verlos y colocarlos** y arrastra cada cuadro adonde quieras. Haz clic en **Hecho** o pulsa Esc, y el recorrido vuelve.
5. Ve a curar algo.

## La guía «Empieza aquí»

Empieza aquí es una guía corta con los interruptores reales del addon. Lo que ajustas en la guía queda ajustado de verdad. Tiene 7 pasos y lleva unos 2 minutos.

- Se abre solo la primera vez que abres la ventana del Healer Toolset.
- **Atrás**, **Siguiente** y **Saltar** están abajo. **Saltar** cierra la guía para siempre, la X solo por ahora. Haz clic en un punto para ir a cualquier paso.
- Nada se activa solo. Algunos interruptores llevan la marca **(recomendado)**, pero cada uno sigue desactivado hasta que haces clic en él.
- El último paso muestra qué está activado y qué no.
- El primer paso y el último tienen un botón para el vídeo de introducción.
- ¿Quieres verlo otra vez? Haz clic en **Empieza aquí** en la parte de arriba de la ventana del Healer Toolset, o escribe `/fheal start`.

Los 7 pasos:

1. **Te damos la bienvenida a Fury's Healer Toolset**: Sanar significa mantener vivos a tus amigos y hacerlos más fuertes. Este toolset te muestra qué tal va.
2. **¿Dónde sanas?**: Elige lo que te encaja. Marca los mejores cuadros para ti con (recomendado).
3. **Mantén a tu grupo en marcha**: Estos cuadros te dicen cuándo actuar. Míralos durante el combate.
4. **Conoce tus números**: Estos cuadros son para un vistazo rápido. Muestran qué está activo y qué se acabó.
5. **Repasa tus combates**: El toolset puede guardar cada combate. Después puedes ver qué salió bien y qué no.
6. **Haz el examen de sanador**: ¿Quieres mostrar a un grupo que sabes sanar? Haz el examen y gana una tarjeta.
7. **Todo listo**: Buen trabajo. Esto es lo que has activado.

![El recorrido Empieza aquí](docs/images/start-3.jpg)

## Los tres niveles

- **Primeros pasos**: alertas, lo que mantienes, recursos y cuerno, y tus combates con el repaso de muertes.
- **Mazmorras**: todo eso, más las ventajas de grupo, las desventajas en enemigos, tu ritmo de lanzamiento y la Caja de combate.
- **Pruebas**: todo eso, más los temporizadores de conjunto y tus propios rastreadores.

Elegir un nivel no activa nada. Solo marca los interruptores de ese nivel con **(recomendado)** en Empieza aquí. Cada interruptor lo activas tú con tu clic, y lo que ya tenías activado se queda como está.

## La ventana del Healer Toolset

Escribe `/fheal`. Funciona enseguida, sin nada activado. Seis pestañas. Nada en ellas te dice qué habilidad, conjunto o estrella de campeón usar: muestran lo que hace tu propia configuración, y cómo llegar ahí lo decides tú.

- **Resumen**: tu rol y tus estadísticas, lo que dan tus barras, tus pasivas de clase y tu equipo, qué partes están activas, tu último combate y tu última tarjeta de sanador.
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

Cada cuadro está desactivado hasta que lo actives. Los mismos 13 cuadros están en los Tank, Healer y DPS Toolset de Fury, y todos funcionan en cualquier rol, también si solo tienes uno de los tres.

- **Caja de combate**: tus números del combate en curso. Para un tanque: duración del combate, tiempo activo de provocación y bloqueo, daño recibido, golpe más grande, curación recibida, escudos, golpes bloqueados, bloqueos fallados, tu media de salud, aguante y magia, **Solo con la base** (el daño solo con tus resistencias), y Breach, Minor Vulnerability y Off Balance en tu objetivo. Para un sanador: curación por segundo, lo mismo con sobrecuración, y la proporción de sobrecuración. Para un DPS: DPS y DPS a jefes.
- **Alertas**: líneas cortas que aparecen cuando algo te necesita y se van solas: salud baja, un miembro del grupo muerto, una ventaja a punto de caer, un efecto que falta, habilidad máxima lista, recursos casi agotados, poción lista, golpes fuertes contra ti o tu grupo, un objetivo que nadie ha provocado, tu provocación a punto de acabarse, algo que purgar, quién está fuera de tu alcance de curación, y tu rematador.
- **Aviso de objetivo**: un icono junto a la retícula mientras se cumpla una de las alertas que elijas. Para un tanque, es un enemigo que nadie ha provocado. Un enemigo provocado por otro tanque no muestra nada.
- **Aviso de combate**: una palabra grande en el centro de la pantalla: los consejos de combate del propio juego (bloquear, esquivar, interrumpir, liberarse) o cualquiera de las alertas. Los consejos necesitan el ajuste del juego: Ajustes > Combate > **Consejos de combate activos** en **Siempre**.
- **Lo que mantienes**: una fila para todo lo que dura en tus barras, con los segundos restantes. Curaciones en el tiempo, ventajas de grupo, desventajas en el jefe, efectos de conjunto, las sinergias que das y las que tomas, y cuatro rastreadores de sobrecuración (Ink-Scribe's Verve, Spell Power Cure, Maligalig's Maelstrom, Enlivening Overflow).
- **Desventajas en enemigos**: el jefe y tu objetivo actual, con los segundos restantes de cada desventaja Major y Minor y de las tuyas. Un «caído» rojo es una desventaja tuya que no está puesta. El juego oculta algunos efectos que aplican otros jugadores, así que algunas filas pueden mostrar solo los tuyos.
- **Temporizadores de conjunto**: una línea por cada conjunto que llevas cuya bonificación tiene tiempo de recarga: listo, o los segundos hasta que pueda activarse de nuevo. Fuera del juego en inglés no se puede leer el tiempo de recarga, así que la línea muestra cuánto hace que se activó el conjunto.
- **Ventajas de grupo**: una fila por miembro del grupo, una columna por ventaja. Un número verde es tuyo, azul de otra persona, una x roja falta, un - gris está fuera de tu alcance de curación. **Solo a quien le falta algo** oculta a todos los que están cubiertos.
- **Medidor**: tus resistencias frente al límite, salud máxima, resistencia crítica, mitigación y coste de bloqueo, qué parte de un golpe detienes, en qué se queda un golpe de 100.000, y tu regeneración. Verde es en el límite; amarillo y rojo son puntos desperdiciados.
- **Recursos y cuerno**: magia, aguante, habilidad máxima, si tu Cuerno de guerra está listo, y Major Force en ti.
- **Ritmo**: habilidades por minuto, cuántas tuvieron un ataque ligero antes, y la parte del tiempo que estuviste lanzando, cada una con su meta.
- **Lista de provocaciones**: una fila por enemigo con el tiempo restante de su provocación, el contador de provocaciones y la inmunidad. Parpadea en rojo cuando pierdes tu provocación y en naranja cuando tu provocación no surtió efecto. También puede parpadear en azul cuando otro tanque se quedó con el enemigo, mostrar las provocaciones de otros tanques, cuántos enemigos tomaría ahora una provocación de área, y reproducir un sonido cuando a una provocación le quedan 5 segundos.
- **Tus rastreadores**: los efectos que elegiste en la pestaña Rastreadores, con los segundos restantes.

**Elige qué muestra un cuadro.** En los ajustes de un cuadro, **Líneas para Sanador** es una lista para marcar. Primero van las líneas hechas para tu rol y después las de los otros roles. Así, un sanador que también hace daño puede poner el DPS en la Caja de combate, y un DPS que sujeta adds puede tener la lista de provocaciones.

**Cuándo se muestra un cuadro.** Todos los cuadros tienen las mismas opciones: **Solo en combate**, solo cuando tu rol de grupo es Sanador, y **Después de un combate**: ocultarse enseguida, quedarse de 1 a 10 minutos, o quedarse hasta que lo cierres con la pequeña X de encima (o `/fheal close`).

**Mover y cambiar el tamaño.** Haz clic en **Mover mis cuadros** (o escribe `/fheal move`), arrastra un cuadro para moverlo y arrastra su esquina para cambiar el tamaño. Haz clic en **Hecho** o pulsa Esc. **Restablecer posiciones** los devuelve todos a su sitio.

**Contorno del color de tu rol.** Un brillo suave alrededor de tus cuadros: azul para Tanque, verde para Sanador, rojo para DPS. Puedes cambiar cada color. Está desactivado hasta que lo actives.

## Combates

Haz clic en la pestaña **Combates**, o escribe `/fheal fights`. Activa antes **Guardar combates** (ajustes de Healer Toolset > Combates, o el paso Combates de Empieza aquí). Tus últimos 10 combates, y hasta 50 más que marques con **Conservar**. **Nombrar** da un nombre a un combate, **Publicar** pone un resumen corto en tu cuadro de chat, **Borrar** lo quita. Lo que muestra un combate: lanzamientos por minuto, relanzamientos tempranos, curación hecha y sobrecuración, curación bruta por segundo (con la sobrecuración), tiempo activo, caídas por debajo de la mitad de tu media, cuántas habilidades tuvieron un ataque ligero antes, tiempo en tu barra secundaria, curación por habilidad con el intervalo más largo de cada una, lo que absorbieron tus escudos y a quién dejó fuera más veces cada escudo, tus ventajas de grupo en cada jugador durante el jefe, lo que mantuviste, las sinergias que diste, y tus recursos (mínimo, tiempo agotado, tiempo lleno). Cada número depende del combate: ninguno es una nota de aprobado.

**Más datos (solo informativos)**: un interruptor por línea, para quien los quiera: proporción de curaciones instantáneas, cuándo apareció cada uno de tus efectos tras el pull, Desequilibrio en el enemigo, tus encantamientos de arma en el enemigo, acumulaciones de tus desventajas acumulables, la armadura que quitan al enemigo las desventajas y encantamientos del grupo (un enemigo de instancia tiene 18 200), jugadores alcanzados por lanzamiento de tus ventajas de grupo, tu magia cuando la salud del grupo cayó rápido, habilidad máxima ganada y lanzada, los efectos de curación hecha sobre ti en tus mayores curaciones, y (en Revisión de la configuración) el número de tu Piedra de Mundus con tus piezas Divines. Nada de esto se califica ni cuenta en el examen de sanador.

**Registro de encuentros en mazmorras y pruebas** activa el registro de encuentros del juego al entrar en una mazmorra de grupo o una prueba, y lo apaga al salir, para quien sube sus registros.

El repaso de muertes muestra, para cada muerte, los últimos 5 segundos de salud de ese jugador y tus curaciones sobre él, y si estaba dentro de tu alcance de curación.

La curación hecha se muestra para que compares tus propios combates. Nunca se califica.

**Partes de un combate** activa o desactiva cada parte, y añade las partes de los otros roles cuando su toolset está instalado. Otros interruptores: **Solo combates de jefe**, el combate más corto que se guarda, **Abrir el combate cuando termine**, y **Solo cuando mi rol de grupo es Sanador**.

Los combates y las tarjetas también recuerdan la configuración que tenías cargada en Fury's Armory Toolset, mostrada como **Configuración de Armory Toolset: <nombre>**.

## El examen de sanador

Un examen de 10 minutos con un maniquí en tu casa. Target Centurion, Robust Refabricated es el hecho para ello: un maniquí de mazmorra veterana sin ventajas. Los niveles se cuentan como la tarjeta de cualificación del Tank Toolset.

Haz clic en la pestaña **Examen**, o escribe `/fheal test`. Tienes que estar en una casa, solo (sin grupo, sin compañero fuera), con el registro de encuentros activado. Haz clic en **Empezar el examen**: el reloj arranca cuando empieza tu combate contra el muñeco.

- **Básico**: lanzamientos constantes (40 o más por minuto, 50 a 60 es el objetivo), nunca del todo agotado, y una curación en el tiempo activa el 80 % del tiempo.
- **Avanzado**: Básico, y 3 de tus ventajas, desventajas, sinergias o efectos de conjuntos activos el 50 % o más del tiempo en que podían estarlo.
- **Experto**: Básico, y 5 de ellos al 80 % o más.

**¿Terminó antes?** Pulsa **Detener el examen**, o suspende, y la pestaña del examen muestra tus resultados hasta ahí y el nivel que darían. Un examen que termina antes no da tarjeta.

Si apruebas, recibes una Tarjeta de Cualificación de sanador con un código que cualquiera con el addon puede comprobar (`/fheal verify CODE @account`), y un botón **Copiar para Discord**.

Tus 10 tarjetas más recientes se guardan en **Mis tarjetas**. El código detecta una tarjeta editada. La prueba real es el registro de encuentros de ese combate.

**Página 2 y Conservar.** **Página 2** en una tarjeta muestra todo lo que registró el combate de prueba: lanzamientos, muertes, lo que mantuviste activo, cada habilidad, cada miembro del grupo y los recursos. Las tarjetas obtenidas antes de 2026.12.21.13 no tienen página 2. **Conservar** guarda una tarjeta: hasta 5 tarjetas conservadas se quedan además de las 10 más recientes. Una tarjeta también muestra la configuración de Armory Toolset con la que se obtuvo.

**Tus tarjetas en cada rol.** Con otro toolset de rol de Fury instalado, la pestaña Examen muestra la tarjeta más reciente de cada rol con su nivel, fecha y comando de verificación.

## Igual en todos los roles

Los Tank, Healer y DPS Toolset de Fury tienen la misma ventana, las mismas pestañas, los mismos cuadros, los mismos nombres, los mismos ajustes y las mismas cinco teclas, así que sabes dónde mirar juegues lo que juegues.

Con dos o más de los tres instalados:

- Cada toolset muestra sus cuadros solo mientras juegas su rol. **Seguir mi rol de grupo** lo desactiva.
- Una fila de pestañas de rol (Tanque, Sanador, DPS) está encima de la ventana y cambia entre ellos.
- `/frole` abre el toolset del rol que tienes elegido. Las demás palabras también valen: `/frole fights`, `/frole setup`, etc.
- En los ajustes de un cuadro, **Mostrar en** elige los roles en los que está activado, y hay una lista **Líneas para** por cada rol.
- **Todos los toolsets de rol** es la primera sección de la página de ajustes. Tiene todos los cuadros e interruptores compartidos en un solo sitio.
- **Mismas posiciones en estos roles**: un cuadro ocupa el mismo sitio y tamaño en los roles que marques. Mueve uno y se mueve en los demás.
- Cada pestaña **Combates** también muestra lo que los otros guardaron del mismo combate. Con **Partes de un combate** puedes añadir a las tuyas las partes de los otros roles, como las hojas de DPS en un sanador.
- Los rastreadores se pueden copiar de otro rol. Las tarjetas obtenidas en más de un rol comparten un código de verificación.

## Comandos y teclas

- `/fheal` abre la ventana del Healer Toolset: tu rol y tus estadísticas, lo que dan tus barras, tus pasivas de clase y tu equipo, qué partes están activas, tu último combate y tu última tarjeta de sanador.
- `/fheal start` abre Empieza aquí.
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
- La página de ajustes también tiene **Tema** (el tema de Fury o el aspecto del juego) y **Mensajes del chat**.

**Personajes.** Los ajustes de Healer Toolset tienen un cuadro **Personajes**: Todos los personajes o Solo este personaje, además de Copiar a todos los personajes. Las tarjetas de sanador siguen compartidas entre todos tus personajes.

## Opcional: Fury's Command Center

Con [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) instalado, el Healer Toolset recibe allí un icono que abre su ventana, y una casilla **Antes del pull**: comida o bebida, Mundus, y huecos vacíos de habilidades y de campeón, solo mientras estás en cola o agrupado en una mazmorra o una prueba.

## Datos guardados

`SavedVariables\FurysHealerToolset_SV.lua`. Nada sale de tu PC.

## Fuentes

Ideas y datos de, de la A a la Z: Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook y [Healer's Haven](https://discord.com/channels/694302562211463289), una comunidad de sanadores cuyas guías marcan el listón de cómo se enseña a curar. Todo aquí está escrito con nuestras propias palabras y comprobado en el juego.

## Idiomas

El addon sigue a tu cliente del juego: English, Deutsch, Français, Español, Русский, 日本語 y 简体中文. Este README en cada idioma: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Licencia

Consulta [LICENSE](FurysHealerToolset/LICENSE).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
