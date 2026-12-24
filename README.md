# CityVisionAnalytics
---

## 📖 Sobre o Projeto
**CityVisionAnalytics** é um projeto de análise de dados seguindo o fluxo de ETL desde a importação com  API até a visualização final com Power BI para geração de insights.

Ele utiliza um conjunto de informações fornecidos pela **NYC 311**, onde cada linha do dataset representa uma solicitação de serviço de New York, como tratamento de lixos, buracos, barulhos, etc.

Possui como objetivo principal o desenvolvimento profissional, porém o projeto busca demonstrar boas práticas de forma que se aproxime ao fluxo do mercado de trabalho.

Para uma contextualização mais precisa, foi decidido avaliar apenas o primeiro semestre de 2026 (Cerca de 2 milhões de linhas).

---

### 🎯 Etapas Principais
- Aquisição dos dados com API SODA 3 (recomendada pela fonte)
- Exploração com Pandas e Notebooks
- Análises com SQL SERVER 
- Visualização com Power BI
---

### 🛠 Tecnologias Utilizadas
| Ferramenta | Finalidade |
|------------|------------|
| Python | Consumo de API, autenticação, manipulação do processo ETL |
| Pandas | Limpeza, exploração e transformação do dataset |
| SQL Server | Armazenamento e gerenciamento dos dados tratados |
| SQL | Validações, criação de tabelas e relacionamentos, consultas e análise dos dados |
| Power BI | Desenvolvimento do dashboard interativo |
| Git | Controle de versão do projeto |
| GitHub | Hospedagem e documentação do projeto |
---
### 🔄 Pipeline do Projeto

```text
API SODA 3
     │
     ▼
Python + Pandas
(Integração, ETL, Requisição, Limpeza e Tratamento dos Dados)
     │
     ▼
SQL Server
(Armazenamento dos Dados)
     │
     ▼
SQL
(Validações, Consultas e Análises)
     │
     ▼
Power BI
(Dashboard Interativo)
```
---
### ⚙️ API

Para a obtenção dos dados, foi necessário seguir as intruções da fonte:
- Utilizar API da Socrata (SODA 3);
- Adquirir um TOKEN para acesso;
- APP TOKEN para requisições;
- Acessar o endpoint fornecido para disponibilização.

Atividades realizadas durante essa etapa:
- Utilização da biblioteca requests com método 'POST' para realizar requisições;
- Utilização da biblioteca dotenv para acessar o Token;
- Armazenamento do Token no arquivo .env para transmitir segurança de informação;
- Validação do funcionamento com volumes menores de dados;
- Salvamento da resposta bruta para preservação antes de transformação;
- Transformação do JSON na estrutura Python.

### 🧹 Tratamento dos Dados

Durante essa etapa foram realizadas as seguintes atividades:
- Exploração para conhecer o dataset.
- Identificação e tratamento de valores nulos.
- Padronização dos tipos de dados.
- Validação da consistência das informações.

### 📄 ETL

Teve como objetivos, transformar os dados brutos em confiáveis e entregar dataset pronto para análise.

Atividades:
- Leitura do JSONL em chunks devido ao tamanho do volume;
- Determinação de dimensões;
- Tratamento e estruturação da arquitetura;
- Staging recebendo o chunk tratado;
- Preparação dos dados para importação no SQL Server.

### 🗄 Análises em SQL

Após realizar a conexão, o SQL serviu principalmente para a validação das informações da staging e construção de relações e tabelas, permitindo consultas analíticas completas e profissionais.
Para exemplificação, abaixo estão algumas consultas essenciais:



Entre as consultas desenvolvidas estão:
- Contagem de jogos, plataformas e publishers.
- Ranking dos jogos mais vendidos.
- Vendas por gênero.
- Vendas por plataforma.
- Filtros por período.
- Consultas utilizando agregações, CTEs, subconsultas e funções de janela.

Essa etapa teve como objetivo praticar consultas SQL aplicadas a cenários reais de análise de dados.

### 📊 Dashboard

O dashboard foi desenvolvido no **Power BI** com o objetivo de apresentar os principais indicadores do mercado de videogames de forma visual e interativa.

Os principais painéis incluem:

- Total de jogos.
- Total de publishers.
- Total de plataformas.
- Total de cópias vendidas.
- Distribuição das vendas por região.
- Vendas por gênero.
- Vendas por plataforma.
- Top 10 jogos mais vendidos.
- Evolução das vendas ao longo dos anos.

Além disso, todos os gráficos são interativos, permitindo explorar diferentes perspectivas dos dados por meio da seleção dos visuais.