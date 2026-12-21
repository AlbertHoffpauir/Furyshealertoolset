# Fury's Healer Toolset

[English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | **Español** | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

*Traducción automática del README en inglés. Si hay diferencias, vale el original en inglés. El addon muestra sus textos en el idioma de tu cliente del juego.*

**Aviso sobre IA:** el código de este addon se escribió con la ayuda de un asistente de programación con IA (Claude de Anthropic), a partir de mis diseños e instrucciones. Pruebo cada versión en el juego con mis propios personajes antes de publicarla, y la mantengo. Informa de cualquier problema en los comentarios.

**Lo que te necesita, lo que mantienes, quién tiene tus ventajas y cómo fueron tus combates. En un solo lugar.**

> **Prueba alfa.** Este addon aún está en desarrollo. Necesita opiniones reales de sanadores para afinarse. Si algo está mal, falta o te estorba, dímelo en los [comentarios](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Curar en ESO significa vigilar muchas cosas a la vez, y las herramientas para ello están repartidas en muchos sitios. Este addon pone lo que vigila un sanador en unos pocos cuadros pequeños que puedes mover, te da un resumen tras cada combate y tiene un examen de sanador de 10 minutos con una tarjeta que puedes compartir.

Está hecho para sanadores que empiezan, y sigue ayudando a medida que pasas a mazmorras y pruebas.

## Lo que necesitas

Necesitas estas bibliotecas gratuitas. En Minion, busca cada una e instálala.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (versión 43 o más reciente). Crea la página de ajustes.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.21.05 o más reciente). Contiene el aspecto, las ventanas emergentes y las ventanas de ajustes que comparten todos los addons de Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 o más reciente), de votan, Sharlikran y Dack. LibFury la necesita.

El addon está hecho para teclado y ratón. No está hecho ni probado para el modo mando.

## Tus primeros cinco minutos

1. Instala el addon y las bibliotecas, y luego inicia el juego.
2. Escribe `/fheal` en el chat y pulsa Intro (o haz clic en el icono del Healer Toolset en el Command Center). Se abre la ventana del Healer Toolset, y la primera vez **Empieza aquí** se abre encima: un recorrido en su propia ventana, una parte por paso, con los interruptores reales dentro.
3. En **¿En qué punto estás como sanador?**, elige **Primeros pasos**, **Mazmorras** o **Pruebas**, o activa cada parte tú mismo en los pasos siguientes.
4. En **Coloca tus cuadros**, haz clic en **Mover mis cuadros** y arrastra cada cuadro adonde quieras. Haz clic en **Hecho** o pulsa Esc, y el recorrido vuelve.
5. Ve a curar algo.

## Los tres niveles

- **Primeros pasos**: alertas, un aviso de golpes fuertes contra ti, lo que mantienes (primero las curaciones en el tiempo) con un aviso cuando algo cae, el cuerno y el resumen de combate con su repaso de muertes.
- **Mazmorras**: todo eso, más la cuadrícula de ventajas de grupo, el cuadro Desventajas en enemigos y tu ritmo de lanzamiento.
- **Pruebas**: todo eso, más avisos de golpes fuertes contra miembros del grupo, temporizadores de conjunto y un recordatorio de poción.

Un nivel solo activa cosas. Puedes seguir activando o desactivando cada cuadro a mano.

## La ventana del Healer Toolset

Tres pestañas. Nada en ellas te dice qué habilidad, conjunto o estrella de campeón usar: muestran lo que hace tu propia configuración, y cómo llegar es decisión tuya.

- **Resumen**: tu rol y tus estadísticas, lo que dan tus barras, tus pasivas de clase y tu equipo, qué partes están activas, tu último combate y tu última tarjeta de sanador.
- **Revisión de la configuración**: los tipos de curación en tus barras (instantánea, en el tiempo, en el suelo, escudo de daño, varios jugadores, un solo objetivo), lo que tu configuración da al grupo, las ventajas de tu cuadro Ventajas de grupo que nada tuyo da, tus números, lo que tus estrellas de campeón equipadas hacen por las curaciones de tus barras (comprobado y mostrado, nunca recomendado, como en Tank Toolset), si estás listo (comida, Piedra de Mundus, equipo, carga del arma, ranuras vacías, puntos sin gastar), y bonificaciones de conjunto o efectos que solo funcionan desde una barra. **Copiar como texto** para pedir consejo.
- **Aprender**: en qué coinciden las guías de curación (los resultados, con dónde los muestra el addon), el camino de Primeros pasos a Pruebas y breves tarjetas de Por qué detrás de los números.

## Los cuadros

**Alertas.** Lo que te necesita ahora, lo más urgente primero: golpes fuertes que llegan, salud baja (tú, el tanque y luego los demás), efectos negativos que puedes purgar, miembros del grupo muertos, recursos agotados, una ventaja a punto de caer y cuántos están fuera de tu alcance de curación. Los avisos de golpes fuertes nombran el ataque y hacen una cuenta atrás. Pueden reproducir un sonido; elige el sonido del juego y haz clic en Probar para oírlo. Nunca te dicen qué hacer. Bloquear, esquivar o salir es decisión tuya.

**Lo que mantienes.** Cuánto tiempo del combate estuvo activa cada cosa que das: curaciones en el tiempo, ventajas para el grupo, desventajas en el jefe, sinergias y efectos de conjuntos. Se leen de tus barras, tus pasivas de clase y tu equipo, así que no hay nada que configurar. Una sinergia cuenta como activa durante 20 segundos tras cada lanzamiento, porque cada jugador puede tomar una sinergia una vez cada 20 segundos. Las curaciones canalizadas no cuentan como curaciones en el tiempo. Líneas opcionales: un aviso rojo cuando algo que mantienes ha caído, tus habilidades por minuto con cuántas tuvieron un ataque ligero antes, y una línea dorada cuando tu poción de acceso rápido está lista.

Contadores de sobrecuración, cada uno con su propio interruptor: Ink-Scribe's Verve (Arcanista), Spell Power Cure, Maligalig's Maelstrom y Enlivening Overflow.

**Ventajas de grupo.** Una fila por miembro del grupo, una columna por ventaja, con los segundos restantes. Un número verde es tuyo, azul de otra persona, una x roja falta, un - gris está fuera de tu alcance de curación. **Solo a quien le falta algo** oculta a todos los que están cubiertos. Elige las columnas en Empieza aquí. Funciona en todas las zonas.

**Desventajas en enemigos.** El jefe y tu objetivo actual, cada uno con su nombre: cada desventaja mayor y menor (Major y Minor) y cada desventaja tuya con los segundos restantes, en dorado por debajo de 3 segundos, y una x roja para una desventaja que dan tus barras pero que no está puesta. El juego oculta algunos efectos que aplican otros jugadores, así que algunas filas pueden mostrar solo los tuyos.

**Cuerno.** Con un Cuerno de guerra en la barra: si está listo, y cuándo el Major Force de otro ya está activo. Sin barras de magia, aguante ni habilidad máxima, porque el juego ya las muestra.

**Temporizadores de conjunto.** Una línea por cada conjunto que llevas cuya bonificación tiene tiempo de recarga: listo, o los segundos hasta que pueda activarse de nuevo. Lo que llevas decide lo que aparece. Con un cliente del juego que no está en inglés no se puede leer el tiempo de recarga, así que la línea muestra cuánto hace que se activó el conjunto.

## Resumen de combate

Escribe `/fheal fight`. Tus últimos 10 combates: lanzamientos por minuto, relanzamientos tempranos, curación hecha y sobrecuración, curación bruta por segundo (con la sobrecuración), tiempo activo, caídas por debajo de la mitad de tu media, cuántas habilidades tuvieron un ataque ligero antes, tiempo en tu barra secundaria, curación por habilidad con el hueco más largo de cada una, tus ventajas de grupo sobre cada jugador durante el jefe, lo que mantuviste, las sinergias que diste y tus recursos (mínimo, tiempo agotado, tiempo lleno). Cada número depende del combate: ninguno es una nota de aprobado.

**Más datos (solo informativos)**: un interruptor por línea, para quien los quiera: proporción de curaciones instantáneas, cuándo apareció cada uno de tus efectos tras el pull, Desequilibrio en el enemigo, tus encantamientos de arma en el enemigo, acumulaciones de tus desventajas acumulables, la armadura que quitan al enemigo las desventajas y encantamientos del grupo (un enemigo de instancia tiene 18 200), jugadores alcanzados por lanzamiento de tus ventajas de grupo, tu magia cuando la salud del grupo cayó rápido, habilidad máxima ganada y lanzada, los efectos de curación hecha sobre ti en tus mayores curaciones, y (en Revisión de la configuración) el número de tu Piedra de Mundus con tus piezas Divines. Nada de esto se califica ni cuenta en el examen de sanador.

**Registro de encuentros en mazmorras y pruebas** activa el registro de encuentros del juego al entrar en una mazmorra de grupo o una prueba, y lo apaga al salir, para quien sube sus registros.

El repaso de muertes muestra, para cada muerte, los últimos 5 segundos de salud de ese jugador y tus curaciones sobre él, y si estaba dentro de tu alcance de curación.

La curación hecha se muestra para que compares tus propios combates. Nunca se califica.

## El examen de sanador

Un examen de 10 minutos con un maniquí en tu casa. Target Centurion, Robust Refabricated es el hecho para ello: un maniquí de mazmorra veterana sin ventajas. Los niveles se cuentan como la tarjeta de cualificación del Tank Toolset.

- **Básico**: lanzamientos constantes (40 o más por minuto, 50 a 60 es el objetivo), nunca del todo agotado, y una curación en el tiempo activa el 80 % del tiempo.
- **Avanzado**: Básico, y 3 de tus ventajas, desventajas, sinergias o efectos de conjuntos activos el 50 % o más del tiempo en que podían estarlo.
- **Experto**: Básico, y 5 de ellos al 80 % o más.

Si apruebas, recibes una Tarjeta de Cualificación de sanador con un código que cualquiera con el addon puede comprobar (`/fheal verify CODE @account`), y un botón **Copiar para Discord**.

Cada cuadro, y el resumen de combate, tiene **Solo cuando mi rol de grupo es Sanación**, para que no moleste cuando haces daño o tanqueas.

## Comandos

- `/fheal` abre la ventana del Healer Toolset: tu rol y tus estadísticas, lo que dan tus barras, tus pasivas de clase y tu equipo, qué partes están activas, tu último combate y tu última tarjeta de sanador.
- `/fheal start` abre Empieza aquí.
- `/fheal guide` abre una página sobre lo que hace cada parte.
- `/fheal settings`, `/fheal fight`, `/fheal test`, `/fheal card`, `/fheal move`.
- `/fheal skills` muestra lo que el addon leyó de tus barras, tus pasivas de clase y tu equipo.
- `/fheal ids` comprueba los identificadores de efectos con sus nombres en inglés (con el cliente del juego en inglés).
- `/fheal help` los lista todos.

## Bueno saber

- El juego no dice a los addons quién tomó tus sinergias, así que el resumen cuenta las sinergias que diste, no quién las tomó.
- Las habilidades, ventajas y conjuntos se leen en el idioma de tu cliente del juego. Fuera del inglés esto es nuevo: si falta una de tus habilidades en Lo que mantienes, dilo en los comentarios.
- Si tienes un addon que hace el mismo trabajo que uno de estos cuadros, desactiva uno de los dos para que no choquen.

## Fuentes

Ideas y datos de, de la A a la Z: Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook y [Healer's Haven](https://discord.com/channels/694302562211463289), una comunidad de sanadores cuyas guías marcan el listón de cómo se enseña a curar. Todo aquí está escrito con nuestras propias palabras y comprobado en el juego.

## Idiomas

El addon sigue a tu cliente del juego: English, Deutsch, Français, Español, Русский, 日本語 y 简体中文. Este README en cada idioma: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Licencia

Consulta [LICENSE](FurysHealerToolset/LICENSE).
