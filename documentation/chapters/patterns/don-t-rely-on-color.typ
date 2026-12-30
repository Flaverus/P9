#import "../../template.typ": pattern-page, pat-ref, pattern-section

#pattern-page(
  title: [Don't Rely on Color],
  stars: 3,

  description: (
    pattern-section(
      [Problem],
      [
        How can visual states, categories, errors, and boundaries between interface elements be communicated reliably without relying on color as the sole means of conveying information, particularly for users who cannot distinguish certain hues or perceive color at all?
      ]
    ),

    pattern-section(
      [Context],
      [
        Designers and developers create interfaces containing visual states, status indicators, charts, form validation feedback, or brand-driven color palettes. In many cases, meaning, relationships, or boundaries between interface elements are communicated primarily through color, with little or no consideration for alternative visual cues.
      ]
    ),

    pattern-section(
      [Forces],
      [
        - Color is an expressive and space-saving way to convey meaning, hierarchy, and aesthetic identity, _but_ users with color vision deficiencies (such as protanopia, deuteranopia, or tritanopia) or low vision may struggle to distinguish states and boundaries when hue is the only visual cue, while screen reader users cannot perceive these visual distinctions at all.
        - Minimalist designs favour clean surfaces with as few visual elements as possible, _yet_ removing borders, spacing, icons, or labels can leave color as the only cue separating interactive regions or conveying status.
        - Designers typically evaluate color palettes based on their own color perception and brand guidelines, _while_ color combinations that appear distinct under standard viewing conditions may become difficult or impossible to distinguish for users with color vision deficiencies.
      ]
    ),

    pattern-section(
      [Solution],
      [
        Never use color as the sole means of communicating information, status, or structural separation. Pair every color-coded cue with at least one redundant, non-color indicator, such as explicit text labels, distinct icons, shapes, spatial positioning, visual metaphors, borders, or sufficient spacing.

        During design, evaluate color palettes under simulated color vision deficiencies (e.g., protanopia, deuteranopia, and tritanopia) and in grayscale to identify combinations that become difficult to distinguish. Where adjacent color blocks are used to indicate boundaries or relationships, introduce additional visual cues, such as whitespace or visible borders, so that the structure remains clear even when the colors appear identical or nearly indistinguishable.

        #pagebreak()
      ]
    ),

    /* TODO: Add mentioning of Browser extention as omprovement from the bookmarklets that originated from P8! */

    pattern-section(
      [Examples],
      [
        The three palettes shown in @regular, @protanopia, and @tritanopia illustrate how six distinct hues can lose their visual separation when color is the only distinguishing cue. Under regular color vision, all adjacent squares are clearly distinguishable. Under simulated protanopia, however, the first two and last two squares become nearly indistinguishable. Under tritanopia, the second and third squares as well as the fourth and fifth squares similarly converge into nearly identical tones. These simulations provide an approximation of how colors may be perceived under different forms of color vision deficiency and cannot fully represent the individual differences in actual visual perception.
        #figure(
          image("../../ressources/Colorblindness - regular.png", width: 70%),
          caption: [Six-color palette viewed with regular color vision.],
        ) <regular>

        #figure(
          image("../../ressources/Colorblindness - protanopia.png", width: 70%),
          caption: [The same palette simulated for protanopia, where two \ pairs become difficult to distinguish.],
        ) <protanopia>

        #figure(
          image("../../ressources/Colorblindness - tritanopia.png", width: 70%),
          caption: [The same palette simulated for tritanopia, where two \ different pairs become difficult to distinguish.],
        ) <tritanopia>

        Introducing whitespace between the elements restores clear visual boundaries, as shown in @protanopia-with-space. Even where adjacent hues remain nearly identical, the spacing makes it immediately apparent that the palette consists of six distinct elements.

        #figure(
          image("../../ressources/Colorblindness - protanopia - space.png", width: 79%),
          caption: [The protanopia simulation with additional spacing, making \ all six elements clearly distinguishable.],
        ) <protanopia-with-space>

        Combining spacing with distinct shapes provides another layer of differentiation, as shown in @tritanopia-with-shape. Under simulated tritanopia, each element can now be identified by its shape alone, independently of how similar the colors appear.

        #figure(
          image("../../ressources/Colorblindness - tritanopia - shape.png", width: 70%),
          caption: [The tritanopia simulation using distinct shapes to make \ every element identifiable without relying on color.],
        ) <tritanopia-with-shape>
      ]
    ),

    pattern-section(
      [Consequences],
      [
        Information, status changes, and boundaries between interface elements remain comprehensible to users with different forms of color vision deficiency and in situations where color distinctions are less reliable, such as grayscale printing or glare-prone outdoor environments.

        Visual minimalism can only be taken so far when color is no longer the sole means of communicating information. Designs that rely exclusively on subtle color differences may need to be reworked to incorporate additional spacing, borders, icons, or labels. This can affect established corporate designs and visual identities. Teams must also integrate color accessibility checks into early design reviews rather than treating them as late-stage visual polish.
      ]
    ),
  ),

  related-patterns: (
    pat-ref("Web Usability (WU)", "Support Color With Spatial Metaphor", bib: <web_usability>),
    pat-ref("Web Usability (WU)", "Use of Color", bib: <web_usability>),
    pat-ref("Welie", "Icon Menu", bib: <welie>),
    pat-ref("Designing Interfaces", "Generous Borders ", bib: <designing_interfaces>),
  ),
  wcag-intro: "Related WCAG success criteria",
  wcag: (
    [Success Criterion 1.4.1 Use of Color (Level A)],
    [Success Criterion 1.3.3 Sensory Characteristics (Level A)],
  ),
)
