# Les Échos du Loup

Un jeu narratif 2D en pixel art (16x16) développé avec **Flutter** et **Bonfire**, dans un style **enquête / escape game introspectif**.

---

## 🎮 Concept général

Le joueur incarne **Eliott**, un homme qui revient dans sa maison d’enfance quinze ans après un drame enfoui. Au fil de son exploration, il redécouvre les souvenirs fragmentés de son passé et l’identité du “Grand Méchant Loup” qui hantait son enfance.

Le jeu mêle **exploration**, **dialogue** et **collecte d’indices** pour débloquer la vérité finale.

---

## 🧩 Structure du jeu

### Lieux principaux

1. **Rez-de-chaussée**

   - Salon (mère)

2. **Étage**

   - Chambre du joueur (souvenirs)
   - Chambre de la sœur
   - Chambre du frère

3. **Grenier**

   - Zone finale (révélation)

## 🎞️ Cinématiques

### 1. **Intro (enfant)**

- Eliott joue dans sa chambre.
- Cris dans la maison.
- La mère entre, paniquée :
  “Cache-toi, le Grand Méchant Loup est là !”
- Bruit de porte qui claque, silhouette sombre du loup-homme.
- Écran noir → “15 ans plus tard”.

### 2. **Cinématique finale**

- Rejoue la scène d’intro, sans le filtre de l’enfance.
- Le “Grand Méchant Loup” se révèle être **le père**, ivre.
- Eliott enfant regarde la scène depuis la cachette.
- Voix off :
  “Ce n’était pas un monstre. C’était juste un homme… mais pour moi, il en avait tous les traits.”

---

## 🔍 Items et indices

| Nom de l’item      | Emplacement        | Indice narratif                             | Effet                       |
| ------------------ | ------------------ | ------------------------------------------- | --------------------------- |
| Photo abîmée       | Chambre du joueur  | Montre les parents souriants                | Souvenir d’avant le drame   |
| Bouteille vide     | Cuisine            | Évoque l’alcoolisme du père                 | Débloque dialogue “Mère”    |
| Lettre non envoyée | Chambre de la mère | Mère voulait partir                         | Débloque dialogue “Vérité”  |
| Jouet cassé        | Chambre du frère   | Symbole de violence passée                  | Active flashback            |
| Dessin d’enfant    | Chambre du joueur  | “Le loup dans la maison”                    | Débloque cinématique finale |
| Porte du grenier   | Verrouillée        | S’ouvre quand tous les indices sont trouvés | Accès à la révélation       |

---

## 💬 Dialogues principaux

### Mère

- “Tu devrais laisser le passé où il est, Eliott.”
- “Ce n’était qu’un cauchemar d’enfant.”
- Après découverte de la lettre :
  “J’ai voulu vous protéger, tous les trois… mais j’avais trop peur.”

### Père

- “Je ne sais pas de quoi tu parles. Le passé, c’est fini.”
- Si bouteille trouvée :
  “Tu crois tout savoir, mais t’étais trop jeune pour comprendre.”

### Sœur

- “Je n’aime pas parler de cette nuit. C’est plus simple d’oublier.”
- “Le grenier ? Maman l’a scellé après… après ce soir-là.”

### Frère

- “C’est toi qui l’as vu, pas moi. Moi, je dormais déjà.”
- “Mais… j’ai souvent rêvé d’un hurlement, moi aussi.”

---

## 🧠 Progression

1. **Cinématique d’intro** (enfant)
2. **Exploration du rez-de-chaussée**

   - Rencontre mère et père
   - Découverte de la bouteille

3. **Exploration de l’étage**

   - Discussion avec frère et sœur
   - Découverte de la photo et du jouet

4. **Retour vers la mère**

   - Dialogue débloqué (lettre)

5. **Accès au grenier**

   - Découverte du dessin

6. **Cinématique finale**

   - Révélation du passé
   - Écran final : “Les Échos du Loup”

---

## 🧩 Logique de jeu

- Chaque **item** trouvé incrémente une **progression** dans `quest_controller`.
- Une fois tous les items découverts → déblocage du **grenier**.
- Le **dialogue_service** gère les dialogues selon les conditions atteintes.
- Le **cinematic_service** gère les transitions et déclenche les scènes vidéo ou animées.
- Le **save_manager** permet de sauvegarder l’état entre les scènes.

---

## 🔈 Ambiance sonore

- Bruits de plancher, vent, horloge.
- Musique douce et mélancolique au piano.
- Sound design dans les flashbacks : distorsion et réverb pour l’aspect “souvenir d’enfant”.

---

## 📦 Objectifs du prototype (2 jours)

1. Intégrer la map maison complète avec collisions et portes.
2. Implémenter les interactions de base avec 4 PNJ.
3. Gérer la logique de découverte d’items.
4. Créer les deux cinématiques (intro et fin).
5. Tester la boucle complète de jeu (≈ 10-15 min de durée totale).

---

## 🎨 Style graphique

- Pixel art 16x16.
- Palette sombre et désaturée.
- Filtre “souvenir” pour la première cinématique (teinte bleutée).
- Sprite du “loup” avec silhouette humanoïde et masque de loup.

---

## 🧭 Nom du jeu

**Les Échos du Loup**
Sous-titre : _“Ce qu’on oublie n’est jamais vraiment parti.”_

---

## 💡 Extensions possibles (si temps)

- Système de flashbacks interactifs.
- Gestion du son 3D (proximité du loup).
- Plusieurs fins selon les dialogues choisis.

---

## 👥 Équipe

- **Développement** : [toi] et [collaborateur]
- **Technos** : Flutter, Bonfire
- **Durée** : 2 jours
- **Plateformes** : Desktop & Web

---
