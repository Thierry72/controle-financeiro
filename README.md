# Controle Financeiro

Sistema de controle financeiro pessoal feito em Python, com os dados salvos em MySQL e um dashboard no Power BI. Permite cadastrar receitas e despesas, excluir transações, acompanhar o saldo, filtrar por mês e visualizar tudo em gráficos.

> Os dados de exemplo deste repositório são fictícios e foram criados só para demonstração.

## Telas

### Dashboard: visão geral

Receitas, despesas e saldo do ano inteiro, com a evolução mês a mês e as despesas por categoria.

<img width="1425" height="800" alt="dashboard-visao-geral" src="https://github.com/user-attachments/assets/b27299d3-0969-46e5-a2f3-6be95eaa52ba" />

### Dashboard: filtrando um mês

Com julho de 2026 selecionado, o mês de saldo negativo (viagem de férias).

<img width="1425" height="799" alt="dashboard-julho" src="https://github.com/user-attachments/assets/4b8341ba-e88c-4f4c-a2cb-f8bf422047bf" />

### Dashboard: transações

Lista detalhada, com filtros por mês e por tipo.

<img width="1426" height="799" alt="dashboard-transacoes" src="https://github.com/user-attachments/assets/7d37e9db-f1e8-4e87-a93f-1aef748fb303" />

### Programa em Python

Código no VS Code e o programa rodando no terminal.

<img width="655" height="850" alt="programa-python" src="https://github.com/user-attachments/assets/0a7c6427-8920-44c5-b4b5-0bf0de06d897" />

## Funcionalidades

- **Cadastrar transação:** tipo (receita ou despesa), descrição, valor, categoria e data.
- **Listar transações:** tabela alinhada, ordenada por data e valor.
- **Resumo:** total de receitas, total de despesas, saldo, média por despesa e total por categoria.
- **Filtrar por mês:** mostra as transações do período escolhido, com receitas, despesas e saldo do mês.
- **Excluir transação:** escolha pelo número da linha, com confirmação antes de apagar.
- **Validação das entradas:** trata valores inválidos, datas inexistentes ou futuras, campos vazios e falhas de conexão com o banco.
- **Dashboard no Power BI:** cartões de receitas, despesas e saldo, evolução mensal, despesas por categoria e tabela detalhada.

## Tecnologias

- Python
- MySQL
- Power BI
- Git e GitHub

## Estrutura do projeto

```
controle-financeiro/
├── main.py                # menu principal
├── telas.py               # telas: cadastro, listagem, resumo, filtro e exclusão
├── entradas.py            # leitura e validação do que a pessoa digita
├── database.py            # acesso ao MySQL
├── schema.sql             # banco, tabelas, categorias e view
├── dados_exemplo.sql      # 177 transações fictícias (dez/2025 a nov/2026)
├── dashboard/
│   └── Dashboard_Controle_Financeiro.pbix
├── requirements.txt       # bibliotecas do Python
├── .env.example           # modelo das variáveis de ambiente
├── .gitignore
├── LICENSE
└── README.md
```

## Banco de dados

| Objeto | Descrição |
|---|---|
| `categorias` | `id`, `nome` e `tipo` (Receita ou Despesa). São 14 categorias fixas: 9 de despesa e 5 de receita. |
| `transacoes` | `id`, `tipo`, `descricao`, `valor`, `data` e `categoria_id`, ligada à tabela `categorias`. |
| `v_transacoes` | View que junta as duas tabelas e traz o nome da categoria. É a fonte de dados do Power BI. |

## Como rodar

### Pré-requisitos

- Python 3.8 ou superior
- MySQL Server 8 e MySQL Workbench
- Power BI Desktop (opcional, só para abrir o dashboard)

### Passo a passo

**1. Baixe o projeto.** No botão verde **Code** deste repositório, copie a URL e rode:

```
git clone <URL do repositório>
cd controle-financeiro
```

**2. Crie o banco de dados.** No MySQL Workbench, abra o arquivo `schema.sql` (*File > Open SQL Script*) e execute o script inteiro. Ele cria o banco `controle_financeiro`, as tabelas, as categorias e a view.

**3. Carregue os dados de exemplo (opcional).** Execute o arquivo `dados_exemplo.sql` da mesma forma.
Atenção: esse script apaga as transações já cadastradas antes de inserir os dados de exemplo.

**4. Configure a senha do MySQL.** Copie o modelo e preencha o arquivo `.env` com a sua senha:

```
copy .env.example .env
```

O arquivo `.env` guarda a senha do seu MySQL.

**5. Instale as dependências:**

```
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

**6. Execute o programa:**

```
python main.py
```

## Dashboard no Power BI

O arquivo `dashboard/Dashboard_Controle_Financeiro.pbix` tem duas páginas:

- **Visão geral:** cartões de receitas, despesas e saldo, gráfico mensal, gráfico de despesas por categoria e filtros de ano e mês.
- **Transações:** tabela detalhada, com filtros por mês e por tipo.

Observações:

- Os dados já estão dentro do arquivo, então dá para visualizar o dashboard sem ter o banco instalado.
- Para atualizar os dados a partir do MySQL, o Power BI Desktop precisa do MySQL Connector/NET 8.0.28 ou abaixo (testado com a versão 8.0.28; versões mais novas podem não ser reconhecidas).
- O Power BI Desktop funciona apenas no Windows.

## O que este projeto pratica

- Organização do código em módulos
- Validação de entradas e tratamento de erros
- SQL com JOIN, view, chave estrangeira e consultas parametrizadas
- Modelagem de dados e dashboard com DAX
- Versionamento com Git e GitHub

## Licença

Veja o arquivo `LICENSE`.

## Autor

Gabriel Thierry
