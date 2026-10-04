-- =============================================================================
-- PROJETO: BÚSSOLA - Plataforma para Planejamentos Educacionais Adaptativos (TCC)
-- ARQUIVO: schema.sql (DDL - Definição de Estrutura de Dados)
-- SGBD ALVO: MySQL 8.0+
-- PADRÃO DE CHARSET: utf8mb4
-- COLLATION: utf8mb4_unicode_ci
-- NORMALIZAÇÃO: 3ª Forma Normal (3FN)
-- =============================================================================

CREATE DATABASE IF NOT EXISTS bussola_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE bussola_db;

SET FOREIGN_KEY_CHECKS = 0;

-- -----------------------------------------------------------------------------
-- LIMPEZA CONTROLADA DE TABELAS (DROP NA ORDEM INVERSA DE DEPENDÊNCIA)
-- -----------------------------------------------------------------------------
DROP TABLE IF EXISTS auditoria_logs;
DROP TABLE IF EXISTS ia_mensagens;
DROP TABLE IF EXISTS ia_conversas;
DROP TABLE IF EXISTS forum_mensagens;
DROP TABLE IF EXISTS forum_topico_tags;
DROP TABLE IF EXISTS forum_topicos;
DROP TABLE IF EXISTS acompanhamento_adaptacoes;
DROP TABLE IF EXISTS acompanhamento_registros;
DROP TABLE IF EXISTS ged_recursos;
DROP TABLE IF EXISTS momento_pedidos_agenda;
DROP TABLE IF EXISTS momento_exercicios;
DROP TABLE IF EXISTS momento_atividades;
DROP TABLE IF EXISTS planejamento_momentos;
DROP TABLE IF EXISTS planejamento_estudantes_pei;
DROP TABLE IF EXISTS planejamentos;
DROP TABLE IF EXISTS pei_metas;
DROP TABLE IF EXISTS pei_adaptacoes;
DROP TABLE IF EXISTS pei_tecnologias_assistivas;
DROP TABLE IF EXISTS pei_barreiras;
DROP TABLE IF EXISTS peis;
DROP TABLE IF EXISTS estudante_responsaveis;
DROP TABLE IF EXISTS responsaveis;
DROP TABLE IF EXISTS estudantes;
DROP TABLE IF EXISTS turma_professores;
DROP TABLE IF EXISTS turmas;
DROP TABLE IF EXISTS usuario_areas;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS escolas;

SET FOREIGN_KEY_CHECKS = 1;

-- =============================================================================
-- MÓDULO 1: INSTITUCIONAL, AUTENTICAÇÃO E PERFIS DE ACESSO
-- =============================================================================

CREATE TABLE escolas (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  uuid CHAR(36) NOT NULL UNIQUE,
  nome VARCHAR(255) NOT NULL,
  codigo_inep VARCHAR(20) UNIQUE NULL,
  rede_ensino ENUM('Municipal', 'Estadual', 'Federal', 'Privada') NOT NULL DEFAULT 'Municipal',
  cidade VARCHAR(100) NOT NULL,
  estado CHAR(2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Instituições de ensino cadastradas no sistema';

CREATE TABLE usuarios (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  uuid CHAR(36) NOT NULL UNIQUE,
  escola_id BIGINT UNSIGNED NULL,
  nome VARCHAR(150) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  senha_hash VARCHAR(255) NOT NULL,
  cargo_principal VARCHAR(100) NOT NULL DEFAULT 'Professora Regente',
  avatar_url VARCHAR(255) NULL,
  ativo BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_usuarios_escola 
    FOREIGN KEY (escola_id) REFERENCES escolas(id) 
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Docentes, especialistas AEE, gestores e responsáveis';

CREATE TABLE usuario_areas (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  usuario_id BIGINT UNSIGNED NOT NULL,
  area_nome VARCHAR(100) NOT NULL,
  CONSTRAINT fk_usuario_areas_usuario 
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Áreas de formação e atuação dos professores cadastrados';

-- =============================================================================
-- MÓDULO 2: GESTÃO DE TURMAS E CORPO DOCENTE
-- =============================================================================

CREATE TABLE turmas (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  codigo_externo VARCHAR(64) NOT NULL UNIQUE,
  escola_id BIGINT UNSIGNED NOT NULL,
  nome VARCHAR(100) NOT NULL,
  ano_letivo SMALLINT UNSIGNED NOT NULL,
  etapa_ensino VARCHAR(100) NOT NULL DEFAULT 'Ensino Fundamental I',
  turno ENUM('Matutino', 'Vespertino', 'Noturno', 'Integral') NOT NULL,
  sala_ambiente VARCHAR(100) NOT NULL,
  capacidade_estudantes SMALLINT UNSIGNED NOT NULL DEFAULT 30,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_turmas_escola 
    FOREIGN KEY (escola_id) REFERENCES escolas(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Turmas regulares da instituição escolar';

CREATE TABLE turma_professores (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  turma_id BIGINT UNSIGNED NOT NULL,
  usuario_id BIGINT UNSIGNED NOT NULL,
  funcao VARCHAR(100) NOT NULL,
  CONSTRAINT fk_turma_prof_turma 
    FOREIGN KEY (turma_id) REFERENCES turmas(id) 
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_turma_prof_usuario 
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) 
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT uk_turma_prof_funcao UNIQUE (turma_id, usuario_id, funcao)
) ENGINE=InnoDB COMMENT='Associação N:N de professores e especialistas com turmas lecionadas';

-- =============================================================================
-- MÓDULO 3: ESTUDANTES E RESPONSÁVEIS
-- =============================================================================

CREATE TABLE estudantes (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  codigo_externo VARCHAR(64) NOT NULL UNIQUE,
  turma_id BIGINT UNSIGNED NOT NULL,
  escola_id BIGINT UNSIGNED NOT NULL,
  matricula VARCHAR(50) UNIQUE NULL,
  nome_completo VARCHAR(150) NOT NULL,
  nome_social VARCHAR(150) NULL,
  data_nascimento DATE NOT NULL,
  alergias_restricoes TEXT NULL,
  possui_necessidades_especificas BOOLEAN NOT NULL DEFAULT FALSE,
  perfil_inclusivo VARCHAR(150) NOT NULL DEFAULT 'Desenvolvimento Típico',
  status_matricula ENUM('Ativo', 'Transferido', 'Concluído') NOT NULL DEFAULT 'Ativo',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_estudantes_turma 
    FOREIGN KEY (turma_id) REFERENCES turmas(id) 
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_estudantes_escola 
    FOREIGN KEY (escola_id) REFERENCES escolas(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Estudantes matriculados, regulares e público-alvo da educação inclusiva';

CREATE TABLE responsaveis (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  usuario_id BIGINT UNSIGNED NULL,
  nome_completo VARCHAR(150) NOT NULL,
  grau_parentesco VARCHAR(50) NOT NULL,
  telefone VARCHAR(30) NOT NULL,
  email VARCHAR(150) NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_responsaveis_usuario 
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) 
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Pais, mães e tutores legais dos estudantes';

CREATE TABLE estudante_responsaveis (
  estudante_id BIGINT UNSIGNED NOT NULL,
  responsavel_id BIGINT UNSIGNED NOT NULL,
  principal_contato BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (estudante_id, responsavel_id),
  CONSTRAINT fk_est_resp_estudante 
    FOREIGN KEY (estudante_id) REFERENCES estudantes(id) 
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_est_resp_responsavel 
    FOREIGN KEY (responsavel_id) REFERENCES responsaveis(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Vínculo N:N entre estudantes e seus responsáveis legais';

-- =============================================================================
-- MÓDULO 4: PLANO EDUCACIONAL INDIVIDUALIZADO (PEI)
-- =============================================================================

CREATE TABLE peis (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  estudante_id BIGINT UNSIGNED NOT NULL,
  ano_vigencia SMALLINT UNSIGNED NOT NULL,
  versao VARCHAR(20) NOT NULL DEFAULT '1.0',
  status ENUM('Em Elaboracao', 'Atualizado', 'Em Revisao', 'Arquivado') NOT NULL DEFAULT 'Atualizado',
  data_ultima_revisao DATE NULL,
  cid_codigo VARCHAR(30) NULL,
  cid_descricao VARCHAR(255) NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_peis_estudante 
    FOREIGN KEY (estudante_id) REFERENCES estudantes(id) 
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT uk_peis_estudante_ano UNIQUE (estudante_id, ano_vigencia)
) ENGINE=InnoDB COMMENT='Registro e governança do Plano Educacional Individualizado do aluno';

CREATE TABLE pei_barreiras (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  pei_id BIGINT UNSIGNED NOT NULL,
  categoria ENUM('Sensorial', 'Comunicacional', 'Atitudinal', 'Metodológica', 'Arquitetônica') NOT NULL DEFAULT 'Sensorial',
  descricao TEXT NOT NULL,
  CONSTRAINT fk_pei_barreiras_pei 
    FOREIGN KEY (pei_id) REFERENCES peis(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Barreiras de aprendizagem diagnosticadas na avaliação biopsicossocial';

CREATE TABLE pei_tecnologias_assistivas (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  pei_id BIGINT UNSIGNED NOT NULL,
  nome_recurso VARCHAR(150) NOT NULL,
  descricao_uso TEXT NULL,
  CONSTRAINT fk_pei_tec_pei 
    FOREIGN KEY (pei_id) REFERENCES peis(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Recursos assistivos prescritos (Time Timer, pranchas CAA, lupas, abafadores)';

CREATE TABLE pei_adaptacoes (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  pei_id BIGINT UNSIGNED NOT NULL UNIQUE,
  metodologia TEXT NULL,
  avaliacao TEXT NULL,
  acessibilidade_fisica TEXT NULL,
  suporte_socioemocional TEXT NULL,
  CONSTRAINT fk_pei_adaptacoes_pei 
    FOREIGN KEY (pei_id) REFERENCES peis(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Matriz multidimensional de adaptações pedagógicas';

CREATE TABLE pei_metas (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  pei_id BIGINT UNSIGNED NOT NULL,
  descricao_meta TEXT NOT NULL,
  prazo_estimado VARCHAR(100) NULL,
  status_meta ENUM('Nao Iniciada', 'Em Progresso', 'Atingida', 'Parcialmente Atingida') NOT NULL DEFAULT 'Em Progresso',
  criterio_avaliacao TEXT NULL,
  data_conclusao DATE NULL,
  CONSTRAINT fk_pei_metas_pei 
    FOREIGN KEY (pei_id) REFERENCES peis(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Metas individualizadas com critérios de avaliação formativa';

-- =============================================================================
-- MÓDULO 5: PLANEJAMENTO PEDAGÓGICO & MOMENTOS DUA
-- =============================================================================

CREATE TABLE planejamentos (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  codigo_externo VARCHAR(64) NOT NULL UNIQUE,
  turma_id BIGINT UNSIGNED NOT NULL,
  autor_id BIGINT UNSIGNED NOT NULL,
  titulo VARCHAR(255) NOT NULL,
  componente_curricular VARCHAR(100) NOT NULL,
  periodo_letivo VARCHAR(100) NOT NULL,
  tipo_ciclo ENUM('Anual', 'Mensal', 'Semanal', 'PEI', 'Semanario') NOT NULL DEFAULT 'Semanal',
  codigo_bncc VARCHAR(50) NULL,
  descricao_bncc TEXT NULL,
  duracao_total_minutos SMALLINT UNSIGNED NOT NULL DEFAULT 90,
  classificacao_inclusao VARCHAR(100) NOT NULL DEFAULT 'Totalmente Adaptado (DUA)',
  status ENUM('Rascunho', 'Em Execucao', 'Concluido', 'Arquivado') NOT NULL DEFAULT 'Em Execucao',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_planejamentos_turma 
    FOREIGN KEY (turma_id) REFERENCES turmas(id) 
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_planejamentos_autor 
    FOREIGN KEY (autor_id) REFERENCES usuarios(id) 
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Planos de aula estruturados conforme DUA e BNCC';

CREATE TABLE planejamento_estudantes_pei (
  planejamento_id BIGINT UNSIGNED NOT NULL,
  estudante_id BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (planejamento_id, estudante_id),
  CONSTRAINT fk_plan_est_planejamento 
    FOREIGN KEY (planejamento_id) REFERENCES planejamentos(id) 
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_plan_est_estudante 
    FOREIGN KEY (estudante_id) REFERENCES estudantes(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Estudantes com PEI contemplados diretamente nas adaptações do plano';

CREATE TABLE planejamento_momentos (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  planejamento_id BIGINT UNSIGNED NOT NULL,
  ordem_sequencia TINYINT UNSIGNED NOT NULL,
  titulo VARCHAR(150) NOT NULL,
  tipo_momento ENUM('Acolhida', 'Introducao', 'Atividade Pratica', 'Exercicio / Fixacao', 'Fechamento') NOT NULL,
  duracao_minutos SMALLINT UNSIGNED NOT NULL DEFAULT 15,
  badge_color VARCHAR(50) NULL,
  descricao TEXT NOT NULL,
  CONSTRAINT fk_plan_momentos_plan 
    FOREIGN KEY (planejamento_id) REFERENCES planejamentos(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Momentos didáticos estruturados da rotina da aula';

CREATE TABLE momento_atividades (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  momento_id BIGINT UNSIGNED NOT NULL,
  ordem TINYINT UNSIGNED NOT NULL DEFAULT 1,
  descricao VARCHAR(255) NOT NULL,
  concluida BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT fk_momento_ativ_momento 
    FOREIGN KEY (momento_id) REFERENCES planejamento_momentos(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Checklist de atividades para cada momento da aula';

CREATE TABLE momento_exercicios (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  momento_id BIGINT UNSIGNED NOT NULL,
  ordem TINYINT UNSIGNED NOT NULL DEFAULT 1,
  titulo VARCHAR(255) NOT NULL,
  versao_tipo VARCHAR(50) NOT NULL DEFAULT 'Regular',
  CONSTRAINT fk_momento_exer_momento 
    FOREIGN KEY (momento_id) REFERENCES planejamento_momentos(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Fichas e versões de exercícios adaptados (Regular, Versão B, Versão C)';

CREATE TABLE momento_pedidos_agenda (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  momento_id BIGINT UNSIGNED NOT NULL,
  tipo_solicitacao ENUM('AEE', 'Laboratorio', 'Agenda / Diario', 'Sala de Recursos') NOT NULL,
  descricao VARCHAR(255) NOT NULL,
  status_atendimento ENUM('Pendente', 'Confirmado', 'Realizado') NOT NULL DEFAULT 'Pendente',
  CONSTRAINT fk_momento_agenda_momento 
    FOREIGN KEY (momento_id) REFERENCES planejamento_momentos(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Solicitações para a rede multiprofissional e espaços pedagógicos';

-- =============================================================================
-- MÓDULO 6: CENTRAL GED (RECURSOS PEDAGÓGICOS ACESSÍVEIS)
-- =============================================================================

CREATE TABLE ged_recursos (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  codigo_externo VARCHAR(64) NOT NULL UNIQUE,
  autor_id BIGINT UNSIGNED NOT NULL,
  escola_id BIGINT UNSIGNED NOT NULL,
  categoria VARCHAR(100) NOT NULL,
  titulo VARCHAR(255) NOT NULL,
  formato VARCHAR(50) NOT NULL,
  tag_inclusao VARCHAR(100) NOT NULL,
  url_arquivo VARCHAR(255) NOT NULL,
  tamanho_bytes BIGINT UNSIGNED NOT NULL DEFAULT 0,
  total_downloads INT UNSIGNED NOT NULL DEFAULT 0,
  diretrizes_aplicacao TEXT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_ged_autor 
    FOREIGN KEY (autor_id) REFERENCES usuarios(id) 
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_ged_escola 
    FOREIGN KEY (escola_id) REFERENCES escolas(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Biblioteca digital de recursos pedagógicos acessíveis e templates DUA';

-- =============================================================================
-- MÓDULO 7: ACOMPANHAMENTO PEDAGÓGICO & TIMELINES
-- =============================================================================

CREATE TABLE acompanhamento_registros (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  codigo_externo VARCHAR(64) NOT NULL UNIQUE,
  turma_id BIGINT UNSIGNED NOT NULL,
  estudante_id BIGINT UNSIGNED NULL,
  autor_id BIGINT UNSIGNED NOT NULL,
  data_registro DATE NOT NULL,
  tipo_registro ENUM('Intervencao em Sala', 'Acompanhamento Especializado', 'Observacao Comportamental', 'Registro Coletivo') NOT NULL,
  titulo VARCHAR(255) NOT NULL,
  conteudo TEXT NOT NULL,
  status_evolucao ENUM('Meta Atingida', 'Em Ajuste', 'Progresso Notavel', 'Em Observacao') NOT NULL DEFAULT 'Em Observacao',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_acomp_turma 
    FOREIGN KEY (turma_id) REFERENCES turmas(id) 
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_acomp_estudante 
    FOREIGN KEY (estudante_id) REFERENCES estudantes(id) 
    ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT fk_acomp_autor 
    FOREIGN KEY (autor_id) REFERENCES usuarios(id) 
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Histórico contínuo de intervenções, avanços e evidências pedagógicas';

CREATE TABLE acompanhamento_adaptacoes (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  registro_id BIGINT UNSIGNED NOT NULL,
  descricao_adaptacao VARCHAR(255) NOT NULL,
  CONSTRAINT fk_acomp_adap_registro 
    FOREIGN KEY (registro_id) REFERENCES acompanhamento_registros(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Estratégias adaptativas aplicadas no evento de monitoramento';

-- =============================================================================
-- MÓDULO 8: PORTAIS, DÚVIDAS & FÓRUM PEI
-- =============================================================================

CREATE TABLE forum_topicos (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  codigo_externo VARCHAR(64) NOT NULL UNIQUE,
  turma_id BIGINT UNSIGNED NOT NULL,
  estudante_id BIGINT UNSIGNED NULL,
  autor_id BIGINT UNSIGNED NOT NULL,
  titulo VARCHAR(255) NOT NULL,
  contexto_estudante_label VARCHAR(150) NULL,
  status ENUM('Aberto', 'Resolvido', 'Em Discussao') NOT NULL DEFAULT 'Aberto',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_forum_turma 
    FOREIGN KEY (turma_id) REFERENCES turmas(id) 
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_forum_estudante 
    FOREIGN KEY (estudante_id) REFERENCES estudantes(id) 
    ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT fk_forum_autor 
    FOREIGN KEY (autor_id) REFERENCES usuarios(id) 
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Tópicos de alinhamento interdisciplinar entre regente, AEE e responsáveis';

CREATE TABLE forum_topico_tags (
  topico_id BIGINT UNSIGNED NOT NULL,
  tag VARCHAR(50) NOT NULL,
  PRIMARY KEY (topico_id, tag),
  CONSTRAINT fk_forum_tags_topico 
    FOREIGN KEY (topico_id) REFERENCES forum_topicos(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Tags temáticas de categorização dos tópicos do fórum';

CREATE TABLE forum_mensagens (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  topico_id BIGINT UNSIGNED NOT NULL,
  autor_id BIGINT UNSIGNED NOT NULL,
  papel_autor VARCHAR(100) NOT NULL,
  mensagem TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_forum_msg_topico 
    FOREIGN KEY (topico_id) REFERENCES forum_topicos(id) 
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_forum_msg_autor 
    FOREIGN KEY (autor_id) REFERENCES usuarios(id) 
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Mensagens e orientações trocadas no fórum de mediação';

-- =============================================================================
-- MÓDULO 9: COPILOTO IA JESS (ASSISTENTE INTELIGENTE)
-- =============================================================================

CREATE TABLE ia_conversas (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  usuario_id BIGINT UNSIGNED NOT NULL,
  titulo VARCHAR(255) NOT NULL,
  categoria VARCHAR(100) NOT NULL DEFAULT 'Geral',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_ia_conversas_usuario 
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Sessões de conversa mantidas com o Copiloto Pedagógico JESS';

CREATE TABLE ia_mensagens (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  conversa_id BIGINT UNSIGNED NOT NULL,
  remetente ENUM('user', 'jess') NOT NULL,
  texto TEXT NOT NULL,
  card_data_json JSON NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_ia_msg_conversa 
    FOREIGN KEY (conversa_id) REFERENCES ia_conversas(id) 
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Histórico de mensagens e cartões de sugestão estruturada da IA';

-- =============================================================================
-- MÓDULO 10: AUDITORIA & SEGURANÇA (CONFORMIDADE LGPD)
-- =============================================================================

CREATE TABLE auditoria_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  usuario_id BIGINT UNSIGNED NULL,
  acao VARCHAR(100) NOT NULL,
  tabela_afetada VARCHAR(50) NOT NULL,
  registro_id BIGINT UNSIGNED NOT NULL,
  detalhes_json JSON NULL,
  ip_origem VARCHAR(45) NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_audit_usuario 
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) 
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Trilha de auditoria para operações sensíveis e conformidade com a LGPD';

-- =============================================================================
-- ÍNDICES E OTIMIZAÇÕES DE CONSULTA
-- =============================================================================
CREATE INDEX idx_usuarios_email ON usuarios(email);
CREATE INDEX idx_turmas_escola ON turmas(escola_id);
CREATE INDEX idx_turmas_ano ON turmas(ano_letivo);
CREATE INDEX idx_estudantes_turma ON estudantes(turma_id);
CREATE INDEX idx_estudantes_especiais ON estudantes(possui_necessidades_especificas);
CREATE INDEX idx_peis_estudante ON peis(estudante_id);
CREATE INDEX idx_peis_status ON peis(status);
CREATE INDEX idx_planejamentos_turma ON planejamentos(turma_id);
CREATE INDEX idx_planejamentos_periodo ON planejamentos(periodo_letivo);
CREATE INDEX idx_planejamentos_autor ON planejamentos(autor_id);
CREATE INDEX idx_momentos_plan ON planejamento_momentos(planejamento_id);
CREATE INDEX idx_acomp_turma ON acompanhamento_registros(turma_id);
CREATE INDEX idx_acomp_estudante ON acompanhamento_registros(estudante_id);
CREATE INDEX idx_forum_topico ON forum_mensagens(topico_id);
CREATE INDEX idx_ia_msg_conversa ON ia_mensagens(conversa_id);
