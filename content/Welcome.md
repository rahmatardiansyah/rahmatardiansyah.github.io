---
permalink: /index
description: A small travel vault that shows what Obsidian notes look like when Glint publishes them.
aliases:
  - Start Here
  - Home
tags:
  - travel
  - demo
cover: "[[kyoto.png]]"
updated: 2026-12-26
rating: 5
featured: true
related:
  - "[[Kyoto]]"
  - "[[Packing List]]"
---
![[kyoto.png]]

Eight places, a few notes, and one page that uses nearly everything. Write in **Obsidian**, publish with **Glint**. Hover over [[Kyoto]] for a preview, or press `Ctrl K` to search. lorem

> [!tip] Everything here is a plain file
> This page is `Welcome.md`. The gallery, map, board, and sketch below are files in the same vault.

## Places

![[Places.base#Gallery]]

### On the map

![[Places.base#Map]]

### What it costs

![[Places.base#Budget]]

### Where things stand

![[Places.base#Board]]

### Top rated

This one is written directly in the note as a `base` code block.

```base
filters:
  and:
    - file.hasTag("places")
    - rating == 5
views:
  - type: list
    name: Top rated
    order:
      - file.name
      - country
    sort:
      - property: file.name
        direction: ASC
```

## Canvas

Drag the cards, zoom, or open the board in full screen.

![[Trip Plan.canvas]]

## Excalidraw

Each city links to its note. Choose **Present** to step through the frames.

![[Route Sketch.excalidraw|700]]

## Diagrams

```mermaid
flowchart LR
  A[Write in Obsidian] --> B{Ready?}
  B -- Not yet --> A
  B -- Yes --> C[Glint Publish]
  C --> D[GitHub Pages]
  D --> E((Your site))
```

## Math

The daily cost of a trip is $c = \frac{b}{d}$, where $b$ is the budget and $d$ is the number of days. Across all trips:

$$
\bar{c} = \frac{1}{n} \sum_{i=1}^{n} \frac{b_i}{d_i}
$$

## Code

```ts title="trip.ts" showLineNumbers {2} /perDay/
export function perDay(budget: number, days: number): number {
  if (days <= 0) throw new Error("A trip needs at least one day");
  return Math.round(budget / days);
}
```

Inline code works too: `const bags = 1;{:ts}`

## Callouts

> [!question]- What should I pack?
> One bag. Open the [[Packing List]] for the details.

> [!success]+ Nested callout
> Callouts can hold lists, links, and other callouts.
>
> > [!info] One level down
> > Like this one.

> [!example]+ Every callout type
> > [!note]
> > Something to remember.
>
> > [!abstract]
> > The short version.
>
> > [!info]
> > Good to know.
>
> > [!todo]
> > Still to do.
>
> > [!tip]
> > A shortcut.
>
> > [!success]
> > It worked.
>
> > [!question]
> > Worth asking.
>
> > [!warning]
> > Slow down.
>
> > [!failure]
> > It did not work.
>
> > [!danger]
> > Stop.
>
> > [!bug]
> > Known problem.
>
> > [!example]
> > For instance.
>
> > [!quote]
> > Someone said this.

## Links and embeds

- Note: [[Street Food]]
- Note with another label: [[Train Rides|the best train rides]]
- Heading: [[Packing List#Cold weather]]
- Block: [[Kyoto#^best-time|when to visit Kyoto]]
- Same page: [[#Media]]
- Web: [Obsidian](https://obsidian.md)

A section from another note:

![[Packing List#Carry-on]]

A single paragraph from another note:

![[Kyoto#^best-time]]

## Media

An image with a fixed width:

![[reykjavik.png|320]]

Audio:

![[street-melody.mp3]]

Video:

![[trip-recap.mp4]]

PDF:

![[kyoto-itinerary.pdf#height=480]]

YouTube:

![](https://www.youtube.com/watch?v=aqz-KE-bpKQ)

## Text

**Bold**, *italic*, ***both***, ~~crossed out~~, ==highlighted==, ==🟢green highlighted== and `inline code`. Tags work anywhere in a note: #travel/planning

Footnotes sit at the bottom of the page.[^1]

> The world is a book, and I keep losing my bookmark.

1. Choose a place
2. Book the train
   - Window seat
   - Morning departure
3. Go

- [x] Write the notes
- [x] Link them together
- [ ] Publish the site

| Season | Go to         | Bring         |
| :----- | :-----------: | ------------: |
| Spring | [[Kyoto]]     | A camera      |
| Summer | [[Yogyakarta]] | Water        |
| Winter | [[Reykjavik]] | Warm gloves   |

HTML works as well: press <kbd>Ctrl</kbd> + <kbd>K</kbd>, write H<sub>2</sub>O, or <u>underline</u> a word.

<details>
<summary>Open for one more thing</summary>
Safe travels.
</details>

%% This comment is visible in Obsidian and never reaches the page. %%

---

## Page access

- [[Unlisted Trip]] opens from this link but does not appear in search or the explorer.
- [[Locked Journal]] asks for a password. Try `glint-demo`.
- A third note is marked `draft: true`, so it stays in the vault.

[^1]: Select the arrow to return to the text.
