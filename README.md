<p align="center">
  <img src="images/icon.png" alt="FS25 Pig Breeds for RLRM" width="220"/>
</p>

<h1 align="center">FS25 Pig Breeds for RLRM</h1>

A breed pack for **Realistic Livestock – Ritter (RLRM)** that adds **12 real-world pig breeds**: five
commercial breeds and seven British heritage breeds. Each one has its own coat, at every age, and its own
balanced stats: weight, price, feed, how fast it grows, and how many piglets a sow has in a litter.

> **The breeds are built on Giants' existing pig model.** Every breed uses RLRM's pigs (the base game's sow and
> piglets, with RLRM's ear tags and monitor), repainted with the breed's own coat: its colour, its spots,
> belt or saddle, its white feet and its dark skin under black hair. The Kunekune and the Middle White are
> smaller pigs with their own short snouts, and the lop-eared and semi-lop breeds have their own ears. The grown
> boars have a body of their own, with tusks as they age. The sows still have the base game's body; see
> [Known limits](#known-limits-0110).

## Requirements

- **[Realistic Livestock – Ritter (FS25_RealisticLivestockRM)](https://github.com/rittermod/FS25_RealisticLivestockRM)** — **required.**
  This pack is a bridge for RLRM and does nothing on its own. It lists RLRM as a required mod, so the
  game's mod screen warns you if RLRM isn't turned on. The breeds' weights, growth and values are set for
  **RLRM 1.5** (1.5.0.0). With an older RLRM the prices won't match the table below.

## Installation

1. Install and enable **RLRM** (link above).
2. Put `FS25_PigBreedsRLRM.zip` in your Farming Simulator 25 `mods` folder.
3. Enable this pack in the in-game mod list.

### ⚠ Important — refresh the animal dealer
After loading the mod for the first time, **refresh the animal dealer** so the new breeds show up in
the buy list. Until the dealer is refreshed it will keep showing its old stock and the new breeds
won't appear. Refresh it again after updating the pack, so its pigs are made at the new weights.

### Updating from 0.1.0.0
0.1.1.0 gives the breeds RLRM 1.5's real weights, growth and values (see [Weights and growth](#weights-and-growth)).
In an existing save your pigs keep their saved weights and grow into the new ones, as RLRM 1.5 lets an
animal behind on weight catch up. Until they do, a pig sold for meat fetches less. A sow's breeding value
doesn't depend on her weight, so it doesn't change.

## Breeds in this pack

Each breed is available as a **sow** (female) and a **boar** (male).

<p align="center">
  <img src="images/breeds.png" alt="The 12 breeds: their grown sows as the store shows them" width="720"/>
</p>
<p align="center">
  <img src="images/boars.png" alt="The 12 breeds: their grown boars as the store shows them" width="720"/>
</p>

<!-- BEGIN breed table -->
| Breed | Type | Coat | Size | Ears | Snout | Sow / Boar | Litter | Feed | Pig / Sow value |
|-------|------|------|-----:|------|-------|-----------:|:------:|-----:|----------------:|
| Large White | commercial | white | 100 % | pricked | long | 295 / 360 kg | 13 (max 18) | 101 | 444 / 2105 |
| Hybrid (LW x LR) | commercial | white | 100 % | semi-lop | long | 280 / 335 kg | 14 (max 19) | 95 | 422 / 2101 |
| Duroc | commercial | red | 100 % | semi-lop | long | 280 / 360 kg | 10 (max 14) | 102 | 488 / 2198 |
| Pietrain | commercial | white, black spots with grey rings | 100 % | pricked | long | 265 / 335 kg | 10 (max 13) | 93 | 483 / 2176 |
| Hampshire | commercial | black, white belt | 100 % | pricked | long | 275 / 335 kg | 10 (max 14) | 98 | 458 / 2063 |
| Tamworth | heritage | ginger | 100 % | pricked | long | 250 / 305 kg | 8 (max 12) | 98 | 456 / 2054 |
| Gloucestershire Old Spots | heritage | white, black spots | 100 % | lop | long | 265 / 320 kg | 9 (max 13) | 103 | 483 / 2270 |
| British Saddleback | heritage | black, white saddle and hind feet | 100 % | lop | long | 275 / 330 kg | 11 (max 15) | 101 | 458 / 2161 |
| Large Black | heritage | black | 100 % | lop | long | 290 / 345 kg | 10 (max 14) | 110 | 505 / 2482 |
| Oxford Sandy and Black | heritage | sandy, black blotches, pale feet | 100 % | semi-lop | long | 240 / 290 kg | 9 (max 12) | 95 | 438 / 2145 |
| Middle White | heritage | white, pink skin | 88 % | pricked | short, dished | 205 / 250 kg | 9 (max 12) | 77 | 341 / 1829 |
| Kunekune | heritage | ginger, cream, black, black and white, brown | 70 % | semi-lop | short | 100 / 125 kg | 7 (max 10) | 42 | 99 / 545 |
| *RLRM Landrace* | *base* | *white* | *100 %* | *pricked* | *long* | *272.5 / 321 kg* | *12 (max 16)* | *100* | *432 / 1946* |
<!-- END breed table -->

Size is how big a grown pig of the breed looks, as a share of the base game's pig (see [Sizes](#sizes)).
Weights are the grown sow's and boar's. Feed is how much a grown sow eats, on the same scale as RLRM's
Landrace (100). **Pig / Sow value** is the breed's two values in RLRM 1.5, for a pig of average genes: a gilt's
meat value at 6 months (a Kunekune's at 9 months), and a sow's breeding value at two years, in pig.

RLRM pays the higher of the two, so a young sow usually sells for more than her meat value. An open Large White
sow is worth about 599 at 6 months and 1053 at two years, about half of what she is worth in pig. A boar of
average genes sells for his meat value. The dealer asks the animal's value plus a markup and a transport fee,
and for an entire boar, what he would be worth castrated if that is more.

- **Commercial breeds** grow fast and have big litters. The Large White and the Hybrid (Large White x
  Landrace) are the mother lines; the Duroc, Pietrain and Hampshire are sires that sell for more.
- **Heritage breeds** are worth more per kg than the mother lines. They breed a month later, eat a little more
  for their size and have smaller litters. The Middle White is small and eats little. The Kunekune is a small
  grazing pig: cheap to buy and to keep, but it sells for much less.

## Weights and growth

The weights are the breeds' real weights, as RLRM 1.5 gives its own pigs: a Large White sow grows to
295 kg, a Kunekune sow to 100 kg. Piglets grow on RLRM's Landrace growth curve, fast at first and fully
grown at about three years. The Kunekune grows slowly, on RLRM's Black Pied curve, and is valued for meat
at 9 months instead of 6. The heaviest a pig can get is 1.5 times its grown weight.

A pig's meat value is RLRM's Landrace price per kg times the breed's price factor, for its weight at the
age it is finished. A sow's breeding value is her meat value times 4.5, as on RLRM's own pigs, and more for
a breed whose breeding gilts fetch a premium over its pork: the Large White and Hybrid mother lines, the
Old Spots, Saddleback, Large Black, Oxford Sandy and Black, Middle White and Kunekune.

## Litter size

Each breed has its own litter size, from about 7 piglets for a Kunekune to about 14 for a Hybrid sow. RLRM
works out litters the same way for every pig: most are close to the breed's average, a few are smaller or
larger, and none is bigger than the breed's most. Only the pack's sows are changed. RLRM's own pigs and any
map's pigs keep RLRM's litters.

## Coats

Each breed has its own coat, painted onto the base game's pig model for the sow and both piglet ages. The
Kunekune comes in five colours: ginger, cream, black, black and white, and brown. Each Kunekune keeps its
colour for life. The boar wears the same coat as the sow of his breed.

## Sizes

The Kunekune and the Middle White are smaller than the other breeds, at every age:

| Size | Breeds | Newborn | Piglet | Grown |
|------|--------|--------:|-------:|------:|
| standard | all the other breeds | 100 % | 100 % | 100 % |
| middle | Middle White | 94 % | 91 % | 88 % |
| small | Kunekune | 82 % | 76 % | 70 % |

The newborns are nearer the standard size than the grown pigs, as their birth weights are. A grown Kunekune
is about 1.2 m long, where the base game's pig is about 1.7 m.

Each size is a complete model of its own: the pig in the pen and the pig in the livestock trailer are both
that size. The pigs move with the base game's animations, scaled to their size. A smaller pig walks a little
slower and takes quicker steps, so its feet keep to the ground. The ear tags and the monitor keep their size,
as real tags are the same size on every pig.

## Ears

| Ears | Breeds |
|------|--------|
| pricked (the base game's) | Large White, Pietrain, Hampshire, Tamworth, Middle White |
| semi-lop: forward, the tips folded down | Hybrid (LW x LR), Duroc, Oxford Sandy and Black, Kunekune |
| lop: hanging forward over the eyes | Large Black, Gloucestershire Old Spots, British Saddleback |

The piglets' ears droop less than the grown pigs'. The ears still twitch and flick as the base game's do: the
droop is laid on the base game's ear movements, in the pen and in the livestock trailer. The ear tags and the
monitor sit on the drooped ear, in the same spot as on a pricked ear, and move with it.

## Snouts

| Snout | Breeds |
|-------|--------|
| short, dished and upturned | Middle White |
| short | Kunekune |
| long (the base game's) | every other breed |

The snout is the pig's own at every age, in the pen, in the livestock trailer and in the store pictures. The
eyes and ears stay where they were. The base game's animations play on it: the pig still eats, drinks and
moves its mouth as the base game's does.

## Boars

A grown boar, from 6 months, has a body of his own, built on the sow's: a heavier shoulder shield and neck
crest, fuller jowls, and a flatter belly with no teats. He has a sheath, and testes under the tail, each moving
with its own hind leg as he walks. He keeps his breed's size, ears, snout and coat.

His tusks grow as he ages:

| Age | An entire boar |
|-----|----------------|
| 6–11 months | no tusks yet |
| 12–23 months | young tusks |
| 24 months on | grown tusks |

A castrated male keeps the boar's body, but shows no testes and no tusks. When you castrate a boar in RLRM, his
testes go at once. Each boar shows his own testes and tusks in the pen and in the livestock trailer.

A boar piglet looks like the sow's piglets until he is 6 months old.

The console command `pbBoarParts` checks every pig again and lists how many boars show each part.

## Store pictures

Each breed has its own store pictures, at every age: a newborn piglet, a piglet and the grown pig. They are
rendered from the pack's own models with the breed's coat. The grown boar has his own picture; a young boar
has the sow's.

## Ear tags

RLRM's ear tags and monitor are on every pig in this pack, as on RLRM's own pigs.

## In the livestock trailer

A pig in the livestock trailer wears its breed's coat, in the base game's trailer pose. A grown boar is his
own model there too, with his testes and tusks by his age and whether he is castrated.

## Known limits (0.1.1.0)

- The sows have the base game's body, and the boar's is the sow's reshaped. The short snouts are the base game's
  snout reshaped.
- The drooped ears are the base game's ears bent: a lop ear is smaller than a real Large Black's.
- Only the Kunekune and the Middle White have a size of their own. Every other breed is the base game's
  size.
- A castrated male has the boar's body, without the testes and tusks.
- A boar piglet looks like the sow's piglets until he is 6 months old.
- A Kunekune has no chin tassels, and no breed has longer or curly hair.
- In the livestock trailer, a Kunekune is always ginger.
- RLRM's own pigs (Landrace, Black Pied, Berkshire) are not changed.

Later versions will add hair and the Kunekune's tassels.

See [CHANGELOG.md](CHANGELOG.md) for what changed in each version.

## Credits

- Breed selection, stats and configuration by **Con_Gan**.
- Built for **Realistic Livestock – Ritter**. The pig models and the base coats are Giants assets; the
  pack's coats are painted from them, and the store pictures are rendered from them.
