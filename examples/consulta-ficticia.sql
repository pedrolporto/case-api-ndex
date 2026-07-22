-- Exemplo conceitual sem relação com schemas, views ou filtros da instituição.
SELECT
    categoria_demonstrativa,
    COUNT(*) AS valor_agregado
FROM recurso_autorizado_demonstracao
WHERE data_referencia >= :inicio
  AND data_referencia < :fim
GROUP BY categoria_demonstrativa;

