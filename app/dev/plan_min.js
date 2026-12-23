module.exports = [
  { name: 'ls', eval: 'JSON.stringify(Object.keys(localStorage).map(k=>[k, String(localStorage.getItem(k)).slice(0,40)]))', print: true },
  { name: 'ls2', eval: 'localStorage.clear(); "cleared"', print: true }
];
