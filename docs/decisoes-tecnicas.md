# Decisões técnicas e trade-offs

| Decisão | Benefício | Trade-off |
| --- | --- | --- |
| Plataforma extensível em vez de APIs isoladas | Reaproveita segurança, cache e documentação | Eleva criticidade da plataforma central |
| Política explícita por consumidor | Princípio do menor privilégio | Configuração exige governança e revisão |
| Recursos em lista permitida | Reduz acesso acidental ou arbitrário | Novos recursos passam por aprovação |
| Filtros validados por contrato | Evita ampliação da consulta | Limita flexibilidade não planejada |
| Integridade e proteção contra repetição | Reforça confiança em chamadas máquina a máquina | Exige sincronização e gestão correta de chaves |
| Cache contextual | Reduz carga sem romper isolamento | Chaves e invalidação ficam mais complexas |
| Auditoria local | Centraliza evidência técnica | Retenção precisa ser controlada |
| Documentação gerada por consumidor | Contrato acompanha a permissão | Gerador torna-se componente crítico |

## Escolha arquitetural principal

A extensibilidade fica no catálogo de recursos e políticas, não na execução arbitrária de consultas. Novas integrações compõem controles existentes em vez de receber acesso genérico à origem.

