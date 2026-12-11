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
insert_novos_projetos_2026-12.sql   UroPad, Bolso em Dia, Calculadora Ruby, DgLord, Brain e Dev Dashboard
insert_pokedex_universal.sql        Pokédex Universal (5 prints web e 2 mockups mobile)
```

## Notas

- A tabela de destino está fixa no script (`const table = 'portfolio'`).
- Os inserts novos usam `src` relativo (`img/portfolio/...`). Desde dez/2026 o banco guarda a URL completa do jsDelivr (repositório `portfolio-imagens`): ao rodar um SQL antigo, troque o prefixo por `https://cdn.jsdelivr.net/gh/AntonioEduardo-Dev/portfolio-imagens@main/`.
- Os `.sql` avulsos não têm `id`: o banco atribui o próximo. Antes de rodar, confira se o projeto já existe para não duplicar.
