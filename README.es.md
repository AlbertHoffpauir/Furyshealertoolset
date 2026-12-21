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
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.20.04 o más reciente). Contiene el aspecto, las ventanas emergentes y las ventanas de ajustes que comparten todos los addons de Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 o más reciente), de votan, Sharlikran y Dack. LibFury la necesita.

El addon está hecho para teclado y ratón. No está hecho ni probado para el modo mando.

## Tus primeros cinco minutos

1. Instala el addon y las bibliotecas, y luego inicia el juego.
2. Escribe `/fheal` en el chat y pulsa Intro (o haz clic en el icono del Healer Toolset en el Command Center). Se abre la ventana del Healer Toolset, y la primera vez **Empieza aquí** se abre encima: un recorrido en su propia ventana, una parte por paso, con los interruptores reales dentro.
3. En **¿En qué punto estás como sanador?**, elige **Primeros pasos**, **Mazmorras** o **Pruebas**, o activa cada parte tú mismo en los pasos siguientes.
4. En **Coloca tus cuadros**, haz clic en **Mover mis cuadros** y arrastra cada cuadro adonde quieras. Haz clic en **Hecho** o pulsa Esc, y el recorrido vuelve.
5. Ve a curar algo.

## Los tres niveles

- **Primeros pasos**: alertas, un aviso de golpes fuertes contra ti, lo que mantienes (primero las curaciones en el tiempo), el cuerno y el resumen de combate con su repaso de muertes.
- **Mazmorras**: todo eso, más la cuadrícula de ventajas de grupo.
- **Pruebas**: todo eso, más avisos de golpes fuertes contra miembros del grupo, para que cures antes del golpe.

Un nivel solo activa cosas. Puedes seguir activando o desactivando cada cuadro a mano.

## Los cuadros

**Alertas.** Lo que te necesita ahora, lo más urgente primero: golpes fuertes que llegan, salud baja (tú, el tanque y luego los demás), efectos negativos que puedes purgar, miembros del grupo muertos, recursos agotados, una ventaja a punto de caer y cuántos están fuera de tu alcance de curación. Los avisos de golpes fuertes nombran el ataque y hacen una cuenta atrás. Pueden reproducir un sonido; elige el sonido del juego y haz clic en Probar para oírlo. Nunca te dicen qué hacer. Bloquear, esquivar o salir es decisión tuya.

**Lo que mantienes.** Cuánto tiempo del combate estuvo activa cada cosa que das: curaciones en el tiempo, ventajas para el grupo, desventajas en el jefe, sinergias y efectos de conjuntos. Se leen de tus barras, tus pasivas de clase y tu equipo, así que no hay nada que configurar. Una sinergia cuenta como activa durante 20 segundos tras cada lanzamiento, porque cada jugador puede tomar una sinergia una vez cada 20 segundos.

Contadores de sobrecuración, cada uno con su propio interruptor: Ink-Scribe's Verve (Arcanista), Spell Power Cure, Maligalig's Maelstrom y Enlivening Overflow.

**Ventajas de grupo.** Una fila por miembro del grupo, una columna por ventaja. Verde viene de ti, azul lo cubre otra persona, rojo falta. Elige las columnas en Empieza aquí. Funciona en todas las zonas.

**Cuerno.** Con un Cuerno de guerra en la barra: si está listo, y cuándo el Major Force de otro ya está activo. Sin barras de magia, aguante ni habilidad máxima, porque el juego ya las muestra.

## Resumen de combate

Escribe `/fheal fight`. Tus últimos 10 combates: lanzamientos por minuto, relanzamientos tempranos, curación hecha y sobrecuración, lo que mantuviste, las sinergias que diste y tus recursos.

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

## Idiomas

El addon sigue a tu cliente del juego: English, Deutsch, Français, Español, Русский, 日本語 y 简体中文. Este README en cada idioma: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Licencia

Consulta [LICENSE](FurysHealerToolset/LICENSE).
