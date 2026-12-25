# Organizador Gentil do Luto pela Perda de um Pet · ARA 4186

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4186/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4186/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador Gentil do Luto pela Perda de um Pet logo">

**Organizador de luto pela perda de um pet com fichas, registros, documentos e divisão de responsabilidades — no seu ritmo, sem prazo para o luto.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Organizador de luto pela perda de um pet com fichas, registros, documentos e divisão de responsabilidades — no seu ritmo, sem prazo para o luto. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Um lugar para os registros vence cinco conversas espalhadas: anote quem faz o quê e guarde os originais sob seu controle.
- Não há prazo para o luto e este organizador gentil não é terapia. Se a dor parecer insuportável ou insegura, procure uma pessoa de confiança ou um profissional de saúde mental.
- Progresso é informação, não pressão: uma semana mais lenta é dado para o plano, nunca falha de cuidado.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seu pet ou você é enviado a lugar nenhum.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:41860> — inglês padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Registros para organizar** = `10.0`
- **Já organizado** = `2.0`
- **Organizado por semana** = `1.0`
- **Semanas para terminar** = `8.0`

Saídas:

- **Registros restantes**: `8.0`
- **Necessário por semana**: `1.0`
- **Projeção de organizados**: `10.0`
- **Organizado até aqui (%)**: `20.0`

```console
$ ./bin/ara4186 demo
Gentle Organizer for Grieving a Pet
{"agent": "ara4186", "name": "Gentle Organizer for Grieving a Pet", "inputs": [10.0, 2.0, 1.0, 8.0], "result": [8.0, 1.0, 10.0, 20.0]}
$ ./bin/ara4186 calculate 10.0 2.0 1.0 8.0 1
```

![Figura principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara4186","port":41860}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (inglês padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os testes prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Dados do seu pet e seus nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: não substitui o veterinário e não dá diagnóstico nem tratamento. Decisões de saúde são com o veterinário; numa emergência, procure atendimento veterinário imediatamente. Não há prazo para o luto e este organizador gentil não é terapia. Se a dor parecer insuportável ou insegura, procure uma pessoa de confiança ou um profissional de saúde mental.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (conta central com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, um diff do gráfico e um build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (41xx · Pets, Animais Domésticos & Cuidado Animal).
