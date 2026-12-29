# Organizador de Salud en el Barrio · ARA 6072

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6072/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6072/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Salud en el Barrio logo">

**Registro de consultas y exámenes agendados.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Registro de consultas y exámenes agendados. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Anota fecha, lugar y qué llevar (tarjeta, exámenes anteriores, derivación) al reservar — tu yo futuro lo agradecerá en la puerta.
- Un registro es memoria, no consejo médico: confirma preparación y ayuno con el servicio que te agendó.
- El progreso es información, no presión: una semana más lenta es un dato para el plan, y la vida real marca el ritmo antes que cualquier plazo.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:60720> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Consultas y exámenes por registrar** = `14.0`
- **Ya registrados y confirmados** = `9.0`
- **Registrados por día** = `1.0`
- **Días de organización** = `5.0`

Salidas:

- **Falta registrar**: `5.0`
- **Necesario por día**: `1.0`
- **Proyección de registrados**: `14.0`
- **Progreso hasta aquí (%)**: `64.29`

```console
$ ./bin/ara6072 demo
Organizador de Salud en el Barrio
{"agent": "ara6072", "name": "Neighborhood Health Organizer", "inputs": [14.0, 9.0, 1.0, 5.0], "result": [5.0, 1.0, 14.0, 64.29]}
$ ./bin/ara6072 calculate 14.0 9.0 1.0 5.0 1
```

![Cifra principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6072","port":60720}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números. Ruta desconocida responde JSON 404, método incorrecto en ruta conocida JSON 405, entrada inválida JSON 400.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus datos nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Organizador educativo y local: sin cuentas, sin rastreo, y ningún dato de salud sale de este dispositivo. No reemplaza a un profesional de salud ni a los servicios de emergencia y no da recomendación médica personalizada. En una emergencia, llama a los servicios de emergencia. Un registro es memoria, no consejo médico: confirma preparación y ayuno con el servicio que te agendó.

## Pruebas

`make check` corre `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de variante, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (60xx · Barrio, Ciudad y Vida Urbana).
