export const initialStudents = [
  {
    id: 'alu-01',
    name: 'Lucas Gabriel Oliveira',
    initials: 'LG',
    birthDate: '2015-04-12',
    classId: 'turma-5a',
    className: '5º Ano A - Manhã',
    guardian: 'Mariana Silva Oliveira (Mãe) - (11) 98765-4321',
    allergies: 'Amendoim e Frutos do Mar',
    hasSpecialNeeds: true,
    inclusiveProfile: 'TEA - Nível 1 de Suporte',
    peiStatus: 'Atualizado',
    lastReview: '2026-02-15',
    peiDetails: {
      cid: 'F84.0 (Transtorno do Espectro Autista)',
      barriers: [
        'Hipersensibilidade a ruídos repentinos',
        'Dificuldade na transição não antecipada de atividades',
        'Sobrecarga em ambientes com estímulos visuais excessivos'
      ],
      assistiveTech: [
        'Abafador de ruídos para momentos coletivos',
        'Rotina visual em pictogramas (PECS)',
        'Cronômetro visual de contagem regressiva (Time Timer)'
      ],
      adaptations: {
        methodology: 'Antecipação verbal e visual das etapas da aula. Instruções divididas em etapas curtas de até duas ordens.',
        evaluation: 'Tempo estendido (+50%), enunciado com suporte de imagens e redução de distratores nas questões.',
        accessibility: 'Lugar na primeira fileira próximo ao professor e distante da porta e janelas.',
        socialEmotional: 'Espaço de autorregulação e cartão de pausa acordado previamente.'
      },
      goals: [
        'Aumentar o tempo de foco em atividades autônomas para 25 minutos',
        'Participar de dinâmicas em duplas com suporte de mediação',
        'Identificar e comunicar sobrecarga sensorial usando cartão de apoio'
      ]
    }
  },
  {
    id: 'alu-02',
    name: 'Beatriz Vasconcelos',
    initials: 'BV',
    birthDate: '2015-08-23',
    classId: 'turma-5a',
    className: '5º Ano A - Manhã',
    guardian: 'Carlos Eduardo Vasconcelos (Pai) - (11) 97654-3210',
    allergies: 'Sem alergias conhecidas',
    hasSpecialNeeds: true,
    inclusiveProfile: 'Baixa Visão',
    peiStatus: 'Em Revisão',
    lastReview: '2026-01-20',
    peiDetails: {
      cid: 'H54.2 (Visão Subnormal em Ambos os Olhos)',
      barriers: [
        'Dificuldade de leitura de fontes menores que 20pt',
        'Fadiga visual rápida sob iluminação fluorescente direta',
        'Dificuldade de percepção de baixo contraste'
      ],
      assistiveTech: [
        'Material didático com fonte ampliada (22pt Arial/Verdana)',
        'Plano inclinado para suporte de cadernos e livros',
        'Lupa eletrônica portátil e software com alto contraste'
      ],
      adaptations: {
        methodology: 'Disponibilização de materiais digitais prévios em formato PDF acessível para leitor de tela.',
        evaluation: 'Prova com contraste invertido (fundo escuro e letra Kero) ou ampliada, permitindo gravação em áudio.',
        accessibility: 'Iluminação regulada e assento na fileira central, a 1,5m do quadro digital.',
        socialEmotional: 'Incentivo à autonomia e utilização dos recursos assistivos sem constrangimento.'
      },
      goals: [
        'Consolidar o uso autônomo da lupa digital nas aulas de ciências',
        'Interpretar mapas táteis e esquemas ampliados de geografia'
      ]
    }
  },
  {
    id: 'alu-03',
    name: 'Enzo Rodrigues Santos',
    initials: 'ER',
    birthDate: '2015-11-05',
    classId: 'turma-5a',
    className: '5º Ano A - Manhã',
    guardian: 'Juliana Rodrigues (Mãe) - (11) 96543-2109',
    allergies: 'Lactose e Corante Amarelo Tartrazina',
    hasSpecialNeeds: true,
    inclusiveProfile: 'TDAH - Misto',
    peiStatus: 'Atualizado',
    lastReview: '2026-02-10',
    peiDetails: {
      cid: 'F90.2 (TDAH - Apresentação Combinada)',
      barriers: [
        'Dispersão com facilidade perante estímulos periféricos',
        'Inquietação motora durante exposições orais prolongadas',
        'Desafios na organização executiva de prazos e materiais'
      ],
      assistiveTech: [
        'Almofada sensorial de equilíbrio dinâmico',
        'Checklist impresso das etapas da aula fixado na carteira',
        'Fidgets silenciosos de foco'
      ],
      adaptations: {
        methodology: 'Aulas segmentadas em blocos de 15 minutos com momentos de movimentação ativa e pausas cerebrais.',
        evaluation: 'Avaliação fracionada em 2 etapas para evitar fadiga atencional.',
        accessibility: 'Posicionado longe da janela e próximo à mesa de mediação do professor.',
        socialEmotional: 'Reforço positivo imediato e feedbacks individuais discretos.'
      },
      goals: [
        'Completar as tarefas em etapas utilizando o checklist autônomo',
        'Gerenciar o tempo de entrega com o alarme silencioso da rotina'
      ]
    }
  },
  {
    id: 'alu-04',
    name: 'Helena Carvalho Fontes',
    initials: 'HC',
    birthDate: '2015-02-19',
    classId: 'turma-5a',
    className: '5º Ano A - Manhã',
    guardian: 'Patrícia Carvalho (Mãe) - (11) 95432-1098',
    allergies: 'Dipirona e Anti-inflamatórios',
    hasSpecialNeeds: false,
    inclusiveProfile: 'Desenvolvimento Típico',
    peiStatus: 'Não Aplicável',
    lastReview: 'N/A',
    peiDetails: null
  },
  {
    id: 'alu-05',
    name: 'Gabriel Martins Nogueira',
    initials: 'GM',
    birthDate: '2014-09-30',
    classId: 'turma-6b',
    className: '6º Ano B - Tarde',
    guardian: 'Rodrigo Nogueira (Pai) - (11) 94321-0987',
    allergies: 'Glúten (Doença Celíaca)',
    hasSpecialNeeds: true,
    inclusiveProfile: 'Altas Habilidades / Superdotação',
    peiStatus: 'Atualizado',
    lastReview: '2026-02-01',
    peiDetails: {
      cid: 'Z73.0 / Suplementação Curricular',
      barriers: [
        'Desmotivação e desinteresse com atividades repetitivas ou não desafiadoras',
        'Perfeccionismo elevado e ansiedade quanto ao erro'
      ],
      assistiveTech: [
        'Caderno de projetos autônomos de pesquisa e aprofundamento',
        'Acesso a plataformas de programação e simulação científica'
      ],
      adaptations: {
        methodology: 'Enriquecimento curricular tipo I e II de Renzulli, com desafios investigativos adicionais.',
        evaluation: 'Projetos interdisciplinares e resolução de problemas complexos do mundo real.',
        accessibility: 'Permissão para atuar como tutor em pares em momentos específicos e explorar temas avançados.',
        socialEmotional: 'Mediação do perfeccionismo e valorização do processo de tentativa-erro.'
      },
      goals: [
        'Desenvolver projeto de robótica sustentável no contraturno',
        'Praticar liderança empática em projetos colaborativos'
      ]
    }
  },
  {
    id: 'alu-06',
    name: 'Sophia Mendes Barbosa',
    initials: 'SM',
    birthDate: '2015-06-14',
    classId: 'turma-5b',
    className: '5º Ano B - Manhã',
    guardian: 'Renata Mendes (Mãe) - (11) 93210-9876',
    allergies: 'Sem alergias registradas',
    hasSpecialNeeds: true,
    inclusiveProfile: 'Surdez / Usuária de LIBRAS',
    peiStatus: 'Atualizado',
    lastReview: '2026-02-18',
    peiDetails: {
      cid: 'H90.3 (Perda Auditiva Neurossensorial Bilateral)',
      barriers: [
        'Comunicação exclusivamente oral sem apoio visual ou intérprete',
        'Vídeos sem legenda sincronizada em Língua Portuguesa/LIBRAS'
      ],
      assistiveTech: [
        'Presença de Tradutor e Intérprete de LIBRAS (TILS)',
        'Dicionário ilustrado digital de LIBRAS/Português',
        'Sinalizador visual de avisos sonoros e trocas de aula'
      ],
      adaptations: {
        methodology: 'Língua Portuguesa ensinada como segunda língua (L2), priorizando imagens, esquemas conceituais e escrita visual.',
        evaluation: 'Possibilidade de responder avaliações em LIBRAS gravadas em vídeo com mediação do TILS.',
        accessibility: 'Posicionamento em semicírculo com visão total do professor e do intérprete.',
        socialEmotional: 'Projetos de disseminação de sinais básicos de LIBRAS para toda a turma.'
      },
      goals: [
        'Expandir o vocabulário de conceitos científicos em LIBRAS e L2',
        'Co-apresentar seminário de ciências com suporte do intérprete'
      ]
    }
  }
]

export const initialClasses = [
  {
    id: 'turma-5a',
    name: '5º Ano A',
    shift: 'Matutino',
    room: 'Sala 14 - Bloco Pedagógico 2',
    totalStudents: 26,
    peiStudentsCount: 3,
    adaptationRate: 94,
    plansCount: 18,
    teachers: [
      { name: 'Profa. Kero Albuquerque', role: 'Polivalente / Regente', initials: 'CA' },
      { name: 'Prof. Marcos Vinícius', role: 'Especialista AEE', initials: 'MV' }
    ],
    kpis: {
      focusIndex: '88%',
      assistiveAdoption: '96%',
      parentEngagement: '92%'
    },
    peiCategoriesSummary: ['TEA', 'Baixa Visão', 'TDAH']
  },
  {
    id: 'turma-5b',
    name: '5º Ano B',
    shift: 'Matutino',
    room: 'Sala 15 - Bloco Pedagógico 2',
    totalStudents: 24,
    peiStudentsCount: 2,
    adaptationRate: 91,
    plansCount: 16,
    teachers: [
      { name: 'Profa. Juliana Rios', role: 'Polivalente / Regente', initials: 'JR' },
      { name: 'Prof. Marcos Vinícius', role: 'Especialista AEE', initials: 'MV' }
    ],
    kpis: {
      focusIndex: '85%',
      assistiveAdoption: '90%',
      parentEngagement: '89%'
    },
    peiCategoriesSummary: ['Surdez / LIBRAS', 'Dificuldade Específica']
  },
  {
    id: 'turma-6b',
    name: '6º Ano B',
    shift: 'Vespertino',
    room: 'Laboratório Maker 03',
    totalStudents: 28,
    peiStudentsCount: 2,
    adaptationRate: 88,
    plansCount: 14,
    teachers: [
      { name: 'Prof. Daniel Siqueira', role: 'Ciências da Natureza', initials: 'DS' },
      { name: 'Profa. Larissa Neves', role: 'Apoio Psicopedagógico', initials: 'LN' }
    ],
    kpis: {
      focusIndex: '92%',
      assistiveAdoption: '87%',
      parentEngagement: '94%'
    },
    peiCategoriesSummary: ['Altas Habilidades', 'TDAH']
  }
]

export const initialPlans = [
  {
    id: 'plan-01',
    title: 'Ecossistemas Brasileiros e Biodiversidade Adaptada',
    subject: 'Ciências da Natureza',
    period: '1º Bimestre - Semana 4',
    classId: 'turma-5a',
    className: '5º Ano A',
    axisBncc: 'EF05CI02 - Cadeias Alimentares e Relações Ecológicas',
    status: 'Em Execução',
    inclusionRating: 'Totalmente Adaptado (3 Alunos PEI)',
    totalDuration: '90 minutos (2 aulas)',
    moments: [
      {
        id: 'mom-1',
        title: 'Acolhida & Ativação de Repertório',
        duration: '15 min',
        type: 'Acolhida',
        badgeColor: 'bg-amber-100 text-amber-800 border-amber-200',
        description: 'Chegada sensorialmente organizada. Exibição da rotina visual no quadro e contagem com Time Timer.',
        activities: [
          { name: 'Apresentação da trilha de aprendizagem com cartões visuais', completed: true },
          { name: 'Distribuição dos organizadores prévios impressos em fonte ampliada para Beatriz' }
        ],
        exercises: [],
        agendaRequests: [
          { type: 'AEE', title: 'Suporte de mediação para transição de materiais de Lucas' }
        ]
      },
      {
        id: 'mom-2',
        title: 'Introdução Conceitual com Recursos Multimodais',
        duration: '25 min',
        type: 'Introdução',
        badgeColor: 'bg-orange-100 text-orange-800 border-orange-200',
        description: 'Exploração de biomas através de áudio-descrição, esquemas visuais com alto contraste e amostras táteis de solo e folhas.',
        activities: [
          { name: 'Exibição de mapa conceitual dos biomas com legenda simplificada', completed: true },
          { name: 'Exploração de caixa sensorial tátil (cerrado, caatinga e amazônia)', completed: false }
        ],
        exercises: [
          { name: 'Mini-quiz em duplas com placas de identificação visual (Cores e Símbolos)' }
        ],
        agendaRequests: []
      },
      {
        id: 'mom-3',
        title: 'Atividade Prática Investigativa em Estações',
        duration: '30 min',
        type: 'Atividade Prática',
        badgeColor: 'bg-emerald-100 text-emerald-800 border-emerald-200',
        description: 'Trabalho colaborativo com papéis definidos: relator, organizador, pesquisador e mediador visual.',
        activities: [
          { name: 'Construção de teia alimentar em painel magnético de fácil manipulação', completed: false },
          { name: 'Desafio extra para Gabriel (Altas Habilidades): simular impacto de espécie invasora', completed: false }
        ],
        exercises: [
          { name: 'Ficha investigativa adaptada com lacunas guiadas e banco de termos' }
        ],
        agendaRequests: [
          { type: 'Laboratório', title: 'Reserva de lupas de mesa e materiais manipulativos táteis' }
        ]
      },
      {
        id: 'mom-4',
        title: 'Exercício de Consolidação & Registro Individual',
        duration: '15 min',
        type: 'Exercício / Fixação',
        badgeColor: 'bg-blue-100 text-blue-800 border-blue-200',
        description: 'Resolução das fichas personalizadas conforme a matriz de adaptação de cada estudante.',
        activities: [],
        exercises: [
          { name: 'Versão A: Questões discursivas com síntese crítica' },
          { name: 'Versão Adaptada B (Lucas & Enzo): 4 questões com apoio de imagens e caixas de seleção' },
          { name: 'Versão Adaptada C (Beatriz): Folha A3 com fonte 22pt e alto contraste' }
        ],
        agendaRequests: []
      },
      {
        id: 'mom-5',
        title: 'Fechamento Reflexivo & Autoavaliação',
        duration: '5 min',
        type: 'Fechamento',
        badgeColor: 'bg-purple-100 text-purple-800 border-purple-200',
        description: 'Termômetro de sentimentos e autoavaliação rápida do que aprendeu hoje.',
        activities: [
          { name: 'Sinalização com semáforo de aprendizagem (Verde: Entendi / Amarelo: Tenho Dúvida / Vermelho: Preciso de Apoio)', completed: false }
        ],
        exercises: [],
        agendaRequests: [
          { type: 'Agenda', title: 'Registro no diário de bordo digital de intervenções do PEI' }
        ]
      }
    ]
  }
]

export const gedLibraryResources = [
  {
    id: 'ged-01',
    category: 'Recursos Visuais & CAA',
    title: 'Pranchas de Comunicação Aumentativa - Ciências e Meio Ambiente',
    format: 'PDF / SVG Acessível',
    downloads: 142,
    tag: 'PEI Nível 1 & 2',
    studentId: 'alu-01',
    studentName: 'Lucas Gabriel Oliveira',
    studentClass: '5º Ano A - Manhã',
    studentInitials: 'LG',
    studentProfile: 'TEA - Nível 1 de Suporte',
    fileSize: '2.4 MB',
    fileName: 'pranchas-ciencias-lucas.pdf',
    createdAt: '2026-02-20',
    guidelines: 'Arquivo estruturado em consonância com DUA e BNCC. Pronto para impressão e uso em pranchas táteis do estudante Lucas Gabriel.'
  },
  {
    id: 'ged-02',
    category: 'Templates de Sequência Didática',
    title: 'Modelo DUA (Design Universal para a Aprendizagem) - 5º Ano',
    format: 'Docx / Formulário',
    downloads: 388,
    tag: 'BNCC Alinhado',
    studentId: null,
    studentName: null,
    studentClass: null,
    studentInitials: null,
    studentProfile: null,
    fileSize: '850 KB',
    fileName: 'modelo-dua-5ano.docx',
    createdAt: '2026-01-15',
    guidelines: 'Template institucional oficial para construção modular por momentos da aula de 5º ano.'
  },
  {
    id: 'ged-03',
    category: 'Avaliações Adaptadas',
    title: 'Matriz de Prova com Redução de Distratores e Alto Contraste',
    format: 'PDF Editável',
    downloads: 275,
    tag: 'Baixa Visão / Fonte 22pt',
    studentId: 'alu-02',
    studentName: 'Beatriz Vasconcelos',
    studentClass: '5º Ano A - Manhã',
    studentInitials: 'BV',
    studentProfile: 'Baixa Visão',
    fileSize: '1.2 MB',
    fileName: 'matriz-prova-adaptada-beatriz.pdf',
    createdAt: '2026-02-18',
    guidelines: 'Formatação com espaçamento duplo, fontes sem serifa 22pt e opções destacadas para suporte de baixa visão da Beatriz.'
  },
  {
    id: 'ged-04',
    category: 'Rotinas e Regulação',
    title: 'Cartões de Antecipação Visual e Termômetro Emocional',
    format: 'Kit Imprimível + Digital',
    downloads: 512,
    tag: 'TDAH / Socioemocional',
    studentId: 'alu-03',
    studentName: 'Enzo Rodrigues Santos',
    studentClass: '5º Ano A - Manhã',
    studentInitials: 'ER',
    studentProfile: 'TDAH - Misto',
    fileSize: '3.1 MB',
    fileName: 'kit-termometro-enzo.pdf',
    createdAt: '2026-02-22',
    guidelines: 'Recurso de autorregulação e mediação do ambiente inclusivo com pausas cronometradas para o Enzo.'
  },
  {
    id: 'ged-05',
    category: 'Relatórios e Pareceres',
    title: 'Ficha de Registro Descritivo Bimestral de Metas do PEI',
    format: 'Planilha & Form',
    downloads: 620,
    tag: 'AEE / Coordenação',
    studentId: 'alu-01',
    studentName: 'Lucas Gabriel Oliveira',
    studentClass: '5º Ano A - Manhã',
    studentInitials: 'LG',
    studentProfile: 'TEA - Nível 1 de Suporte',
    fileSize: '450 KB',
    fileName: 'ficha-metas-lucas-gabriel.xlsx',
    createdAt: '2026-02-26',
    guidelines: 'Planilha de monitoramento de metas comportamentais e cognitivas acordadas no PEI do Lucas.'
  },
  {
    id: 'ged-06',
    category: 'PEI & Laudos',
    title: 'Plano de Enriquecimento Curricular - Desafios de Ciências',
    format: 'PDF Acessível',
    downloads: 94,
    tag: 'Altas Habilidades / Aprofundamento',
    studentId: 'alu-05',
    studentName: 'Gabriel Martins Nogueira',
    studentClass: '6º Ano B - Tarde',
    studentInitials: 'GM',
    studentProfile: 'Altas Habilidades / Superdotação',
    fileSize: '1.8 MB',
    fileName: 'plano-enriquecimento-gabriel.pdf',
    createdAt: '2026-02-28',
    guidelines: 'Roteiro de projetos autônomos de pesquisa e simulações científicas para o estudante Gabriel.'
  }
]

export const monitoringLogs = [
  {
    id: 'mon-01',
    studentId: 'alu-01',
    studentName: 'Lucas Gabriel Oliveira',
    date: '2026-02-28',
    author: 'Profa. Kero Albuquerque (Regente)',
    type: 'Intervenção em Sala',
    title: 'Excelente engajamento com o Time Timer nas tarefas de ciências',
    content: 'Lucas concluiu a atividade de montagem da teia alimentar dentro do tempo estipulado de 20 minutos sem apresentar sinais de sobrecarga sensorial. O uso prévio do cartão de antecipação foi fundamental.',
    status: 'Meta Atingida'
  },
  {
    id: 'mon-02',
    studentId: 'alu-02',
    studentName: 'Beatriz Vasconcelos',
    date: '2026-02-27',
    author: 'Prof. Marcos Vinícius (AEE)',
    type: 'Acompanhamento Especializado',
    title: 'Ajuste no plano inclinado e fonte da prova diagnóstica',
    content: 'Recomendamos aumentar o espaçamento entre linhas (1.5) nas fichas de matemática, além da fonte 22pt, para diminuir a fadiga ocular relatada no final do período.',
    status: 'Em Ajuste'
  },
  {
    id: 'mon-03',
    studentId: 'alu-03',
    studentName: 'Enzo Rodrigues Santos',
    date: '2026-02-25',
    author: 'Profa. Kero Albuquerque (Regente)',
    type: 'Observação Comportamental',
    title: 'Eficácia da almofada sensorial nas aulas expositivas',
    content: 'Enzo permaneceu focado durante a explicação de 15 minutos com a almofada de equilíbrio, solicitando adequadamente a pausa acordada antes da dispersão.',
    status: 'Progresso Notável'
  }
]

export const doubtThreads = [
  {
    id: 'thread-01',
    title: 'Como adaptar o trabalho em grupo de História para evitar sobrecarga auditiva?',
    studentContext: 'Lucas Gabriel (5º Ano A)',
    author: 'Profa. Kero Albuquerque',
    date: 'Hoje, 09:30',
    tags: ['Estratégia DUA', 'TEA', 'História'],
    messages: [
      {
        id: 'msg-1',
        sender: 'Profa. Kero Albuquerque',
        role: 'Professora Regente',
        initials: 'CA',
        time: '09:30',
        text: 'Olá equipe! Teremos um seminário de História na próxima semana em grupos de 4 alunos. Como podemos planejar o espaço para que o Lucas participe ativamente sem que o volume das conversas paralelas gere crise sensorial?'
      },
      {
        id: 'msg-2',
        sender: 'Prof. Marcos Vinícius',
        role: 'Especialista AEE',
        initials: 'MV',
        time: '09:42',
        text: 'Sugiro organizar o grupo dele no canto próximo à porta acústica da biblioteca ou usar a bancada externa da varanda pedagógica. Além disso, ele pode ser o responsável pelos registros visuais/desenhos do cartaz do grupo, com uso do abafador se necessário.'
      },
      {
        id: 'msg-3',
        sender: 'Mariana Silva Oliveira (Mãe)',
        role: 'Responsável',
        initials: 'MO',
        time: '10:15',
        text: 'Excelente ideia! Em casa mostramos para ele a foto do cartaz que farão e ele ficou super animado para desenhar os símbolos históricos. Muito obrigada pelo carinho e planejamento!'
      }
    ]
  },
  {
    id: 'thread-02',
    title: 'Formato ideal de partituras e esquemas para aula de Música',
    studentContext: 'Beatriz Vasconcelos (5º Ano A)',
    author: 'Prof. André Faria',
    date: 'Ontem, 16:15',
    tags: ['Acessibilidade', 'Baixa Visão', 'Artes/Música'],
    messages: [
      {
        id: 'msg-201',
        sender: 'Prof. André Faria',
        role: 'Professor de Artes e Música',
        initials: 'AF',
        time: '16:15',
        text: 'Vou iniciar a prática de flauta doce e figuras rítmicas. Qual o melhor contraste para imprimir o pentagrama para a Beatriz?'
      },
      {
        id: 'msg-202',
        sender: 'Prof. Marcos Vinícius',
        role: 'Especialista AEE',
        initials: 'MV',
        time: '16:40',
        text: 'Temos no GED o modelo com pauta ampliada em preto espesso sobre fundo amarelo pastel (reduz o ofuscamento). Vou encaminhar o link do template!'
      }
    ]
  }
]
