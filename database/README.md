# Banco de Dados da Plataforma BÚSSOLA

Este diretório contém todos os artefatos de engenharia de dados e scripts SQL para o banco de dados relacional **MySQL 8.0+** da plataforma **BÚSSOLA (PlannerIA_TCC)**.

## Arquivos Disponíveis

| Arquivo | Descrição |
| :--- | :--- |
| [`DOCUMENTACAO_BANCO_DADOS.md`](./DOCUMENTACAO_BANCO_DADOS.md) | **Documento Textual Completo**: Fundamentação pedagógica (DUA/PEI), DER em Mermaid, dicionário de dados de 24 tabelas, regras de negócio e LGPD. |
| [`schema.sql`](./schema.sql) | **Script DDL**: Criação do banco `bussola_db`, todas as 24 tabelas, chaves primárias, estrangeiras com `ON DELETE/UPDATE`, checks e índices otimizados. |
| [`seeds.sql`](./seeds.sql) | **Script DML**: Carga de dados iniciais de demonstração, 100% alinhada aos dados de mock da interface front-end (`mockData.js`). |

## Como Criar e Popular o Banco de Dados

### 1. Linha de Comando (PowerShell / CMD)
```powershell
# Criação do banco e tabelas (DDL)
Get-Content .\schema.sql | mysql -u root -p

# Carga de dados iniciais (DML)
Get-Content .\seeds.sql | mysql -u root -p
```

### 2. Interface Visual (MySQL Workbench / DBeaver)
1. Conecte-se ao servidor MySQL local.
2. Abra e execute `schema.sql`.
3. Abra e execute `seeds.sql`.
