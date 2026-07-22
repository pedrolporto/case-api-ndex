# NDEX — Núcleo de Dados Extensível

![Capa do case NDEX](assets/capa.svg)

> Estudo de caso de uma API institucional da AEBEL/Hospital Evangélico de Londrina para centralizar integrações de dados autorizadas. A apresentação é intencionalmente abstrata para não expor superfície de ataque, contratos produtivos ou propriedade intelectual.

## Visão geral

| Item | Descrição |
| --- | --- |
| Área solicitante | Tecnologia da Informação |
| Período | Novembro de 2025 a junho de 2026 |
| Papel | Projeto e desenvolvimento da API institucional |
| Consumidores | Integrações com terceiros autorizados |
| Situação | Produção |
| Tecnologias | Node.js, Express, Oracle, SQLite, Knex, HMAC, rate limit, cache, auditoria, documentação automática e testes |

## O problema

Cada nova integração exigia uma API específica, mesmo durante avaliações que poderiam não avançar. Isso aumentava fragmentação, consumo de recursos e dificuldade de sustentar segurança, documentação, erros e histórico de requisições de forma padronizada.

## A solução

O NDEX concentra o acesso autorizado a recursos institucionais em uma plataforma extensível. Cada consumidor recebe apenas as permissões necessárias; requisições passam por controles de identidade, integridade, temporalidade, filtros, cache e auditoria antes de chegar ao conector de dados.

![Fluxo público de uma requisição](assets/fluxo-requisicao.svg)

## Minha contribuição

- Projeto da arquitetura e do modelo extensível.
- Desenvolvimento da API e dos controles de cibersegurança.
- Centralização de clientes, permissões, filtros e cache.
- Auditoria e acompanhamento de requisições e erros.
- Documentação técnica gerada automaticamente.
- Testes de autenticação, autorização, filtros, cache e rotas.
- Evolução para operações autorizadas de leitura e entrada de dados.

A equipe contribuiu com os requisitos mínimos para uma integração correta. Reconhecimentos informados: **Wyllian Roque e João Cairo**.

## Resultado observado

- Integrações passaram a compartilhar uma base institucional controlada.
- Documentação tornou-se padronizada e automatizada.
- Informações, erros e requisições ficaram centralizados e auditáveis.
- Segurança e encapsulamento passaram a ser aplicados por uma fronteira comum.
- Cache reduziu consultas repetidas à origem.

Não há métrica formal publicável de volume, latência ou redução de desenvolvimento. O case não divulga números operacionais que possam auxiliar reconhecimento do ambiente.

## Arquitetura segura para divulgação

![Arquitetura conceitual do NDEX](assets/arquitetura.svg)

## Controles em camadas

![Camadas de proteção](assets/controles-seguranca.svg)

Os diagramas comunicam o raciocínio sem revelar a ordem exata dos middlewares, algoritmos, identificadores, parâmetros, headers, rotas ou infraestrutura.

## Documentação

- [Estudo de caso completo](case-study.md)
- [Decisões técnicas](docs/decisoes-tecnicas.md)
- [Segurança e divulgação responsável](docs/seguranca-e-privacidade.md)
- [Aprendizados](docs/aprendizados.md)
- [Autoavaliação](docs/avaliacao.md)
- [Exemplos exclusivamente conceituais](examples/)

## Aviso de segurança

Este repositório não é documentação de consumo da API de produção. Não contém endereços, recursos disponíveis, contratos reais, material de autenticação ou instruções capazes de acessar o NDEX.

---

**Pedro Porto** — Analista de Desenvolvimento I · APIs, integrações, dados e cibersegurança aplicada.

