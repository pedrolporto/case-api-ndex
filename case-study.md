# Estudo de caso — NDEX

## 1. Visão executiva

O NDEX é uma plataforma institucional em produção para reduzir a criação de APIs descartáveis e padronizar integrações autorizadas com segurança, cache, auditoria e documentação automática.

| Dimensão | Informação |
| --- | --- |
| Instituição | AEBEL / Hospital Evangélico de Londrina |
| Área solicitante | TI |
| Período | Novembro de 2025 a junho de 2026 |
| Minha atuação | Projeto e desenvolvimento da API institucional |
| Consumidores | Sistemas terceiros previamente autorizados |
| Situação | Produção |

## 2. Contexto

Integrações hospitalares precisam disponibilizar somente o conjunto de dados necessário, pelo tempo e finalidade autorizados. Quando cada demanda cria uma nova API, controles, documentação e observabilidade tendem a se repetir de maneiras diferentes.

## 3. Problema

- APIs eram construídas para finalidades pontuais ou ainda provisórias.
- Soluções não aprovadas podiam deixar componentes sem aproveitamento.
- Requisições, erros e extrações não possuíam uma visão padronizada.
- Documentação era produzida de formas distintas e, em alguns casos, enviada por e-mail.
- Segurança e manutenção precisavam ser reimplementadas a cada integração.

## 4. Objetivo

Criar uma fronteira institucional extensível capaz de publicar somente recursos autorizados, aplicar controles uniformes e gerar documentação adequada a cada consumidor.

## 5. Atores

| Ator | Responsabilidade |
| --- | --- |
| Terceiro autorizado | Consumir somente recursos e filtros concedidos |
| TI institucional | Aprovar escopo, credenciais, operação e revogação |
| NDEX | Validar, autorizar, servir, auditar e documentar |
| Origem de dados | Responder às consultas controladas e parametrizadas |
| Operação | Acompanhar saúde, erros e uso autorizado |

## 6. Meu papel

Projetei e desenvolvi a API institucional, seus controles de segurança, modelo de clientes, permissões, cache, auditoria, documentação e acompanhamento. A equipe participou da definição dos requisitos mínimos que toda integração deveria atender.

## 7. Restrições

- Dados hospitalares podem ter alta sensibilidade.
- Consumidores diferentes não devem compartilhar permissões.
- Credenciais precisam ser revogáveis e rotativas.
- Filtros livres podem ampliar acesso indevidamente.
- Documentação deve refletir somente o contrato autorizado.
- O monitoramento não pode se tornar uma nova fonte de exposição.
- Sistemas legados e Oracle 11g fazem parte do contexto técnico.

## 8. Descoberta e desenho

1. Identificação dos elementos repetidos nas integrações.
2. Definição dos controles mínimos e do ciclo de credenciais.
3. Separação entre catálogo de recursos e política por consumidor.
4. Criação de validação, cache e auditoria comuns.
5. Geração de documentação a partir do contrato autorizado.
6. Testes de cenários válidos, inválidos e tentativas de ampliação.
7. Evolução orientada por integrações reais aprovadas.

## 9. Fluxo conceitual

![Fluxo sanitizado](assets/fluxo-requisicao.svg)

Uma solicitação passa por camadas de confiança antes que qualquer acesso à origem seja considerado. A resposta também é controlada, registrada de forma mínima e entregue apenas ao consumidor autorizado.

## 10. Arquitetura

![Arquitetura conceitual](assets/arquitetura.svg)

Componentes apresentados em alto nível:

- gateway de aplicação Node.js/Express;
- identidade e integridade da requisição;
- política por consumidor e recurso;
- validação de filtros por lista permitida;
- cache isolado por contexto autorizado;
- conector controlado para Oracle;
- auditoria local e observabilidade;
- documentação gerada;
- testes automatizados de segurança e contrato.

## 11. Estratégia de segurança

![Controles em camadas](assets/controles-seguranca.svg)

O sistema adota defesa em profundidade: posse de credencial, prova de integridade, proteção contra repetição, autorização explícita, validação de parâmetros, limitação de uso, auditoria e rotação/revogação.

O case não descreve a canonicalização, os campos de assinatura, as janelas, os nomes de headers nem a ordem exata de execução.

## 12. Cache e isolamento

Cache é aplicado dentro do contexto de autorização. A chave considera consumidor, recurso e filtros relevantes, evitando que uma resposta privilegiada seja reutilizada por outro contexto. Tempos de retenção reais não são divulgados.

## 13. Documentação automática

A documentação é gerada a partir do conjunto de recursos autorizados para cada consumidor. Isso reduz divergência entre contrato e manual e evita entregar um catálogo maior do que o necessário.

## 14. Observabilidade

O acompanhamento reúne saúde, falhas, histórico e comportamento técnico de forma centralizada. Registros minimizam conteúdo de resposta e dados pessoais, priorizando metadados técnicos necessários à investigação.

## 15. Resultado

O NDEX centralizou integrações, padronizou documentação e encapsulou segurança, filtros, cache e auditoria em uma plataforma comum. A solução reduz a necessidade de reimplementar a fundação técnica para cada novo terceiro.

**Métrica intencionalmente ausente:** volumes e padrões de tráfego não são publicados por segurança. Uma análise interna pode medir tempo de onboarding, reaproveitamento e incidentes sem expor esses números.

## 16. Aprendizado principal

Centralização só é vantajosa quando o isolamento permanece explícito. Cache, documentação e observabilidade precisam respeitar a mesma política que protege o dado de origem. Credenciais rotativas e revogáveis completam o ciclo operacional.

## 17. Evoluções possíveis

- indicadores internos de tempo de integração e reuso;
- automação do ciclo de rotação com segregação de funções;
- testes contínuos de contrato e autorização negativa;
- trilhas de aprovação versionadas;
- avaliação periódica de retenção e minimização de logs;
- revisão independente de ameaças.

## 18. Divulgação responsável

Este documento prova capacidade arquitetural sem funcionar como manual ofensivo ou operacional. Qualquer detalhe que permita localizar, identificar ou reproduzir o ambiente permanece fora do portfólio.

