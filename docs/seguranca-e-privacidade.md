# Segurança e divulgação responsável

## Modelo público de ameaças

O NDEX considera, entre outros riscos, credencial exposta, repetição de requisição, adulteração, enumeração de recursos, abuso de filtros, excesso de chamadas, vazamento cruzado de cache e logging excessivo.

## Controles comunicados em alto nível

- credencial individual e rotativa;
- verificação de integridade da mensagem;
- proteção contra repetição;
- menor privilégio por consumidor e recurso;
- filtros permitidos e validados;
- limitação de uso;
- cache isolado por contexto;
- auditoria mínima e acesso administrativo protegido;
- revogação e documentação específica.

## Detalhes não publicados

- hosts, domínios, IPs e caminhos;
- nomes ou quantidade de recursos reais;
- headers, formatos de chave e canonicalização;
- algoritmos operacionais, janelas e tolerâncias;
- mensagens internas de erro;
- clientes, permissões e volumes;
- queries, schemas, tabelas e documentos;
- topologia, versões implantadas e configuração de proxy;
- screenshots da operação.

## LGPD e minimização

A plataforma deve disponibilizar somente os campos necessários à finalidade aprovada. Logs não devem reproduzir payloads sensíveis; retenção, acesso e descarte precisam seguir governança institucional.

## Uso dos exemplos

Arquivos em `examples/` são conceituais e deliberadamente incompatíveis com produção. Eles demonstram comunicação técnica, não orientam consumo real.

