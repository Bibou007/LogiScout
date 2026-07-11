# Contribuer à LogiScout

Merci de ton intérêt pour LogiScout ! 🎓

## 🐛 Signaler un bug

1. Vérifie que le bug n'est pas déjà listé dans [Issues](../../issues)
2. Ouvre une issue avec :
   - Description du problème
   - Étapes pour reproduire
   - Comportement attendu vs actuel
   - Version de n8n
   - Logs de la console n8n (si pertinent)

## ✨ Proposer une fonctionnalité

1. Ouvre une issue avec le label `enhancement`
2. Décris :
   - Le besoin (cas d'usage)
   - La solution proposée
   - Alternatives envisagées

## 🔧 Pull Requests

1. Fork le repo
2. Crée une branche : `git checkout -b feature/ma-fonctionnalite`
3. Commit : `git commit -m 'feat: ajout de ...'`
4. Push : `git push origin feature/ma-fonctionnalite`
5. Ouvre une PR

### Conventions de commit

- `feat:` nouvelle fonctionnalité
- `fix:` correction de bug
- `docs:` documentation
- `refactor:` refactor sans changement de comportement
- `chore:` tâches diverses

## 🧪 Tester

Avant de soumettre une PR :
1. Teste avec une ville qui a des offres (ex: Corte, Agen)
2. Vérifie `/annonces` affiche les offres
3. Vérifie le digest en cliquant `Schedule Trigger Digest → Execute`
4. Vérifie que `/start` fonctionne (onboarding complet)

## 📡 Ajouter une source

Voir [`SOURCES_RESEARCH.md`](SOURCES_RESEARCH.md) pour la méthodologie.
Template de Code node :

```javascript
const listings = [];
try {
  const resp = await this.helpers.httpRequest({
    method: 'GET',
    url: 'https://api.source.com/listings',
    headers: { 'Accept': 'application/json' },
    json: true,
    timeout: 30000
  });
  
  for (const item of resp.items) {
    listings.push({
      json: {
        source: 'nom_source',
        source_id: String(item.id),
        title: item.title,
        price: item.price,
        url: item.url,
        city: item.city,
        type: 'studio',
        surface: item.surface,
        description: null,
      }
    });
  }
} catch (e) {
  console.log(`ERREUR: ${e.message}`);
}
return listings.length ? listings : [{ json: { _empty: true } }];
```

## 📞 Contact

Ouvre une issue pour toute question. Réponse sous 48h en général.
