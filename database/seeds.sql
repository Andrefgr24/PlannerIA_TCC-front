-- =============================================================================
-- PROJETO: BÚSSOLA - Plataforma para Planejamentos Educacionais Adaptativos (TCC)
-- ARQUIVO: seeds.sql (DML - Carga de Dados Iniciais de Demonstração)
-- SGBD ALVO: MySQL 8.0+
-- SINCRONIZAÇÃO: Alinhado integralmente com o front-end (mockData.js)
-- =============================================================================

USE bussola_db;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE auditoria_logs;
TRUNCATE TABLE ia_mensagens;
TRUNCATE TABLE ia_conversas;
TRUNCATE TABLE forum_mensagens;
TRUNCATE TABLE forum_topico_tags;
TRUNCATE TABLE forum_topicos;
TRUNCATE TABLE acompanhamento_adaptacoes;
TRUNCATE TABLE acompanhamento_registros;
TRUNCATE TABLE ged_recursos;
TRUNCATE TABLE momento_pedidos_agenda;
TRUNCATE TABLE momento_exercicios;
TRUNCATE TABLE momento_atividades;
TRUNCATE TABLE planejamento_momentos;
TRUNCATE TABLE planejamento_estudantes_pei;
TRUNCATE TABLE planejamentos;
TRUNCATE TABLE pei_metas;
TRUNCATE TABLE pei_adaptacoes;
TRUNCATE TABLE pei_tecnologias_assistivas;
TRUNCATE TABLE pei_barreiras;
TRUNCATE TABLE peis;
TRUNCATE TABLE estudante_responsaveis;
TRUNCATE TABLE responsaveis;
TRUNCATE TABLE estudantes;
TRUNCATE TABLE turma_professores;
TRUNCATE TABLE turmas;
TRUNCATE TABLE usuario_areas;
TRUNCATE TABLE usuarios;
TRUNCATE TABLE escolas;

SET FOREIGN_KEY_CHECKS = 1;

-- -----------------------------------------------------------------------------
-- 1. ESCOLAS & USUÁRIOS
-- -----------------------------------------------------------------------------
INSERT INTO escolas (id, uuid, nome, codigo_inep, rede_ensino, cidade, estado) VALUES
(1, UUID(), 'Escola Municipal Paulo Freire', '35012345', 'Municipal', 'São Paulo', 'SP');

INSERT INTO usuarios (id, uuid, escola_id, nome, email, senha_hash, cargo_principal, avatar_url, ativo) VALUES
(1, UUID(), 1, 'Profa. Kero Albuquerque', 'kero.albuquerque@escola.com.br', '$2y$10$TKh8H1.PfQx37YgCzwiKb.KjNyWgaHb9cbcoQgdIVFlYg7B77UdFm', 'Polivalente / Regente', NULL, TRUE),
(2, UUID(), 1, 'Prof. Marcos Vinícius', 'marcos.vinicius@escola.com.br', '$2y$10$TKh8H1.PfQx37YgCzwiKb.KjNyWgaHb9cbcoQgdIVFlYg7B77UdFm', 'Especialista AEE', NULL, TRUE),
(3, UUID(), 1, 'Profa. Juliana Rios', 'juliana.rios@escola.com.br', '$2y$10$TKh8H1.PfQx37YgCzwiKb.KjNyWgaHb9cbcoQgdIVFlYg7B77UdFm', 'Polivalente / Regente', NULL, TRUE),
(4, UUID(), 1, 'Prof. Daniel Siqueira', 'daniel.siqueira@escola.com.br', '$2y$10$TKh8H1.PfQx37YgCzwiKb.KjNyWgaHb9cbcoQgdIVFlYg7B77UdFm', 'Ciências da Natureza', NULL, TRUE),
(5, UUID(), 1, 'Profa. Larissa Neves', 'larissa.neves@escola.com.br', '$2y$10$TKh8H1.PfQx37YgCzwiKb.KjNyWgaHb9cbcoQgdIVFlYg7B77UdFm', 'Apoio Psicopedagógico', NULL, TRUE),
(6, UUID(), 1, 'Mariana Silva Oliveira', 'mariana.oliveira@familia.com.br', '$2y$10$TKh8H1.PfQx37YgCzwiKb.KjNyWgaHb9cbcoQgdIVFlYg7B77UdFm', 'Responsável Legal', NULL, TRUE);

INSERT INTO usuario_areas (usuario_id, area_nome) VALUES
(1, 'Ensino Fundamental'),
(1, 'Alfabetização e Letramento'),
(2, 'Atendimento Educacional Especializado (AEE)'),
(2, 'Educação Especial Inclusiva'),
(3, 'Ensino Fundamental'),
(4, 'Ciências da Natureza'),
(5, 'Psicopedagogia Institucional');

-- -----------------------------------------------------------------------------
-- 2. TURMAS & VÍNCULOS
-- -----------------------------------------------------------------------------
INSERT INTO turmas (id, codigo_externo, escola_id, nome, ano_letivo, etapa_ensino, turno, sala_ambiente, capacidade_estudantes) VALUES
(1, 'turma-5a', 1, '5º Ano A', 2026, 'Ensino Fundamental I', 'Matutino', 'Sala 14 - Bloco Pedagógico 2', 26),
(2, 'turma-5b', 1, '5º Ano B', 2026, 'Ensino Fundamental I', 'Matutino', 'Sala 15 - Bloco Pedagógico 2', 24),
(3, 'turma-6b', 1, '6º Ano B', 2026, 'Ensino Fundamental II', 'Vespertino', 'Laboratório Maker 03', 28);

INSERT INTO turma_professores (turma_id, usuario_id, funcao) VALUES
(1, 1, 'Polivalente / Regente'),
(1, 2, 'Especialista AEE'),
(2, 3, 'Polivalente / Regente'),
(2, 2, 'Especialista AEE'),
(3, 4, 'Ciências da Natureza'),
(3, 5, 'Apoio Psicopedagógico');

-- -----------------------------------------------------------------------------
-- 3. ESTUDANTES & RESPONSÁVEIS
-- -----------------------------------------------------------------------------
INSERT INTO estudantes (id, codigo_externo, turma_id, escola_id, matricula, nome_completo, data_nascimento, alergias_restricoes, possui_necessidades_especificas, perfil_inclusivo) VALUES
(1, 'alu-01', 1, 1, 'MAT-2026-001', 'Lucas Gabriel Oliveira', '2015-04-12', 'Amendoim e Frutos do Mar', TRUE, 'TEA - Nível 1 de Suporte'),
(2, 'alu-02', 1, 1, 'MAT-2026-002', 'Beatriz Vasconcelos', '2015-08-23', 'Sem alergias conhecidas', TRUE, 'Baixa Visão'),
(3, 'alu-03', 1, 1, 'MAT-2026-003', 'Enzo Rodrigues Santos', '2015-11-05', 'Lactose e Corante Amarelo Tartrazina', TRUE, 'TDAH - Misto'),
(4, 'alu-04', 1, 1, 'MAT-2026-004', 'Helena Carvalho Fontes', '2015-02-19', 'Dipirona e Anti-inflamatórios', FALSE, 'Desenvolvimento Típico'),
(5, 'alu-05', 3, 1, 'MAT-2026-005', 'Gabriel Martins Nogueira', '2014-09-30', 'Glúten (Doença Celíaca)', TRUE, 'Altas Habilidades / Superdotação'),
(6, 'alu-06', 2, 1, 'MAT-2026-006', 'Sophia Mendes Barbosa', '2015-06-14', 'Sem alergias registradas', TRUE, 'Surdez / Usuária de LIBRAS');

INSERT INTO responsaveis (id, usuario_id, nome_completo, grau_parentesco, telefone, email) VALUES
(1, 6, 'Mariana Silva Oliveira', 'Mãe', '(11) 98765-4321', 'mariana.oliveira@familia.com.br'),
(2, NULL, 'Carlos Eduardo Vasconcelos', 'Pai', '(11) 97654-3210', 'carlos.vasconcelos@email.com'),
(3, NULL, 'Juliana Rodrigues', 'Mãe', '(11) 96543-2109', 'juliana.rodrigues@email.com'),
(4, NULL, 'Patrícia Carvalho', 'Mãe', '(11) 95432-1098', 'patricia.carvalho@email.com'),
(5, NULL, 'Rodrigo Nogueira', 'Pai', '(11) 94321-0987', 'rodrigo.nogueira@email.com'),
(6, NULL, 'Renata Mendes', 'Mãe', '(11) 93210-9876', 'renata.mendes@email.com');

INSERT INTO estudante_responsaveis (estudante_id, responsavel_id, principal_contato) VALUES
(1, 1, TRUE),
(2, 2, TRUE),
(3, 3, TRUE),
(4, 4, TRUE),
(5, 5, TRUE),
(6, 6, TRUE);

-- -----------------------------------------------------------------------------
-- 4. PEIs, BARREIRAS, TECNOLOGIAS ASSISTIVAS, ADAPTAÇÕES & METAS
-- -----------------------------------------------------------------------------

-- ALUNO 1: Lucas Gabriel Oliveira (TEA)
INSERT INTO peis (id, estudante_id, ano_vigencia, versao, status, data_ultima_revisao, cid_codigo, cid_descricao) VALUES
(1, 1, 2026, '1.0', 'Atualizado', '2026-02-15', 'F84.0', 'Transtorno do Espectro Autista');

INSERT INTO pei_barreiras (pei_id, categoria, descricao) VALUES
(1, 'Sensorial', 'Hipersensibilidade a ruídos repentinos'),
(1, 'Metodológica', 'Dificuldade na transição não antecipada de atividades'),
(1, 'Sensorial', 'Sobrecarga em ambientes com estímulos visuais excessivos');

INSERT INTO pei_tecnologias_assistivas (pei_id, nome_recurso, descricao_uso) VALUES
(1, 'Abafador de ruídos', 'Para momentos coletivos e eventos com maior nível sonoro'),
(1, 'Rotina visual em pictogramas (PECS)', 'Quadro de rotina individual com sequência de tarefas'),
(1, 'Cronômetro visual Time Timer', 'Contagem regressiva visual para antecipação de término de tarefa');

INSERT INTO pei_adaptacoes (pei_id, metodologia, avaliacao, acessibilidade_fisica, suporte_socioemocional) VALUES
(1,
 'Antecipação verbal e visual das etapas da aula. Instruções divididas em etapas curtas de até duas ordens.',
 'Tempo estendido (+50%), enunciado com suporte de imagens e redução de distratores nas questões.',
 'Lugar na primeira fileira próximo ao professor e distante da porta e janelas.',
 'Espaço de autorregulação e cartão de pausa acordado previamente.');

INSERT INTO pei_metas (pei_id, descricao_meta, prazo_estimado, status_meta, criterio_avaliacao) VALUES
(1, 'Aumentar o tempo de foco em atividades autônomas para 25 minutos', '1º Bimestre', 'Em Progresso', 'Uso do cronômetro visual com registro diário de tolerância'),
(1, 'Participar de dinâmicas em duplas com suporte de mediação', '1º Bimestre', 'Em Progresso', 'Avaliação descritiva da colaboração pelo professor regente'),
(1, 'Identificar e comunicar sobrecarga sensorial usando cartão de apoio', '1º Semestre', 'Atingida', 'Acionamento autônomo do cartão de pausa sem desregulação');

-- ALUNO 2: Beatriz Vasconcelos (Baixa Visão)
INSERT INTO peis (id, estudante_id, ano_vigencia, versao, status, data_ultima_revisao, cid_codigo, cid_descricao) VALUES
(2, 2, 2026, '1.0', 'Em Revisao', '2026-01-20', 'H54.2', 'Visão Subnormal em Ambos os Olhos');

INSERT INTO pei_barreiras (pei_id, categoria, descricao) VALUES
(2, 'Sensorial', 'Dificuldade de leitura de fontes menores que 20pt'),
(2, 'Sensorial', 'Fadiga visual rápida sob iluminação fluorescente direta'),
(2, 'Sensorial', 'Dificuldade de percepção de baixo contraste');

INSERT INTO pei_tecnologias_assistivas (pei_id, nome_recurso, descricao_uso) VALUES
(2, 'Material didático em fonte ampliada (22pt Arial/Verdana)', 'Folhas impressas em formato A3/A4 ampliado'),
(2, 'Plano inclinado ergonômico', 'Suporte ajustável para leitura e escrita na carteira'),
(2, 'Lupa eletrônica portátil com contraste regulável', 'Uso nas aulas práticas e consulta a textos didáticos');

INSERT INTO pei_adaptacoes (pei_id, metodologia, avaliacao, acessibilidade_fisica, suporte_socioemocional) VALUES
(2,
 'Disponibilização de materiais digitais prévios em formato PDF acessível para leitor de tela.',
 'Prova com contraste invertido (fundo escuro e letra clara) ou ampliada, permitindo gravação em áudio.',
 'Iluminação regulada e assento na fileira central, a 1,5m do quadro digital.',
 'Incentivo à autonomia e utilização dos recursos assistivos sem constrangimento.');

INSERT INTO pei_metas (pei_id, descricao_meta, prazo_estimado, status_meta, criterio_avaliacao) VALUES
(2, 'Consolidar o uso autônomo da lupa digital nas aulas de ciências', '1º Bimestre', 'Em Progresso', 'Capacidade de manusear a lupa sem intervenção docente direta'),
(2, 'Interpretar mapas táteis e esquemas ampliados de geografia', '1º Semestre', 'Em Progresso', 'Resolução de exercícios práticos de cartografia adaptada');

-- ALUNO 3: Enzo Rodrigues Santos (TDAH Misto)
INSERT INTO peis (id, estudante_id, ano_vigencia, versao, status, data_ultima_revisao, cid_codigo, cid_descricao) VALUES
(3, 3, 2026, '1.0', 'Atualizado', '2026-02-10', 'F90.2', 'TDAH - Apresentação Combinada');

INSERT INTO pei_barreiras (pei_id, categoria, descricao) VALUES
(3, 'Atitudinal', 'Dispersão com facilidade perante estímulos periféricos'),
(3, 'Sensorial', 'Inquietação motora durante exposições orais prolongadas'),
(3, 'Metodológica', 'Desafios na organização executiva de prazos e materiais');

INSERT INTO pei_tecnologias_assistivas (pei_id, nome_recurso, descricao_uso) VALUES
(3, 'Almofada sensorial de equilíbrio dinâmico', 'Permite movimentação controlada sem ruído durante a aula'),
(3, 'Checklist impresso das etapas da aula fixado na carteira', 'Marcação visual de conclusão de passos'),
(3, 'Fidgets silenciosos de foco', 'Para manipulação discreta em momentos de escuta');

INSERT INTO pei_adaptacoes (pei_id, metodologia, avaliacao, acessibilidade_fisica, suporte_socioemocional) VALUES
(3,
 'Aulas segmentadas em blocos de 15 minutos com momentos de movimentação ativa e pausas cerebrais.',
 'Avaliação fracionada em 2 etapas para evitar fadiga atencional.',
 'Posicionado longe da janela e próximo à mesa de mediação do professor.',
 'Reforço positivo imediato e feedbacks individuais discretos.');

INSERT INTO pei_metas (pei_id, descricao_meta, prazo_estimado, status_meta, criterio_avaliacao) VALUES
(3, 'Completar as tarefas em etapas utilizando o checklist autônomo', '1º Bimestre', 'Em Progresso', 'Percentual de etapas checadas com autonomia superior a 80%'),
(3, 'Gerenciar o tempo de entrega com o alarme silencioso da rotina', '1º Bimestre', 'Atingida', 'Entregas cumpridas dentro do prazo estipulado');

-- ALUNO 5: Gabriel Martins Nogueira (Altas Habilidades)
INSERT INTO peis (id, estudante_id, ano_vigencia, versao, status, data_ultima_revisao, cid_codigo, cid_descricao) VALUES
(4, 5, 2026, '1.0', 'Atualizado', '2026-02-01', 'Z73.0', 'Suplementação Curricular / Altas Habilidades');

INSERT INTO pei_barreiras (pei_id, categoria, descricao) VALUES
(4, 'Atitudinal', 'Desmotivação e desinteresse com atividades repetitivas ou não desafiadoras'),
(4, 'Atitudinal', 'Perfeccionismo elevado e ansiedade perante o erro');

INSERT INTO pei_tecnologias_assistivas (pei_id, nome_recurso, descricao_uso) VALUES
(4, 'Caderno de projetos autônomos de pesquisa e aprofundamento', 'Atividades investigativas de complexidade avançada'),
(4, 'Acesso a plataformas de programação e simulação científica', 'Simuladores virtuais no laboratório maker');

INSERT INTO pei_adaptacoes (pei_id, metodologia, avaliacao, acessibilidade_fisica, suporte_socioemocional) VALUES
(4,
 'Enriquecimento curricular tipo I e II de Renzulli, com desafios investigativos adicionais.',
 'Projetos interdisciplinares e resolução de problemas complexos do mundo real.',
 'Permissão para atuar como tutor em pares em momentos específicos e explorar temas avançados.',
 'Mediação do perfeccionismo e valorização do processo de tentativa-erro.');

INSERT INTO pei_metas (pei_id, descricao_meta, prazo_estimado, status_meta, criterio_avaliacao) VALUES
(4, 'Desenvolver projeto de robótica sustentável no contraturno', '1º Semestre', 'Em Progresso', 'Apresentação do protótipo na feira de ciências da escola'),
(4, 'Praticar liderança empática em projetos colaborativos', '1º Bimestre', 'Em Progresso', 'Feedback formativo dos colegas do grupo maker');

-- ALUNO 6: Sophia Mendes Barbosa (Surdez / LIBRAS)
INSERT INTO peis (id, estudante_id, ano_vigencia, versao, status, data_ultima_revisao, cid_codigo, cid_descricao) VALUES
(5, 6, 2026, '1.0', 'Atualizado', '2026-02-18', 'H90.3', 'Perda Auditiva Neurossensorial Bilateral');

INSERT INTO pei_barreiras (pei_id, categoria, descricao) VALUES
(5, 'Comunicacional', 'Comunicação exclusivamente oral sem apoio visual ou intérprete'),
(5, 'Comunicacional', 'Vídeos sem legenda sincronizada em Língua Portuguesa/LIBRAS');

INSERT INTO pei_tecnologias_assistivas (pei_id, nome_recurso, descricao_uso) VALUES
(5, 'Presença de Tradutor e Intérprete de LIBRAS (TILS)', 'Acompanhamento nas aulas expositivas e avaliações'),
(5, 'Dicionário ilustrado digital LIBRAS/Português', 'Tablet com aplicativo de sinais e glossário científico'),
(5, 'Sinalizador visual de avisos e trocas de aula', 'Luz intermitente para indicação de horários e emergências');

INSERT INTO pei_adaptacoes (pei_id, metodologia, avaliacao, acessibilidade_fisica, suporte_socioemocional) VALUES
(5,
 'Língua Portuguesa ensinada como segunda língua (L2), priorizando imagens, esquemas conceituais e escrita visual.',
 'Possibilidade de responder avaliações em LIBRAS gravadas em vídeo com mediação do TILS.',
 'Posicionamento em semicírculo com visão total do professor e do intérprete.',
 'Projetos de disseminação de sinais básicos de LIBRAS para toda a turma.');

INSERT INTO pei_metas (pei_id, descricao_meta, prazo_estimado, status_meta, criterio_avaliacao) VALUES
(5, 'Expandir o vocabulário de conceitos científicos em LIBRAS e L2', '1º Bimestre', 'Em Progresso', 'Domínio de 30 novos termos na prova prática mediada'),
(5, 'Co-apresentar seminário de ciências com suporte do intérprete', '1º Bimestre', 'Em Progresso', 'Apresentação com recursos visuais e tradução simultânea');

-- -----------------------------------------------------------------------------
-- 5. PLANEJAMENTOS DE AULA & MOMENTOS DUA
-- -----------------------------------------------------------------------------
INSERT INTO planejamentos (id, codigo_externo, turma_id, autor_id, titulo, componente_curricular, periodo_letivo, tipo_ciclo, codigo_bncc, descricao_bncc, duracao_total_minutos, classificacao_inclusao, status) VALUES
(1, 'plan-01', 1, 1, 'Ecossistemas Brasileiros e Biodiversidade Adaptada', 'Ciências da Natureza', '1º Bimestre - Semana 4', 'Semanal', 'EF05CI02', 'Cadeias Alimentares e Relações Ecológicas', 90, 'Totalmente Adaptado (3 Alunos PEI)', 'Em Execucao');

INSERT INTO planejamento_estudantes_pei (planejamento_id, estudante_id) VALUES
(1, 1),
(1, 2),
(1, 3);

INSERT INTO planejamento_momentos (id, planejamento_id, ordem_sequencia, titulo, tipo_momento, duracao_minutos, badge_color, descricao) VALUES
(1, 1, 1, 'Acolhida & Ativação de Repertório', 'Acolhida', 15, 'bg-amber-100 text-amber-800 border-amber-200', 'Chegada sensorialmente organizada. Exibição da rotina visual no quadro e contagem com Time Timer.'),
(2, 1, 2, 'Introdução Conceitual com Recursos Multimodais', 'Introducao', 25, 'bg-orange-100 text-orange-800 border-orange-200', 'Exploração de biomas através de áudio-descrição, esquemas visuais com alto contraste e amostras táteis de solo e folhas.'),
(3, 1, 3, 'Atividade Prática Investigativa em Estações', 'Atividade Pratica', 30, 'bg-emerald-100 text-emerald-800 border-emerald-200', 'Trabalho colaborativo com papéis definidos: relator, organizador, pesquisador e mediador visual.'),
(4, 1, 4, 'Exercício de Consolidação & Registro Individual', 'Exercicio / Fixacao', 15, 'bg-blue-100 text-blue-800 border-blue-200', 'Resolução das fichas personalizadas conforme a matriz de adaptação de cada estudante.'),
(5, 1, 5, 'Fechamento Reflexivo & Autoavaliação', 'Fechamento', 5, 'bg-purple-100 text-purple-800 border-purple-200', 'Termômetro de sentimentos e autoavaliação rápida do que aprendeu hoje.');

-- Atividades dos Momentos
INSERT INTO momento_atividades (momento_id, ordem, descricao, concluida) VALUES
(1, 1, 'Apresentação da trilha de aprendizagem com cartões visuais', TRUE),
(1, 2, 'Distribuição dos organizadores prévios impressos em fonte ampliada para Beatriz', FALSE),
(2, 1, 'Exibição de mapa conceitual dos biomas com legenda simplificada', TRUE),
(2, 2, 'Exploração de caixa sensorial tátil (cerrado, caatinga e amazônia)', FALSE),
(3, 1, 'Construção de teia alimentar em painel magnético de fácil manipulação', FALSE),
(3, 2, 'Desafio extra para Gabriel: simular impacto de espécie invasora', FALSE),
(5, 1, 'Sinalização com semáforo de aprendizagem (Verde: Entendi / Amarelo: Dúvida / Vermelho: Apoio)', FALSE);

-- Exercícios dos Momentos
INSERT INTO momento_exercicios (momento_id, ordem, titulo, versao_tipo) VALUES
(2, 1, 'Mini-quiz em duplas com placas de identificação visual (Cores e Símbolos)', 'Regular'),
(3, 1, 'Ficha investigativa adaptada com lacunas guiadas e banco de termos', 'Versão Adaptada B'),
(4, 1, 'Versão A: Questões discursivas com síntese crítica', 'Regular'),
(4, 2, 'Versão Adaptada B (Lucas & Enzo): 4 questões com apoio de imagens e caixas de seleção', 'Versão Adaptada B'),
(4, 3, 'Versão Adaptada C (Beatriz): Folha A3 com fonte 22pt e alto contraste', 'Versão Adaptada C');

-- Pedidos de Agenda dos Momentos
INSERT INTO momento_pedidos_agenda (momento_id, tipo_solicitacao, descricao, status_atendimento) VALUES
(1, 'AEE', 'Suporte de mediação para transição de materiais de Lucas', 'Confirmado'),
(3, 'Laboratorio', 'Reserva de lupas de mesa e materiais manipulativos táteis', 'Confirmado'),
(5, 'Agenda / Diario', 'Registro no diário de bordo digital de intervenções do PEI', 'Pendente');

-- -----------------------------------------------------------------------------
-- 6. CENTRAL GED (RECURSOS PEDAGÓGICOS ACESSÍVEIS)
-- -----------------------------------------------------------------------------
INSERT INTO ged_recursos (id, codigo_externo, autor_id, escola_id, categoria, titulo, formato, tag_inclusao, url_arquivo, tamanho_bytes, total_downloads, diretrizes_aplicacao) VALUES
(1, 'ged-01', 2, 1, 'Recursos Visuais & CAA', 'Pranchas de Comunicação Aumentativa - Ciências e Meio Ambiente', 'PDF / SVG Acessível', 'PEI Nível 1 & 2', '/ged/pranchas-ciencias.pdf', 2450000, 142, 'Arquivo estruturado em consonância com DUA e BNCC. Pronto para impressão e uso em pranchas táteis.'),
(2, 'ged-02', 1, 1, 'Templates de Sequência Didática', 'Modelo DUA (Design Universal para a Aprendizagem) - 5º Ano', 'Docx / Formulário', 'BNCC Alinhado', '/ged/modelo-dua-5ano.docx', 850000, 388, 'Template oficial para construção modular por momentos da aula.'),
(3, 'ged-03', 2, 1, 'Avaliações Adaptadas', 'Matriz de Prova com Redução de Distratores e Alto Contraste', 'PDF Editável', 'TDAH / Baixa Visão', '/ged/matriz-prova-adaptada.pdf', 1200000, 275, 'Formatação com espaçamento duplo, fontes sem serifa e opções destacadas por pictogramas.'),
(4, 'ged-04', 1, 1, 'Rotinas e Regulação', 'Cartões de Antecipação Visual e Termômetro Emocional', 'Kit Imprimível + Digital', 'TEA / Socioemocional', '/ged/kit-termometro-emocional.pdf', 3100000, 512, 'Recurso de autorregulação e mediação do ambiente inclusivo.'),
(5, 'ged-05', 2, 1, 'Relatórios e Pareceres', 'Ficha de Registro Descritivo Bimestral de Metas do PEI', 'Planilha & Form', 'AEE / Coordenação', '/ged/ficha-registro-bimestral.xlsx', 450000, 620, 'Planilha automatizada para cálculo de metas alcançadas.');

-- -----------------------------------------------------------------------------
-- 7. ACOMPANHAMENTO PEDAGÓGICO & TIMELINES
-- -----------------------------------------------------------------------------
INSERT INTO acompanhamento_registros (id, codigo_externo, turma_id, estudante_id, autor_id, data_registro, tipo_registro, titulo, conteudo, status_evolucao) VALUES
(1, 'mon-01', 1, 1, 1, '2026-02-28', 'Intervencao em Sala', 'Excelente engajamento com o Time Timer nas tarefas de ciências', 'Lucas concluiu a atividade de montagem da teia alimentar dentro do tempo estipulado de 20 minutos sem apresentar sinais de sobrecarga sensorial. O uso prévio do cartão de antecipação foi fundamental.', 'Meta Atingida'),
(2, 'mon-02', 1, 2, 2, '2026-02-27', 'Acompanhamento Especializado', 'Ajuste no plano inclinado e fonte da prova diagnóstica', 'Recomendamos aumentar o espaçamento entre linhas (1.5) nas fichas de matemática, além da fonte 22pt, para diminuir a fadiga ocular relatada no final do período.', 'Em Ajuste'),
(3, 'mon-03', 1, 3, 1, '2026-02-25', 'Observacao Comportamental', 'Eficácia da almofada sensorial nas aulas expositivas', 'Enzo permaneceu focado durante a explicação de 15 minutos com a almofada de equilíbrio, solicitando adequadamente a pausa acordada antes da dispersão.', 'Progresso Notavel');

INSERT INTO acompanhamento_adaptacoes (registro_id, descricao_adaptacao) VALUES
(1, 'Time Timer 20min'),
(1, 'Cartão de Antecipação Visual'),
(2, 'Espaçamento entre linhas 1.5'),
(2, 'Fonte 22pt Arial'),
(3, 'Almofada de Equilíbrio Dinâmico'),
(3, 'Pausa Ativa Estruturada');

-- -----------------------------------------------------------------------------
-- 8. PORTAIS, DÚVIDAS & FÓRUM PEI
-- -----------------------------------------------------------------------------
INSERT INTO forum_topicos (id, codigo_externo, turma_id, estudante_id, autor_id, titulo, contexto_estudante_label, status) VALUES
(1, 'thread-01', 1, 1, 1, 'Como adaptar o trabalho em grupo de História para evitar sobrecarga auditiva?', 'Lucas Gabriel (5º Ano A)', 'Aberto'),
(2, 'thread-02', 1, 2, 4, 'Formato ideal de partituras e esquemas para aula de Música', 'Beatriz Vasconcelos (5º Ano A)', 'Resolvido');

INSERT INTO forum_topico_tags (topico_id, tag) VALUES
(1, 'Estratégia DUA'),
(1, 'TEA'),
(1, 'História'),
(2, 'Acessibilidade'),
(2, 'Baixa Visão'),
(2, 'Artes/Música');

INSERT INTO forum_mensagens (topico_id, autor_id, papel_autor, mensagem, created_at) VALUES
(1, 1, 'Professora Regente', 'Olá equipe! Teremos um seminário de História na próxima semana em grupos de 4 alunos. Como podemos planejar o espaço para que o Lucas participe ativamente sem que o volume das conversas paralelas gere crise sensorial?', '2026-03-01 09:30:00'),
(1, 2, 'Especialista AEE', 'Sugiro organizar o grupo dele no canto próximo à porta acústica da biblioteca ou usar a bancada externa da varanda pedagógica. Além disso, ele pode ser o responsável pelos registros visuais/desenhos do cartaz do grupo, com uso do abafador se necessário.', '2026-03-01 09:42:00'),
(1, 6, 'Responsável', 'Excelente ideia! Em casa mostramos para ele a foto do cartaz que farão e ele ficou super animado para desenhar os símbolos históricos. Muito obrigada pelo carinho e planejamento!', '2026-03-01 10:15:00'),
(2, 4, 'Professor de Artes e Música', 'Vou iniciar a prática de flauta doce e figuras rítmicas. Qual o melhor contraste para imprimir o pentagrama para a Beatriz?', '2026-02-28 16:15:00'),
(2, 2, 'Especialista AEE', 'Temos no GED o modelo com pauta ampliada em preto espesso sobre fundo amarelo pastel (reduz o ofuscamento). Vou encaminhar o link do template!', '2026-02-28 16:40:00');

-- -----------------------------------------------------------------------------
-- 9. COPILOTO IA JESS (ASSISTENTE INTELIGENTE)
-- -----------------------------------------------------------------------------
INSERT INTO ia_conversas (id, usuario_id, titulo, categoria) VALUES
(1, 1, 'Adaptação de Cadeias Alimentares para Aluno com TEA', 'DUA / TEA'),
(2, 1, 'Diretrizes de contraste visual para Beatriz', 'Baixa Visão / Recursos');

INSERT INTO ia_mensagens (conversa_id, remetente, texto, card_data_json) VALUES
(1, 'user', 'Como posso estruturar o momento de atividade prática para incluir o Lucas (TEA) e a Beatriz (Baixa Visão) simultaneamente no tema de cadeias alimentares?', NULL),
(1, 'jess', 'Excelente planejamento! Recomendo dividir a atividade prática em estações multissensoriais baseadas no Desenho Universal para a Aprendizagem (DUA).', '{"title": "Rota de Adaptação DUA Sugerida", "points": ["Painel magnético tátil com ilustrações em alto contraste e texturas táteis", "Rotina dividida em blocos de 10 minutos com contagem no Time Timer", "Cartões com códigos QR para reprodução em áudio-descrição para Beatriz"]}');
