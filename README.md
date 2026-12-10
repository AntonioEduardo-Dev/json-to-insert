# JSON to INSERT

Script Node que converte um JSON em comandos `INSERT` SQL. É usado para alimentar a tabela `portfolio` do site de portfólio.

## Usar

```bash
cd json-to-insert
node json-to-insert.js
```

Lê `projetos_portfolio.json` e grava `inserts.sql`. Arrays e objetos viram JSON em texto, e aspas simples são escapadas.

## Estrutura

```
json-to-insert.js          script
projetos_portfolio.json    dados de entrada
inserts.sql                saída gerada
insert_english_tutor.sql   insert avulso do projeto English Tutor
```

## Notas

- A tabela de destino está fixa no script (`const table = 'portfolio'`).
