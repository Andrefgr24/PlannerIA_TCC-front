# BÚSSOLA — Frontend (`PlannerIA_TCC`)

Interface web da plataforma **BÚSSOLA**, voltada à construção de planejamentos educacionais adaptativos (gerais e individualizados — DUA e PEI) com apoio do copiloto pedagógico **JESS (Google Gemini)**.

---

## 🚀 Tecnologias

- **Vue 3** (Composition API)
- **Vite**
- **Tailwind CSS**
- **Vue Router**
- **Lucide Vue Next**

---

## 📂 Estrutura

O código-fonte da aplicação frontend está localizado na subpasta [`apptcc/`](./apptcc):

```text
PlannerIA_TCC - front/
└── apptcc/
    ├── public/          # Ativos estáticos e logotipos
    ├── src/
    │   ├── assets/      # Imagens e recursos visuais
    │   ├── components/  # Componentes reutilizáveis (Sidebar, Modais, Widget JESS)
    │   ├── composables/ # Estado compartilhado e lógica reativa (Auth, Estudantes, GED, Modais)
    │   ├── router/      # Configuração de rotas e guardas de autenticação
    │   ├── services/    # Cliente HTTP de integração com a API RESTful (api.js)
    │   └── views/       # Telas da plataforma (Dashboard, Turmas, Estudantes, Planejar, GED, etc.)
    ├── .env.example     # Exemplo de variáveis de ambiente
    └── package.json
```

---

## ⚙️ Como Executar

### 1. Pré-requisitos
- **Node.js** 18+ instalado
- Backend da plataforma (**`PlannerIA_TCC-back`**) em execução (padrão: `http://localhost:3000`)

### 2. Configurar Variáveis de Ambiente
Dentro da pasta `apptcc/`, crie um arquivo `.env` com base no `.env.example`:

```bash
cd apptcc
cp .env.example .env
```

Conteúdo padrão do `.env`:
```ini
VITE_API_URL=http://localhost:3000/api/v1
```

### 3. Instalar Dependências e Rodar
```bash
npm install
npm run dev
```

### 4. Build para Produção
```bash
npm run build
```
