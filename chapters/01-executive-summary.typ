= Executive Summary

== Contexte et Enjeux Stratégiques

L'audit dresse un constat critique de l'architecture actuelle du poste de travail, caractérisée par
une hybridation forte (AD On-Premise / Services Cloud) et une dépendance systémique à l'écosystème
Microsoft (Windows 11, Entra ID, Intune, O365). Cette hégémonie technologique expose l'organisation
à trois risques majeurs :

- Risque de souveraineté et juridique : L'exposition au droit extraterritorial américain (Cloud Act,
  FISA) menace la confidentialité des données et la continuité d'activité.

- Obsolescence programmée : Les cycles de renouvellement matériel imposés par les éditeurs (ex:
  incompatibilité Windows 10/11) contredisent les impératifs de RSE et de sobriété numérique.

- Dérive financière (TCO) : Le modèle de rente (abonnements, licences) limite les leviers de
  négociation, là où le logiciel libre permet de transformer la dépense de licence (OpEx) en
  investissement humain (CapEx).

== Méthodologie : L'Indice d'Autonomie Stratégique (IAS)

Pour objectiver les arbitrages technologiques au-delà des critères fonctionnels, l'étude introduit
l'Indice d'Autonomie Stratégique (IAS). Cet indicateur composite, noté sur 100, évalue les solutions
selon six piliers : Maîtrise des données, Gouvernance, Licence & Ouverture, Interopérabilité, Coût &
Support, et Sobriété & Pérennité. L'application de cet indice à l'existant révèle un score de
souveraineté critique, justifiant la nécessité d'une rupture architecturale.

== Architecture Cible : Le socle GNU/Linux Souverain

L'analyse comparative des alternatives libres a permis de définir une architecture cible cohérente,
maximisant l'IAS tout en garantissant l'opérabilité à l'échelle. Les recommandations techniques sont
les suivantes :

Système d'Exploitation : Debian GNU/Linux

Score IAS : 93.3/100.

Justification : Choisi pour sa stabilité, son indépendance totale vis-à-vis d'acteurs commerciaux et
sa large compatibilité matérielle, prolongeant la durée de vie du parc.

Identité (IAM) : FreeIPA

Score IAS : 4.7/5 (Note normalisée).

Justification : Solution native Linux intégrant LDAP, Kerberos et PKI, offrant une maîtrise totale
des données d'identité On-Premise.

Sécurité (EDR/XDR) : Wazuh

Score IAS : 80/100.

Justification : Standard open-source assurant une télémétrie transparente et une détection
comportementale sans coût de licence, préféré à HarfangLab (plus performant mais propriétaire) dans
une optique de souveraineté stricte.

Stockage & Collaboration : Nextcloud

Score IAS : 4.5/5 (Note normalisée).

Justification : Alternative souveraine à OneDrive/SharePoint, garantissant le stockage On-Premise et
une intégration forte avec la bureautique.

Gestion de Parc : Approche Hybride

Provisioning : IPXE + Preseed pour une maîtrise totale de la chaîne d'installation.

Configuration : Arbitrage nécessaire entre Ansible (Standardisation, IAS 71) et Rudder (Conformité
continue/Souveraineté FR, IAS 68) selon la priorité donnée à l'agilité ou à la conformité
réglementaire.

== Trajectoire de Migration et Conduite du Changement

La réussite de la transition repose sur une stratégie de découplage et de progressivité, rejetant
l'approche "Big Bang".

1. Sanctuarisation du socle applicatif (Pré-requis) : Déployer les outils libres (Firefox,
  LibreOffice, Thunderbird) sur le parc Windows existant pour acculturer les utilisateurs et traiter
  l'interopérabilité des formats en amont de la migration d'OS.

2. Validation par la preuve : Déploiement initial sur un périmètre technique et décisionnel
  restreint pour valider l'ergonomie et l'intégration.

3. Industrialisation par opportunité : Synchronisation de la migration avec le renouvellement
  physique du matériel ("Nouveau PC = Linux"), favorisant l'adoption par incitation plutôt que par
  contrainte.

4. Gestion des exceptions : Maintien résiduel de Windows (via VDI ou postes dédiés) pour les
  applications métiers critiques non-migrables, estimé entre 10% et 15% du parc.

== Conclusion

La migration vers un poste de travail GNU/Linux basé sur Debian et FreeIPA est techniquement
réaliste et stratégiquement vitale pour un Opérateur d'Importance Vitale. Elle permet de restaurer
l'autonomie stratégique, de maîtriser le cycle de vie de la donnée et de basculer d'une logique de
consommation logicielle subie à une logique de maîtrise technologique pérenne.
