# Relecture attestée

Une PR de ce dépôt ne se fusionne qu'après une relecture Opus attestée.

1. La CI est verte sur la tête de la PR.
2. Le verdict de relecture est déposé dans le journal privé (dépôt des plans), par l'API.
3. Le workflow `relecture` du dépôt `robot-pr` vérifie la PR, la tête, la CI et l'empreinte du verdict, puis pose le check `relecture-opus` (et `relecture-audit` pour une PR sensible) avec l'App de relecture.

Le robot qui ouvre les PR ne fusionne jamais. Un nouveau commit sur la PR rend l'attestation caduque : il faut relire à nouveau.
