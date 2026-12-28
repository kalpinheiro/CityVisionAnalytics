# CityVisionAnalytics
---

## 📖 Sobre o Projeto
**CityVisionAnalytics** é um projeto de análise de dados seguindo o fluxo de ETL desde a importação com  API até a visualização final com Power BI para geração de insights.

Ele utiliza um conjunto de informações fornecidos pela **NYC 311**, onde cada linha do dataset representa uma solicitação de serviço de New York, como tratamento de lixos, buracos, barulhos, etc.

Possui como objetivo principal o desenvolvimento profissional pessoal, porém o projeto busca demonstrar boas práticas de forma que se aproxime ao fluxo do mercado de trabalho.

Para uma contextualização mais precisa, foi decidido avaliar apenas o primeiro semestre de 2026 (Cerca de 2 milhões de linhas).

Ressalto também a utilização de IA como guia para aproximação de um fluxo real de um serviço de análise de dados, assim como para conhecer novos conceitos e ferramentas, sem que ela realize todos os passos sozinha, de forma que seja possível obter autonomia pessoal.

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
Para exemplificação, abaixo estão algumas consultas de negócio essenciais:

![alt text](images/consulta1.png)
![alt text](images/consulta2.png)
![alt text](images/consulta3.png)

### 📊 Dashboard

O dashboard foi desenvolvido no **Power BI** com o objetivo de apresentar os principais indicadores de forma visual e interativa.

Os principais painéis incluem:

- Total de chamados;
- Total de chamados encerrados;
- Total de chamados não finalizados;
- Tempo médio para resposta em dias;
- Reclamações mais frequentes;
- Total de chamados por agência

![alt text](images/dashboard.png)

### 🔍 Principais Insights

Com essa estruturação dos dados, foi possível obter algumas conclusões para responder problemas de negócio. Para isso, pode-se imaginar um cenário fictício com um **Diretor** responsável pela operação que deseja tomar decisões:
1. Quais são os tipos de solicitação mais frequentes?
     - Illegal Parking (Estacionamento Ilegal)
2. Qual é o tempo médio para a resolução de um chamado por tipo de reclamação?
     - 5 dias
3. Quais regiões apresentam maior demanda?
     - Destrito de Brooklyn em primeiro lugar, seguido por Queens e Bronks
4. Como é a evolução mensal das quantidades de solicitações criadas?
     - Desde de Janeiro à Junho, o volume se manteve constante, com Janeiro apresentando 347298 chamados criados, o que demonstra **Estabilidade** com pequenas variações. Porém, 6 meses podem não são o suficiente para definir uma tendência sazonal.
5. Quantas solicitações permanecem abertas?
     - Aproximadamente 78 mil solicitações de 2 milhões. 
6. Onde a prefeitura deveria priorizar recursos?
     - Levando em consideração que Illegal Parking é a reclamação com maior volume, poderia ter como resolução: Fiscalização Inteligente com tecnologias ativas; Medidas Físicas, como desenhos urbanos ou barreiras para sinalização clara; melhor gestão de oferta e rotatividade, garantindo organização do espaço. 

Importante ressaltar que algumas medidas diretas não são sinônimos de **eficiência**. Por exemplo, **NYPD** corresponde a aproximadamente 42,9% dos registros da fato, entretanto, isso não significa que a agência é a melhor ou pior, pois isso mostra apenas concentração de demanda.

### Conclusão
Pessoalmente, com este projeto foi possível compreender a funcionalidade básica de uma API e os meios para trabalhar com grandes cargas de dados. A ideia agora é buscar domínio dessas áreas através de práticas futuras, além de novas inserções, como automação.
