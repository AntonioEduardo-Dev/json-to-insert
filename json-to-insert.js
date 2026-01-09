const fs = require('fs');

const data = JSON.parse(fs.readFileSync('projetos_portfolio.json', 'utf8'));
const table = 'portfolio';

const inserts = data.map(row => {
  const columns = Object.keys(row).join(', ');
  const values = Object.values(row)
    .map(v => {
      if (Array.isArray(v) || typeof v === 'object') {
        return `'${JSON.stringify(v).replace(/'/g, "''")}'`;
      }
      if (v === null) return 'NULL';
      return `'${String(v).replace(/'/g, "''")}'`;
    })
    .join(', ');

  return `INSERT INTO ${table} (${columns}) VALUES (${values});`;
});

fs.writeFileSync('inserts.sql', inserts.join('\n'));
console.log('✔ inserts.sql gerado');
