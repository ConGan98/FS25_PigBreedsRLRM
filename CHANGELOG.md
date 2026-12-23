# Changelog

## 0.1.1.0 — 2026-12-23

### Changed
- **Prices for RLRM 1.5.** RLRM 1.5 values each pig on its meat and, for a sow, on her worth as breeding
  stock, instead of reading the price off a list by age. Every breed in the pack now has its own values,
  worked out the way RLRM prices its own pigs:
  - A 6-month gilt sold for meat is worth 341 (Middle White) to 505 (Large Black), and a boar of the same
    age more. A Kunekune is valued for meat at 9 months, at 99.
  - A sow in pig at two years is worth 1829 (Middle White) to 2482 (Large Black), and 545 for a Kunekune.
    The Large White and Hybrid mother lines and every heritage breed but the Tamworth carry a breeding
    premium.
- **Real weights.** RLRM 1.5's Landrace sow now grows to 272.5 kg instead of 165, so the pack's breeds moved
  with it: a Large White sow grows to 295 kg (was 180) and a Kunekune sow to 100 kg (was 60). Feed, water,
  straw and manure are unchanged.
- **Growth curves.** Piglets now grow on RLRM 1.5's Landrace growth curve, fast at first, instead of in a
  straight line. The Kunekune grows slowly, on RLRM's Black Pied curve. The heaviest a pig can get is 1.5
  times its grown weight.
- **Transport fees** follow RLRM 1.5: about 2 to 41 a pig, down from 25 to 265.
- **Needs RLRM 1.5** for these prices (made for 1.5.0.0). With an older RLRM the prices
  won't match the README table.
- After updating, refresh the animal dealer so its stock is made at the new weights. In an existing save,
  your pigs keep their old, lighter weights and grow into the new ones. Until they do, a pig sold for meat
  fetches less.

## 0.1.0.0 — 2026-12-04

The first version.

### Added
- **12 pig breeds for RLRM.** The commercial breeds are the Large White, Hybrid (LW x LR), Duroc, Pietrain and
  Hampshire. The heritage breeds are the Tamworth, Gloucestershire Old Spots, British Saddleback, Large Black,
  Oxford Sandy and Black, Middle White and Kunekune. Each comes as a sow and a boar.
- **A coat for each breed**, on the sow and on both piglet ages. The Kunekune comes in five colours.
- **Stats for each breed:** weight, price, feed, water, straw, manure and the age it can first breed.
- **A litter size for each breed.** Only the pack's sows are changed.
- **Smaller breeds.** The Kunekune is 70 % of the base game's pig when grown and the Middle White 88 %, in
  the pen and in the livestock trailer. Their piglets are smaller too. Each moves with the base game's
  animations at its size.
- **Ears for each breed.** The Large Black, Gloucestershire Old Spots and British Saddleback have lop ears
  that hang forward over the eyes. The Hybrid, Duroc, Oxford Sandy and Black and Kunekune have semi-lop ears,
  forward with the tips folded down. The other breeds keep the base game's pricked ears. The ears droop in
  the pen, in the livestock trailer and in the store pictures, and still twitch and flick as the base
  game's do.
- **Short snouts for the Middle White and the Kunekune.** The Middle White's is short, dished and
  upturned; the Kunekune's is short. They show at every age, in the pen, in the livestock trailer and in the
  store pictures, and the base game's eating and mouth animations play on them.
- **A body of their own for the grown boars**, from 6 months: a heavier shoulder shield and neck crest, fuller
  jowls, a flatter belly with no teats, a sheath and testes. Each keeps his breed's size, ears, snout and coat,
  in the pen and in the livestock trailer.
- **Tusks for the boars:** young tusks from 12 months, grown tusks from 24 months. A castrated male shows no
  testes and no tusks, and the testes go as soon as he is castrated. The console command `pbBoarParts` checks
  every pig again and lists the counts.
- **Store pictures** for each breed: newborn, piglet and grown, and the grown boar.
- **RLRM's ear tags and monitor** on every pig of the pack. On the lop and semi-lop ears they sit on the drooped ear.
- **The breed's coat in the livestock trailer.**
- Texts in English, German, French, Italian, Spanish, Dutch, Polish, Portuguese and Russian.
