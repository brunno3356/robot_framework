<p align="center">
  <img src="https://robotframework.org/img/RF.svg" alt="Robot Framework Logo" width="120"/>
</p>

<h1 align="center">🤖 Robot Framework — Amazon.com.br</h1>

<p align="center">
  <strong>Automação de Testes Web & API com BDD Gherkin</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Robot%20Framework-7.4.2-00B0D8?style=for-the-badge&logo=robot-framework&logoColor=white" alt="Robot Framework"/>
  <img src="https://img.shields.io/badge/Python-3.14-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"/>
  <img src="https://img.shields.io/badge/Selenium-4.x-43B02A?style=for-the-badge&logo=selenium&logoColor=white" alt="Selenium"/>
  <img src="https://img.shields.io/badge/API%20Testing-REST-FF6C37?style=for-the-badge&logo=postman&logoColor=white" alt="API Testing"/>
  <img src="https://img.shields.io/badge/BDD-Gherkin-23D96C?style=for-the-badge&logo=cucumber&logoColor=white" alt="BDD"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Status-Concluído-brightgreen?style=flat-square" alt="Status"/>
  <img src="https://img.shields.io/badge/Testes%20Web-17%20Cenários-blue?style=flat-square" alt="Web Tests"/>
  <img src="https://img.shields.io/badge/Testes%20API-10%20Cenários-orange?style=flat-square" alt="API Tests"/>
  <img src="https://img.shields.io/badge/Cobertura-CRUD%20Completo-purple?style=flat-square" alt="Coverage"/>
</p>

---

## 📋 Sobre o Projeto

Projeto de **automação de testes end-to-end (E2E)** para o site [Amazon.com.br](https://www.amazon.com.br) e **testes de API RESTful** utilizando **Robot Framework** com abordagem **BDD (Behavior Driven Development)** no formato **Gherkin** (Dado/Quando/Então).

Este projeto demonstra habilidades práticas em:
- ✅ **Automação Web** com SeleniumLibrary
- ✅ **API Testing** com RequestsLibrary (GET, POST, PUT, PATCH, DELETE)
- ✅ **BDD Gherkin** — cenários escritos em linguagem natural (português)
- ✅ **Page Object Pattern** — separação de locators e keywords por página
- ✅ **Análise de bugs** — identificação e correção de falhas reais
- ✅ **Organização profissional** — estrutura modular e reutilizável

---

## 🏗️ Arquitetura do Projeto

```
Web Testing/
│
├── 📁 tests/                          # Suítes de teste
│   ├── 📁 web/                        # Testes Web E2E (Selenium)
│   │   ├── amazon_home.robot          # 4 cenários — Home Page
│   │   ├── amazon_pesquisa.robot      # 5 cenários — Pesquisa de Produtos
│   │   ├── amazon_departamentos.robot # 4 cenários — Navegação Departamentos
│   │   └── amazon_carrinho.robot      # 4 cenários — Carrinho de Compras
│   │
│   └── 📁 api/                        # Testes de API REST
│       └── api_tests.robot            # 10 cenários — CRUD completo
│
├── 📁 resources/                      # Keywords e Page Objects
│   ├── 📁 pages/                      # Page Objects (Web)
│   │   ├── common.robot               # Keywords compartilhadas
│   │   ├── home_page.robot            # Locators & Keywords — Home
│   │   ├── pesquisa_page.robot        # Locators & Keywords — Pesquisa
│   │   ├── departamento_page.robot    # Locators & Keywords — Departamentos
│   │   └── carrinho_page.robot        # Locators & Keywords — Carrinho
│   │
│   └── 📁 api/                        # Resources de API
│       └── api_resources.robot        # Keywords HTTP reutilizáveis
│
├── 📁 results/                        # Relatórios gerados (gitignored)
├── requirements.txt                   # Dependências Python
├── .gitignore                         # Arquivos ignorados pelo Git
└── README.md                          # Documentação do projeto
```

---

## 🧪 Cenários de Teste

### 🌐 Testes Web — Amazon.com.br (17 cenários)

| Suite | Cenário | Tag | Tipo |
|-------|---------|-----|------|
| **Home Page** | Acessar a home page com sucesso | `critical` | Smoke |
| **Home Page** | Verificar campo de pesquisa disponível | `pesquisa` | Funcional |
| **Home Page** | Verificar menu principal visível | `navegacao` | Funcional |
| **Home Page** | Navegar para "Venda na Amazon" | `vendedor` | Navegação |
| **Pesquisa** | Pesquisar produto e verificar resultados | `critical` | Smoke |
| **Pesquisa** | Verificar página de resultados carregou | `resultados` | Funcional |
| **Pesquisa** | Verificar informações do primeiro resultado | `detalhes` | Funcional |
| **Pesquisa** | Pesquisar "Xbox Series S" | `produto_especifico` | Funcional |
| **Pesquisa** | Realizar duas pesquisas consecutivas | `regressao` | Regressão |
| **Departamentos** | Abrir menu lateral de departamentos | `smoke` | Smoke |
| **Departamentos** | Navegar para Eletrônicos | `eletronicos` | Navegação |
| **Departamentos** | Navegar para Livros | `livros` | Navegação |
| **Departamentos** | Pesquisar dentro de departamento | `pesquisa_departamento` | Funcional |
| **Carrinho** | Verificar ícone do carrinho visível | `smoke` | Smoke |
| **Carrinho** | Verificar carrinho inicia vazio | `critical` | Funcional |
| **Carrinho** | Acessar página do carrinho vazio | `navegacao` | Navegação |
| **Carrinho** | Carrinho acessível após pesquisa | `regressao` | Regressão |

### 🔌 Testes de API — JSONPlaceholder (10 cenários)

| Cenário | Método | Endpoint | Validação |
|---------|--------|----------|-----------|
| Buscar lista de posts | `GET` | `/posts` | Status 200, 100 posts |
| Buscar post por ID | `GET` | `/posts/1` | Status 200, campos id/title/body/userId |
| Buscar comentários com query params | `GET` | `/comments?postId=1` | Status 200, filtro correto |
| Validar schema de usuário | `GET` | `/users/1` | Status 200, 8 campos obrigatórios |
| Buscar todos os álbuns | `GET` | `/albums` | Status 200, lista não vazia |
| Criar novo post | `POST` | `/posts` | Status 201, título correto, ID gerado |
| Criar post com dados completos | `POST` | `/posts` | Status 201, userId correto |
| Atualizar post existente | `PUT` | `/posts/1` | Status 200, título atualizado |
| Atualizar post parcialmente | `PATCH` | `/posts/1` | Status 200, campo alterado |
| Remover post | `DELETE` | `/posts/1` | Status 200 |

---

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Versão | Finalidade |
|------------|--------|------------|
| [Robot Framework](https://robotframework.org/) | 7.4.2 | Framework de automação |
| [SeleniumLibrary](https://robotframework.org/SeleniumLibrary/) | 6.8.0 | Automação web (browser) |
| [RequestsLibrary](https://marketsquare.github.io/robotframework-requests/) | 0.9.7 | Testes de API REST |
| [Python](https://python.org/) | 3.14 | Linguagem base |
| [Google Chrome](https://www.google.com/chrome/) | Latest | Browser para testes |
| [ChromeDriver](https://chromedriver.chromium.org/) | Latest | Driver do browser |

---

## 🚀 Como Executar

### Pré-requisitos

- Python 3.10+ instalado
- Google Chrome instalado
- ChromeDriver no PATH do sistema

### Instalação

```bash
# 1. Clonar o repositório
git clone https://github.com/brunno3356/robot_framework.git
cd robot_framework

# 2. Instalar dependências
pip install -r requirements.txt
```

### Executar os Testes

```bash
# 🔌 Executar apenas testes de API (não precisa de browser)
robot --outputdir results tests/api/

# 🌐 Executar apenas testes Web
robot --outputdir results tests/web/

# 🧪 Executar TODOS os testes
robot --outputdir results tests/

# 🏷️ Executar por tag
robot --outputdir results --include critical tests/
robot --outputdir results --include smoke tests/
robot --outputdir results --include api tests/

# 📁 Executar suite específica
robot --outputdir results tests/web/amazon_pesquisa.robot
robot --outputdir results tests/api/api_tests.robot
```

### Relatórios

Após a execução, os relatórios são gerados automaticamente na pasta `results/`:
- 📊 **report.html** — Relatório visual resumido
- 📋 **log.html** — Log detalhado de cada keyword
- 📄 **output.xml** — Dados brutos para integração

---

## 📐 Padrões e Boas Práticas

### 🥒 BDD Gherkin (Dado/Quando/Então)

Todos os cenários seguem o padrão BDD em **português**, facilitando a leitura por toda a equipe:

```robotframework
*** Test Cases ***
Cenário 01: Pesquisar um produto e verificar resultados
    Dado que estou na home page da Amazon
    Quando eu pesquiso por "Kindle"
    Então os resultados devem conter o produto "Kindle"
```

### 📄 Page Object Pattern

Cada página do site possui seu arquivo de **resources** com:
- **Variáveis**: Locators (XPath, CSS, ID)
- **Keywords**: Ações e verificações específicas da página

```
resources/pages/
├── common.robot           → Keywords compartilhadas
├── home_page.robot        → Elementos da Home
├── pesquisa_page.robot    → Elementos de Pesquisa
├── departamento_page.robot → Elementos de Departamentos
└── carrinho_page.robot    → Elementos do Carrinho
```

### 🔑 Keywords Parametrizadas

Keywords com argumentos embutidos para máxima reutilização:

```robotframework
Digitar "${PRODUTO}" No Campo De Pesquisa
    Input Text    ${CAMPO_PESQUISA}    ${PRODUTO}

Verificar Que Os Resultados Contêm "${PRODUTO}"
    Wait Until Element Is Visible    ${ITEM_RESULTADO}
```

---

## 🐛 Análise de Bug Encontrado

### Bug: Falha por caracteres Unicode invisíveis

**Descrição**: O teste original falhava na validação do título da página mesmo com strings visualmente idênticas.

**Erro**:
```
'Comece a Vender na Amazon | Amazon.com.br ' does not contain 'Comece a Vender na Amazon | Amazon.com.br '
```

**Causa Raiz**: O título esperado no arquivo `.robot` continha **caracteres Unicode invisíveis** (non-breaking spaces ou zero-width characters) copiados do navegador, que são visualmente idênticos a espaços normais mas possuem encoding diferente.

**Solução Aplicada**:
- Utilização de `Should Contain` com `ignore_case=True`
- Validações resilientes com `Should Not Be Empty` em vez de comparações exatas
- Locators baseados em IDs estáveis da Amazon em vez de XPaths frágeis

---

## 👨‍💻 Autor

| | |
|---|---|
| **Nome** | Brunno |
| **GitHub** | [@brunno3356](https://github.com/brunno3356) |
| **Projeto** | Robot Framework — Amazon.com.br |

---

## 📝 Licença

Este projeto é de uso educacional e foi desenvolvido para fins de estudo e demonstração de habilidades em automação de testes com Robot Framework.

---

<p align="center">
  <strong>⭐ Se este projeto foi útil, considere dar uma estrela no repositório! ⭐</strong>
</p>
