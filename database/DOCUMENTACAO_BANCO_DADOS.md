# Documentação Técnica e Arquitetura do Banco de Dados Relacional - Plataforma BÚSSOLA

**Título do Trabalho de Conclusão de Curso (TCC)**: BÚSSOLA - Plataforma Digital para Construção de Planejamentos Educacionais Adaptativos e Gestão do Plano Educacional Individualizado (PEI)  
**Sistema de Gerenciamento de Banco de Dados (SGBD)**: MySQL 8.0+  
**Conjunto de Caracteres (Charset)**: `utf8mb4`  
**Agrupamento (Collation)**: `utf8mb4_unicode_ci`  
**Nível de Normalização**: Terceira Forma Normal (3FN)  
**Data de Elaboração**: 2026  

---

## Sumário
1. [Introdução e Justificativa Pedagógico-Tecnológica](#1-introdução-e-justificativa-pedagógico-tecnológica)
2. [Arquitetura Geral e Módulos do Sistema](#2-arquitetura-geral-e-módulos-do-sistema)
3. [Diagrama Entidade-Relacionamento (DER)](#3-diagrama-entidade-relacionamento-der)
4. [Dicionário de Dados Completo](#4-dicionário-de-dados-completo)
5. [Regras de Negócio e Integridade Referencial](#5-regras-de-negócio-e-integridade-referencial)
6. [Conformidade com a LGPD e Segurança de Dados Sensíveis](#6-conformidade-com-a-lgpd-e-segurança-de-dados-sensíveis)
7. [Script DDL de Criação de Tabelas (`schema.sql`)](#7-script-ddl-de-criação-de-tabelas-schemasql)
8. [Script DML de População Inicial (`seeds.sql`)](#8-script-dml-de-população-inicial-seedssql)
9. [Guia de Execução e Testes](#9-guia-de-execução-e-testes)

---

## 1. Introdução e Justificativa Pedagógico-Tecnológica

A inclusão escolar é um direito garantido por marcos legais como a Lei Brasileira de Inclusão (Lei nº 13.146/2015) e a Política Nacional de Educação Especial na Perspectiva da Educação Inclusiva. Todavia, os professores das redes regulares enfrentam severos desafios operacionais para conciliar a ementa da **Base Nacional Comum Curricular (BNCC)** com as especificidades do **Plano Educacional Individualizado (PEI)** de alunos público-alvo da Educação Especial (estudantes com TEA, deficiência visual, auditiva, física, intelectual ou altas habilidades/superdotação).

A plataforma **BÚSSOLA** foi projetada para unificar o fluxo de trabalho docente por meio de:
- **Desenho Universal para a Aprendizagem (DUA)**: Proporciona múltiplos meios de representação, ação/expressão e engajamento. A aula deixa de ser um bloco homogêneo e passa a ser dividida em *momentos didáticos estruturados* (Acolhida, Introdução, Atividade Prática, Exercício/Fixação e Fechamento).
- **Gestão Viva do PEI**: Centralização de laudos/CIDs, catálogo dinâmico de barreiras de aprendizagem, inventário de tecnologias assistivas e plano de metas formativas com prazos e critérios claros.
- **Rede Multiprofissional e Fórum Colaborativo**: Canal formal e rastreável de comunicação entre o professor regente, o especialista do Atendimento Educacional Especializado (AEE), psicopedagogos e os responsáveis legais.
- **Copiloto com Inteligência Artificial (JESS)**: Assistente pedagógica capaz de sugerir adaptações curriculares pontuais e gerar cartões estruturados de atividades diferenciadas.

A modelagem do banco de dados reflete rigorosamente essas premissas educacionais, garantindo alta coesão, baixo acoplamento e integridade dos registros.

---

## 2. Arquitetura Geral e Módulos do Sistema

O banco de dados `bussola_db` é composto por **24 tabelas relacionais**, organizadas em **10 módulos lógicos**:

| Módulo | Tabelas Principais | Finalidade no Sistema |
| :--- | :--- | :--- |
| **1. Núcleo Institucional e Usuários** | `escolas`, `usuarios`, `usuario_areas` | Cadastro institucional, controle de acesso e especialidades dos professores. |
| **2. Gestão de Turmas e Docência** | `turmas`, `turma_professores` | Agrupamento de séries, turnos, salas e alocação multiprofissional docente. |
| **3. Estudantes e Responsáveis** | `estudantes`, `responsaveis`, `estudante_responsaveis` | Prontuário discente, perfil inclusivo e contatos dos responsáveis legais. |
| **4. Gestão do PEI** | `peis`, `pei_barreiras`, `pei_tecnologias_assistivas`, `pei_adaptacoes`, `pei_metas` | Governança clínica e pedagógica do Plano Educacional Individualizado. |
| **5. Planejamento Pedagógico & DUA** | `planejamentos`, `planejamento_estudantes_pei`, `planejamento_momentos`, `momento_atividades`, `momento_exercicios`, `momento_pedidos_agenda` | Sequências didáticas modulares por momentos DUA, com diferenciação de fichas e apoio. |
| **6. Central GED (Recursos Acessíveis)** | `ged_recursos` | Biblioteca digital de modelos, templates DUA, pranchas CAA e matrizes acessíveis. |
| **7. Acompanhamento Pedagógico** | `acompanhamento_registros`, `acompanhamento_adaptacoes` | Linha do tempo contínua de intervenções, avanços formativos e evidências. |
| **8. Portais e Fórum PEI** | `forum_topicos`, `forum_topico_tags`, `forum_mensagens` | Espaço colaborativo de alinhamento entre regente, AEE e responsáveis. |
| **9. Copiloto IA (JESS)** | `ia_conversas`, `ia_mensagens` | Histórico de diálogos com a IA e persistência de cartões adaptativos. |
| **10. Auditoria e Segurança** | `auditoria_logs` | Trilha de auditoria para operações em dados sensíveis discentes. |

---

## 3. Diagrama Entidade-Relacionamento (DER)

```mermaid
erDiagram
    ESCOLAS ||--o{ USUARIOS : "possui"
    ESCOLAS ||--o{ TURMAS : "organiza"
    USUARIOS ||--o{ USUARIO_AREAS : "atua_em"
    USUARIOS ||--o{ TURMA_PROFESSORES : "leciona"
    TURMAS ||--o{ TURMA_PROFESSORES : "aloca"
    TURMAS ||--o{ ESTUDANTES : "matricula"
    ESTUDANTES ||--o{ ESTUDANTE_RESPONSAVEIS : "possui"
    RESPONSAVEIS ||--o{ ESTUDANTE_RESPONSAVEIS : "representa"
    ESTUDANTES ||--o| PEIS : "possui_vigente"
    PEIS ||--o{ PEI_BARREIRAS : "identifica"
    PEIS ||--o{ PEI_TECNOLOGIAS_ASSISTIVAS : "prescreve"
    PEIS ||--o{ PEI_ADAPTACOES : "orienta"
    PEIS ||--o{ PEI_METAS : "estabelece"
    TURMAS ||--o{ PLANEJAMENTOS : "recebe"
    USUARIOS ||--o{ PLANEJAMENTOS : "autora"
    PLANEJAMENTOS ||--o{ PLANEJAMENTO_ESTUDANTES_PEI : "contempla"
    ESTUDANTES ||--o{ PLANEJAMENTO_ESTUDANTES_PEI : "vinculado_a"
    PLANEJAMENTOS ||--o{ PLANEJAMENTO_MOMENTOS : "compoe"
    PLANEJAMENTO_MOMENTOS ||--o{ MOMENTO_ATIVIDADES : "executa"
    PLANEJAMENTO_MOMENTOS ||--o{ MOMENTO_EXERCICIOS : "diferencia"
    PLANEJAMENTO_MOMENTOS ||--o{ MOMENTO_PEDIDOS_AGENDA : "solicita"
    USUARIOS ||--o{ GED_RECURSOS : "compartilha"
    TURMAS ||--o{ ACOMPANHAMENTO_REGISTROS : "registra"
    ESTUDANTES ||--o{ ACOMPANHAMENTO_REGISTROS : "monitora"
    ACOMPANHAMENTO_REGISTROS ||--o{ ACOMPANHAMENTO_ADAPTACOES : "aplica"
    TURMAS ||--o{ FORUM_TOPICOS : "debate"
    ESTUDANTES ||--o{ FORUM_TOPICOS : "focaliza"
    FORUM_TOPICOS ||--o{ FORUM_TOPICO_TAGS : "categoriza"
    FORUM_TOPICOS ||--o{ FORUM_MENSAGENS : "contem"
    USUARIOS ||--o{ IA_CONVERSAS : "inicia"
    IA_CONVERSAS ||--o{ IA_MENSAGENS : "dialoga"
    USUARIOS ||--o{ AUDITORIA_LOGS : "gera"
```

---

## 4. Dicionário de Dados Completo

### 4.1 Módulo 1: Institucional, Autenticação e Perfis

#### Tabela: `escolas`
Armazena as informações das instituições de ensino que utilizam o sistema.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `uuid` (CHAR(36), UNIQUE, NOT NULL): Identificador único universal para interoperabilidade.
- `nome` (VARCHAR(255), NOT NULL): Nome oficial da escola.
- `codigo_inep` (VARCHAR(20), UNIQUE, NULL): Código do Censo Escolar/INEP.
- `rede_ensino` (ENUM('Municipal','Estadual','Federal','Privada'), NOT NULL): Tipo de dependência administrativa.
- `cidade` (VARCHAR(100), NOT NULL): Município.
- `estado` (CHAR(2), NOT NULL): Unidade Federativa (UF).
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `usuarios`
Registra todos os atores da plataforma: professores regentes, especialistas AEE, coordenadores e responsáveis.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `uuid` (CHAR(36), UNIQUE, NOT NULL): Identificador público de sessão.
- `escola_id` (BIGINT UNSIGNED, NULL, FK -> `escolas(id)`): Escola a que pertence.
- `nome` (VARCHAR(150), NOT NULL): Nome completo do usuário.
- `email` (VARCHAR(150), UNIQUE, NOT NULL): E-mail único de acesso.
- `senha_hash` (VARCHAR(255), NOT NULL): Hash seguro da credencial (compatível com bcrypt/Argon2).
- `cargo_principal` (VARCHAR(100), NOT NULL): Cargo/perfil principal de atuação.
- `avatar_url` (VARCHAR(255), NULL): URL para foto de perfil.
- `ativo` (BOOLEAN, DEFAULT TRUE): Flag de ativação de conta.
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `usuario_areas`
Armazena as áreas de formação ou segmentos de atuação do docente (relação 1:N).
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador do registro.
- `usuario_id` (BIGINT UNSIGNED, NOT NULL, FK -> `usuarios(id)` ON DELETE CASCADE): Usuário vinculado.
- `area_nome` (VARCHAR(100), NOT NULL): Nome da área (ex: "Ensino Fundamental", "Educação Especial").

---

### 4.2 Módulo 2: Gestão de Turmas e Docência

#### Tabela: `turmas`
Representa as salas de aula ativas em cada ano letivo.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `codigo_externo` (VARCHAR(64), UNIQUE, NOT NULL): Código legível/amigável (ex: `'turma-5a'`).
- `escola_id` (BIGINT UNSIGNED, NOT NULL, FK -> `escolas(id)` ON DELETE CASCADE): Escola associada.
- `nome` (VARCHAR(100), NOT NULL): Denominação da turma (ex: "5º Ano A").
- `ano_letivo` (SMALLINT UNSIGNED, NOT NULL): Ano civil da turma (ex: 2026).
- `etapa_ensino` (VARCHAR(100), NOT NULL): Etapa escolar (ex: "Ensino Fundamental I").
- `turno` (ENUM('Matutino','Vespertino','Noturno','Integral'), NOT NULL): Turno de funcionamento.
- `sala_ambiente` (VARCHAR(100), NOT NULL): Sala física ou laboratório alocado.
- `capacidade_estudantes` (SMALLINT UNSIGNED, DEFAULT 30): Lotação máxima prevista.
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `turma_professores`
Tabela associativa (N:N) que expressa a alocação multiprofissional da turma.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador do vínculo.
- `turma_id` (BIGINT UNSIGNED, NOT NULL, FK -> `turmas(id)` ON DELETE CASCADE): Turma associada.
- `usuario_id` (BIGINT UNSIGNED, NOT NULL, FK -> `usuarios(id)` ON DELETE CASCADE): Docente alocado.
- `funcao` (VARCHAR(100), NOT NULL): Papel desempenhado na turma (ex: "Polivalente / Regente", "Especialista AEE").
- Restrição de unicidade: `UNIQUE (turma_id, usuario_id, funcao)`.

---

### 4.3 Módulo 3: Estudantes e Responsáveis

#### Tabela: `estudantes`
Prontuário dos alunos com perfil pedagógico e inclusivo.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `codigo_externo` (VARCHAR(64), UNIQUE, NOT NULL): Código legível do front-end (ex: `'alu-01'`).
- `turma_id` (BIGINT UNSIGNED, NOT NULL, FK -> `turmas(id)` ON DELETE RESTRICT): Turma atual.
- `escola_id` (BIGINT UNSIGNED, NOT NULL, FK -> `escolas(id)` ON DELETE CASCADE): Escola vinculada.
- `matricula` (VARCHAR(50), UNIQUE, NULL): Número de matrícula do estudante.
- `nome_completo` (VARCHAR(150), NOT NULL): Nome civil do aluno.
- `nome_social` (VARCHAR(150), NULL): Nome social, quando aplicável.
- `data_nascimento` (DATE, NOT NULL): Data de nascimento para cálculo de faixa etária.
- `alergias_restricoes` (TEXT, NULL): Alergias e cuidados de saúde emergenciais.
- `possui_necessidades_especificas` (BOOLEAN, NOT NULL, DEFAULT FALSE): Flag que indica necessidade de PEI e DUA.
- `perfil_inclusivo` (VARCHAR(150), NOT NULL, DEFAULT 'Desenvolvimento Típico'): Condição diagnóstica descritiva.
- `status_matricula` (ENUM('Ativo','Transferido','Concluído'), DEFAULT 'Ativo'): Situação da matrícula.
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `responsaveis`
Cadastro de pais, mães ou tutores legais.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `usuario_id` (BIGINT UNSIGNED, NULL, FK -> `usuarios(id)` ON DELETE SET NULL): Conta de login (se possuir).
- `nome_completo` (VARCHAR(150), NOT NULL): Nome do responsável.
- `grau_parentesco` (VARCHAR(50), NOT NULL): Parentesco (Mãe, Pai, Avó, Tutor).
- `telefone` (VARCHAR(30), NOT NULL): Telefone/WhatsApp para contato imediato.
- `email` (VARCHAR(150), NULL): E-mail do responsável.
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `estudante_responsaveis`
Associação N:N entre discentes e responsáveis.
- `estudante_id` (BIGINT UNSIGNED, NOT NULL, FK -> `estudantes(id)` ON DELETE CASCADE).
- `responsavel_id` (BIGINT UNSIGNED, NOT NULL, FK -> `responsaveis(id)` ON DELETE CASCADE).
- `principal_contato` (BOOLEAN, NOT NULL, DEFAULT TRUE): Flag de contato prioritário.
- Chave primária composta: `PRIMARY KEY (estudante_id, responsavel_id)`.

---

### 4.4 Módulo 4: Plano Educacional Individualizado (PEI)

#### Tabela: `peis`
Documento central de governança inclusiva do discente.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `estudante_id` (BIGINT UNSIGNED, NOT NULL, FK -> `estudantes(id)` ON DELETE CASCADE): Aluno beneficiário.
- `ano_vigencia` (SMALLINT UNSIGNED, NOT NULL): Ano de vigência pedagógica.
- `versao` (VARCHAR(20), NOT NULL, DEFAULT '1.0'): Versão do documento.
- `status` (ENUM('Em Elaboracao','Atualizado','Em Revisao','Arquivado'), NOT NULL, DEFAULT 'Atualizado').
- `data_ultima_revisao` (DATE, NULL): Data do último parecer interdisciplinar.
- `cid_codigo` (VARCHAR(30), NULL): Código da CID-10/CID-11 (ex: "F84.0", "H54.2").
- `cid_descricao` (VARCHAR(255), NULL): Descrição textual do diagnóstico clínico.
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.
- Restrição de unicidade: `UNIQUE (estudante_id, ano_vigencia)`.

#### Tabela: `pei_barreiras`
Barreiras identificadas na avaliação funcional (relação 1:N com PEI).
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `pei_id` (BIGINT UNSIGNED, NOT NULL, FK -> `peis(id)` ON DELETE CASCADE): PEI de referência.
- `categoria` (ENUM('Sensorial','Comunicacional','Atitudinal','Metodológica','Arquitetônica'), NOT NULL).
- `descricao` (TEXT, NOT NULL): Descrição da barreira diagnosticada.

#### Tabela: `pei_tecnologias_assistivas`
Recursos e adaptações de acessibilidade prescritos.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `pei_id` (BIGINT UNSIGNED, NOT NULL, FK -> `peis(id)` ON DELETE CASCADE): PEI de referência.
- `nome_recurso` (VARCHAR(150), NOT NULL): Nome do instrumento (ex: "Time Timer", "Lupa portátil").
- `descricao_uso` (TEXT, NULL): Protocolo de utilização em sala de aula.

#### Tabela: `pei_adaptacoes`
Diretrizes práticas multidimensionais (relação 1:1 com PEI).
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `pei_id` (BIGINT UNSIGNED, NOT NULL, UNIQUE, FK -> `peis(id)` ON DELETE CASCADE): PEI associado.
- `metodologia` (TEXT, NULL): Estratégias de ensino diferenciadas.
- `avaliacao` (TEXT, NULL): Formatos adaptados de avaliação (tempo estendido, gravação oral).
- `acessibilidade_fisica` (TEXT, NULL): Ajustes ambientais (posicionamento de carteira, iluminação).
- `suporte_socioemocional` (TEXT, NULL): Estratégias de regulação e mediação.

#### Tabela: `pei_metas`
Metas de desenvolvimento e aprendizagem com acompanhamento contínuo.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `pei_id` (BIGINT UNSIGNED, NOT NULL, FK -> `peis(id)` ON DELETE CASCADE): PEI associado.
- `descricao_meta` (TEXT, NOT NULL): Meta pedagógica ou de autonomia a ser atingida.
- `prazo_estimado` (VARCHAR(100), NULL): Bimestre ou semestre limite.
- `status_meta` (ENUM('Nao Iniciada','Em Progresso','Atingida','Parcialmente Atingida'), NOT NULL, DEFAULT 'Em Progresso').
- `criterio_avaliacao` (TEXT, NULL): Indicadores mensuráveis de sucesso.
- `data_conclusao` (DATE, NULL): Data em que a meta foi formalmente alcançada.

---

### 4.5 Módulo 5: Planejamento Pedagógico & Desenho Universal para a Aprendizagem (DUA)

#### Tabela: `planejamentos`
Planos de aula modulares construídos no Estúdio de Planejamento.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `codigo_externo` (VARCHAR(64), UNIQUE, NOT NULL): Código amigável (ex: `'plan-01'`).
- `turma_id` (BIGINT UNSIGNED, NOT NULL, FK -> `turmas(id)` ON DELETE RESTRICT): Turma de destino.
- `autor_id` (BIGINT UNSIGNED, NOT NULL, FK -> `usuarios(id)` ON DELETE RESTRICT): Docente autor.
- `titulo` (VARCHAR(255), NOT NULL): Título da sequência didática.
- `componente_curricular` (VARCHAR(100), NOT NULL): Disciplina (ex: "Ciências da Natureza").
- `periodo_letivo` (VARCHAR(100), NOT NULL): Bimestre e semana de aplicação.
- `tipo_ciclo` (ENUM('Anual','Mensal','Semanal','PEI','Semanario'), NOT NULL, DEFAULT 'Semanal').
- `codigo_bncc` (VARCHAR(50), NULL): Código oficial de habilidade da BNCC (ex: "EF05CI02").
- `descricao_bncc` (TEXT, NULL): Descrição por extenso da habilidade.
- `duracao_total_minutos` (SMALLINT UNSIGNED, NOT NULL, DEFAULT 90): Tempo de aula estimado.
- `classificacao_inclusao` (VARCHAR(100), NOT NULL, DEFAULT 'Totalmente Adaptado (DUA)').
- `status` (ENUM('Rascunho','Em Execucao','Concluido','Arquivado'), NOT NULL, DEFAULT 'Em Execucao').
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `planejamento_estudantes_pei`
Associação N:N entre o plano de aula e os estudantes com PEI que possuem diferenciações ativas no plano.
- `planejamento_id` (BIGINT UNSIGNED, NOT NULL, FK -> `planejamentos(id)` ON DELETE CASCADE).
- `estudante_id` (BIGINT UNSIGNED, NOT NULL, FK -> `estudantes(id)` ON DELETE CASCADE).
- `PRIMARY KEY (planejamento_id, estudante_id)`.

#### Tabela: `planejamento_momentos`
Segmentação sequencial da aula em blocos DUA.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `planejamento_id` (BIGINT UNSIGNED, NOT NULL, FK -> `planejamentos(id)` ON DELETE CASCADE).
- `ordem_sequencia` (TINYINT UNSIGNED, NOT NULL): Posição ordinal do momento (1, 2, 3, etc.).
- `titulo` (VARCHAR(150), NOT NULL): Nome do momento (ex: "Acolhida & Ativação de Repertório").
- `tipo_momento` (ENUM('Acolhida','Introducao','Atividade Pratica','Exercicio / Fixacao','Fechamento'), NOT NULL).
- `duracao_minutos` (SMALLINT UNSIGNED, NOT NULL, DEFAULT 15): Duração prevista.
- `badge_color` (VARCHAR(50), NULL): Classe CSS visual de identificação DUA.
- `descricao` (TEXT, NOT NULL): Descrição metodológica de como o momento transcorre.

#### Tabela: `momento_atividades`
Checklist de atividades a serem desenvolvidas no momento.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `momento_id` (BIGINT UNSIGNED, NOT NULL, FK -> `planejamento_momentos(id)` ON DELETE CASCADE).
- `ordem` (TINYINT UNSIGNED, NOT NULL, DEFAULT 1): Ordem de execução.
- `descricao` (VARCHAR(255), NOT NULL): Descrição da ação discente/docente.
- `concluida` (BOOLEAN, NOT NULL, DEFAULT FALSE): Status de realização pelo professor.

#### Tabela: `momento_exercicios`
Fichas e versões de exercícios propostos para atender a múltiplos níveis.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `momento_id` (BIGINT UNSIGNED, NOT NULL, FK -> `planejamento_momentos(id)` ON DELETE CASCADE).
- `ordem` (TINYINT UNSIGNED, NOT NULL, DEFAULT 1): Posição da questão.
- `titulo` (VARCHAR(255), NOT NULL): Título ou enunciado sintético.
- `versao_tipo` (VARCHAR(50), NOT NULL, DEFAULT 'Regular'): Versão diferenciada (ex: "Versão Adaptada B", "Versão C 22pt").

#### Tabela: `momento_pedidos_agenda`
Solicitações e agendamentos de mediação com a equipe multidisciplinar.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `momento_id` (BIGINT UNSIGNED, NOT NULL, FK -> `planejamento_momentos(id)` ON DELETE CASCADE).
- `tipo_solicitacao` (ENUM('AEE','Laboratorio','Agenda / Diario','Sala de Recursos'), NOT NULL).
- `descricao` (VARCHAR(255), NOT NULL): Detalhamento do suporte requerido.
- `status_atendimento` (ENUM('Pendente','Confirmado','Realizado'), NOT NULL, DEFAULT 'Pendente').

---

### 4.6 Módulo 6: Central GED & Recursos Acessíveis

#### Tabela: `ged_recursos`
Biblioteca e repositório centralizado de arquivos didáticos acessíveis.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `codigo_externo` (VARCHAR(64), UNIQUE, NOT NULL): Código amigável (ex: `'ged-01'`).
- `autor_id` (BIGINT UNSIGNED, NOT NULL, FK -> `usuarios(id)` ON DELETE RESTRICT): Criador do material.
- `escola_id` (BIGINT UNSIGNED, NOT NULL, FK -> `escolas(id)` ON DELETE CASCADE): Escola mantenedora.
- `categoria` (VARCHAR(100), NOT NULL): Categoria DUA (Recursos Visuais & CAA, Templates, Avaliações).
- `titulo` (VARCHAR(255), NOT NULL): Título do material.
- `formato` (VARCHAR(50), NOT NULL): Extensão/tipo (PDF, SVG, DOCX, XLSX).
- `tag_inclusao` (VARCHAR(100), NOT NULL): Público-alvo prioritário (ex: "TEA / Socioemocional", "Baixa Visão").
- `url_arquivo` (VARCHAR(255), NOT NULL): Caminho no armazenamento local ou em nuvem (S3/GCS).
- `tamanho_bytes` (BIGINT UNSIGNED, NOT NULL, DEFAULT 0): Tamanho do arquivo em bytes.
- `total_downloads` (INT UNSIGNED, NOT NULL, DEFAULT 0): Métrica de reuso pedagógico.
- `diretrizes_aplicacao` (TEXT, NULL): Recomendações pedagógicas de mediação com o material.
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

---

### 4.7 Módulo 7: Acompanhamento Pedagógico & Timelines

#### Tabela: `acompanhamento_registros`
Feed contínuo de anotações formativas, observações comportamentais e intervenções.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `codigo_externo` (VARCHAR(64), UNIQUE, NOT NULL): Código amigável (ex: `'mon-01'`).
- `turma_id` (BIGINT UNSIGNED, NOT NULL, FK -> `turmas(id)` ON DELETE CASCADE): Turma do evento.
- `estudante_id` (BIGINT UNSIGNED, NULL, FK -> `estudantes(id)` ON DELETE SET NULL): Aluno monitorado (se evento individual).
- `autor_id` (BIGINT UNSIGNED, NOT NULL, FK -> `usuarios(id)` ON DELETE RESTRICT): Docente registrador.
- `data_registro` (DATE, NOT NULL): Data da observação em sala.
- `tipo_registro` (ENUM('Intervencao em Sala','Acompanhamento Especializado','Observacao Comportamental','Registro Coletivo'), NOT NULL).
- `titulo` (VARCHAR(255), NOT NULL): Síntese do registro.
- `conteudo` (TEXT, NOT NULL): Relatório descritivo detalhado do que funcionou ou demanda ajuste.
- `status_evolucao` (ENUM('Meta Atingida','Em Ajuste','Progresso Notavel','Em Observacao'), NOT NULL, DEFAULT 'Em Observacao').
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `acompanhamento_adaptacoes`
Associação das estratégias DUA aplicadas no momento do registro (relação 1:N).
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `registro_id` (BIGINT UNSIGNED, NOT NULL, FK -> `acompanhamento_registros(id)` ON DELETE CASCADE).
- `descricao_adaptacao` (VARCHAR(255), NOT NULL): Estratégia executada (ex: "Time Timer 20min", "Fonte 22pt").

---

### 4.8 Módulo 8: Portais, Dúvidas & Fórum PEI

#### Tabela: `forum_topicos`
Tópicos de debate interdisciplinar e apoio às famílias.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `codigo_externo` (VARCHAR(64), UNIQUE, NOT NULL): Código amigável (ex: `'thread-01'`).
- `turma_id` (BIGINT UNSIGNED, NOT NULL, FK -> `turmas(id)` ON DELETE CASCADE): Turma de contexto.
- `estudante_id` (BIGINT UNSIGNED, NULL, FK -> `estudantes(id)` ON DELETE SET NULL): Aluno objeto do debate.
- `autor_id` (BIGINT UNSIGNED, NOT NULL, FK -> `usuarios(id)` ON DELETE RESTRICT): Criador do tópico.
- `titulo` (VARCHAR(255), NOT NULL): Título ou dúvida central levantada.
- `contexto_estudante_label` (VARCHAR(150), NULL): Rótulo visual sintetizado (ex: "Lucas Gabriel (5º Ano A)").
- `status` (ENUM('Aberto','Resolvido','Em Discussao'), NOT NULL, DEFAULT 'Aberto').
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `forum_topico_tags`
Palavras-chave e tags temáticas de categorização do tópico.
- `topico_id` (BIGINT UNSIGNED, NOT NULL, FK -> `forum_topicos(id)` ON DELETE CASCADE).
- `tag` (VARCHAR(50), NOT NULL): Nome da tag (ex: "TEA", "Estratégia DUA", "Baixa Visão").
- Chave primária composta: `PRIMARY KEY (topico_id, tag)`.

#### Tabela: `forum_mensagens`
Respostas e mensagens que compõem o diálogo multiprofissional.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `topico_id` (BIGINT UNSIGNED, NOT NULL, FK -> `forum_topicos(id)` ON DELETE CASCADE).
- `autor_id` (BIGINT UNSIGNED, NOT NULL, FK -> `usuarios(id)` ON DELETE RESTRICT).
- `papel_autor` (VARCHAR(100), NOT NULL): Papel contextual no diálogo (ex: "Professora Regente", "Especialista AEE", "Responsável").
- `mensagem` (TEXT, NOT NULL): Conteúdo textual da manifestação.
- `created_at` (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP).

---

### 4.9 Módulo 9: Copiloto IA (JESS)

#### Tabela: `ia_conversas`
Sessões de interação com o Copiloto Pedagógico inteligente.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `usuario_id` (BIGINT UNSIGNED, NOT NULL, FK -> `usuarios(id)` ON DELETE CASCADE).
- `titulo` (VARCHAR(255), NOT NULL): Título sintetizado da sessão de conversa.
- `categoria` (VARCHAR(100), NOT NULL, DEFAULT 'Geral'): Rótulo temático (ex: "DUA / TEA").
- `created_at` / `updated_at` (TIMESTAMP): Auditoria temporal.

#### Tabela: `ia_mensagens`
Mensagens trocadas entre usuário e inteligência artificial.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `conversa_id` (BIGINT UNSIGNED, NOT NULL, FK -> `ia_conversas(id)` ON DELETE CASCADE).
- `remetente` (ENUM('user','jess'), NOT NULL): Emissor da mensagem.
- `texto` (TEXT, NOT NULL): Conteúdo da resposta ou do prompt.
- `card_data_json` (JSON, NULL): Estrutura JSON com sugestões interativas de rotas DUA (podendo ser injetadas diretamente no plano).
- `created_at` (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP).

---

### 4.10 Módulo 10: Auditoria e Conformidade LGPD

#### Tabela: `auditoria_logs`
Trilha de auditoria e segurança contra vazamento ou manipulação indevida de dados de menores e laudos clínicos.
- `id` (BIGINT UNSIGNED, PK, AUTO_INCREMENT): Identificador interno.
- `usuario_id` (BIGINT UNSIGNED, NULL, FK -> `usuarios(id)` ON DELETE SET NULL): Autor da ação.
- `acao` (VARCHAR(100), NOT NULL): Ação executada (ex: "ACESSO_PEI_SENSIVEL", "ALTERACAO_DIAGNOSTICO").
- `tabela_afetada` (VARCHAR(50), NOT NULL): Nome da tabela manipulada.
- `registro_id` (BIGINT UNSIGNED, NOT NULL): ID do registro afetado.
- `detalhes_json` (JSON, NULL): Snapshot dos dados modificados ou motivo do acesso.
- `ip_origem` (VARCHAR(45), NULL): Endereço IP do solicitante (IPv4/IPv6).
- `created_at` (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP).

---

## 5. Regras de Negócio e Integridade Referencial

1. **Vigência Anual do PEI**: Cada estudante só pode ter **um único PEI ativo por ano letivo**, garantido pela constraint de unicidade:
   ```sql
   CONSTRAINT uk_peis_estudante_ano UNIQUE (estudante_id, ano_vigencia)
   ```
2. **Exclusão de Registros Pai**:
   - A exclusão de um estudante remove em cascata (`ON DELETE CASCADE`) suas barreiras, tecnologias assistivas, metas e vínculos com o PEI.
   - A exclusão de uma turma **não** remove os estudantes em cascata; adota-se `ON DELETE RESTRICT` para evitar a perda acidental de prontuários escolares históricos.
3. **Indexação Estratégica**:
   - Criação de índices dedicados nas chaves de busca mais frequentes no front-end (`turma_id`, `ano_letivo`, `possui_necessidades_especificas`, `periodo_letivo`), otimizando consultas agregadas do Dashboard e linhas do tempo.

---

## 6. Conformidade com a LGPD e Segurança de Dados Sensíveis

De acordo com o Art. 5º, inciso II, e Art. 14 da **Lei Geral de Proteção de Dados (Lei nº 13.709/2018)**:
- Informações sobre deficiência, saúde mental, CIDs e prescrições pedagógicas de crianças e adolescentes são consideradas **dados pessoais sensíveis**.
- O modelo implementa o princípio do menor privilégio: os dados de contato dos responsáveis ficam segregados em tabela própria (`responsaveis`), as credenciais de autenticação são criptografadas (`senha_hash`), e qualquer acesso aos relatórios do PEI pode ser monitorado pela tabela `auditoria_logs`.

---

## 7. Script DDL de Criação de Tabelas (`schema.sql`)

O script DDL completo está gravado fisicamente em:  
`c:\TCC - DEV\PlannerIA_TCC\database\schema.sql`

---

## 8. Script DML de População Inicial (`seeds.sql`)

O script com toda a base de demonstração sincronizada com o front-end está gravado fisicamente em:  
`c:\TCC - DEV\PlannerIA_TCC\database\seeds.sql`

---

## 9. Guia de Execução e Testes

### Execução via Linha de Comando (PowerShell / Terminal)
```powershell
# 1. Conectar ao MySQL e criar a estrutura do banco de dados
Get-Content "c:\TCC - DEV\PlannerIA_TCC\database\schema.sql" | mysql -u root -p

# 2. Executar a carga de dados iniciais de teste (seeds)
Get-Content "c:\TCC - DEV\PlannerIA_TCC\database\seeds.sql" | mysql -u root -p
```

### Execução via Ferramenta Gráfica (MySQL Workbench / DBeaver / HeidiSQL)
1. Conecte-se ao seu servidor MySQL local (ex: porta `3306`).
2. Vá em **File -> Open SQL Script...** e selecione o arquivo `schema.sql`.
3. Clique no ícone de **Raio (Execute)** ou pressione `Ctrl + Shift + Enter`.
4. Repita a operação com o arquivo `seeds.sql`.
5. Atualize a listagem de schemas: o banco `bussola_db` estará criado com todas as 24 tabelas e os dados de teste já populados!
