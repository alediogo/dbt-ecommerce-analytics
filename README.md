# 🛍️ dbt E-commerce Analytics

Projeto de **Analytics Engineering** focado na modelagem e transformação de dados de E-commerce (Dataset Público Olist) utilizando a Modern Data Stack: **dbt Core** e **Google BigQuery**.

## 📋 Sobre o Projeto

O objetivo deste projeto é transformar dados brutos de pedidos, produtos e pagamentos em tabelas de negócio confiáveis (Data Marts), prontas para serem consumidas por ferramentas de BI (Power BI/Looker).

**O que foi feito:**
* Configuração de Data Warehouse no **Google BigQuery**.
* Implementação de pipeline de transformação (ELT) com **dbt Core**.
* Modelagem de dados seguindo arquitetura em camadas (**Staging** & **Marts**).
* Limpeza de dados, tratativa de nulos e join de tabelas relacionais.

## ⚙️ Arquitetura da Solução

Os dados fluem através de camadas de refinamento:

```mermaid
graph LR
    subgraph Source ["☁️ Google BigQuery (Raw)"]
        A[olist_orders]
        B[olist_items]
        C[olist_products]
    end

    subgraph dbt ["Refinamento (dbt Core)"]
        direction TB
        D(Staging: Limpeza & Renomeação)
        E(Marts: Regras de Negócio & Joins)
        
        D --> E
    end

    subgraph BI ["📊 Analytics"]
        F[(Tabela Final: fct_vendas)]
    end

    A & B & C --> D
    E --> F
```

## 🗂️ Estrutura dos Modelos

1. Staging (Camada Silver)
Responsável pela limpeza básica, renomeação de colunas (inglês -> português) e tipagem de dados.

* stg_orders: Pedidos normalizados.

* stg_items: Itens de cada pedido.

* stg_products: Catálogo de produtos.

2. Marts (Camada Gold)
Tabelas finais desnormalizadas (conhecidas como OBT - One Big Table) ou Fato/Dimensão.

* fct_vendas: Tabela consolidada contendo detalhes do pedido, cliente, produto, valores de frete e total. Filtro aplicado apenas para pedidos com status delivered.

## 🛠 Tech Stack

* Transformação: dbt Core (v1.x)

* Data Warehouse: Google BigQuery

* Linguagem: SQL (StandardSQL)

* Orquestração: dbt CLI

* Versionamento: Git

## 🚀 Como Executar

1. Clone o repositório.

2. Configure o perfil do dbt (profiles.yml) com suas credenciais do GCP (Service Account ou OAuth).

3. Execute o debug para testar a conexão:

```Bash
dbt debug
```

4. Rode os modelos:

```Bash
dbt run
```

5. (Opcional) Gere a documentação do projeto:

```Bash
dbt docs generate
dbt docs serve
```
