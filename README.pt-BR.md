# Organizador de Saúde no Bairro · ARA 6072

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6072/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6072/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Saúde no Bairro logo">

**Registro de consultas e exames agendados.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Registro de consultas e exames agendados. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Anote data, lugar e o que levar (cartão, exames anteriores, encaminhamento) no momento de agendar — você do futuro agradece na porta.
- Registro é memória, não orientação médica: confirme preparo e jejum com o serviço que agendou você.
- Progresso é informação, não pressão: uma semana mais lenta é dado para o plano, e a vida real dita o ritmo antes de qualquer prazo.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60720> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Consultas e exames a registrar** = `14.0`
- **Já registrados e confirmados** = `9.0`
- **Registrados por dia** = `1.0`
- **Dias de organização** = `5.0`

Saídas:

- **Falta registrar**: `5.0`
- **Necessário por dia**: `1.0`
- **Projeção de registrados**: `14.0`
- **Progresso até aqui (%)**: `64.29`

```console
$ ./bin/ara6072 demo
Organizador de Saúde no Bairro
{"agent": "ara6072", "name": "Neighborhood Health Organizer", "inputs": [14.0, 9.0, 1.0, 5.0], "result": [5.0, 1.0, 14.0, 64.29]}
$ ./bin/ara6072 calculate 14.0 9.0 1.0 5.0 1
```

![Número principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6072","port":60720}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números. Rota desconhecida responde JSON 404, método errado em rota conhecida JSON 405, entrada inválida JSON 400.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus dados nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Organizador educativo e local: sem contas, sem rastreamento, e nenhum dado de saúde sai deste aparelho. Não substitui profissional de saúde nem serviços de emergência e não dá recomendação médica personalizada. Em emergência, ligue para os serviços de emergência. Registro é memória, não orientação médica: confirme preparo e jejum com o serviço que agendou você.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de variante, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (60xx · Bairro, Cidade & Vida Urbana).
