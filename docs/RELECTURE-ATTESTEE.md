# Relecture attestée

Règle de travail : on ne fusionne une PR de ce dépôt qu'après une relecture Opus attestée. Tant que les checks `relecture-opus` et `relecture-audit` ne sont pas exigés par la protection de `main`, GitHub ne bloque pas la fusion : c'est la règle qui s'applique.

1. La CI est verte sur la tête de la PR.
2. Le verdict de relecture est déposé dans le journal privé (dépôt des plans), par l'API.
3. Le workflow `relecture` du dépôt `robot-pr` vérifie la PR, la tête, la CI et le verdict (empreinte et lignes attendues). Il pose ensuite le check `relecture-opus` avec l'App de relecture. Pour une PR non sensible, il pose aussi `relecture-audit` en « non concerné ». Pour une PR sensible (chemins sensibles ou label `sensible*`), `relecture-audit` reste « audit requis » jusqu'à un second verdict, de type audit, déposé au journal puis attesté par une seconde exécution du workflow (type `audit`).

Le robot qui ouvre les PR ne fusionne jamais. Une attestation vaut pour une tête précise : après un nouveau commit sur la PR, il faut relire et attester à nouveau.
