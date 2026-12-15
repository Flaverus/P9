#import "../../template.typ": pattern-page, pat-ref, pattern-section

#pattern-page(
  title: [Context Departure Indicator],
  stars: 2,
  description: (
      pattern-section(
        [Problem],
        [
          How can users predict whether activating a link will trigger a change in context, such as opening a new browser tab, downloading a file, or navigating to a different section on the same page? How can this behaviour be communicated clearly to both sighted and non-visual users without cluttering the interface or disrupting the visual reading flow?
        ]
      ),

      pattern-section(
        [Context],
        [
          Content on a webpage, such as a product detail page, contains both internal links and external references pointing to different resources. Activating these links can navigate to another section on the same page, open a different page in the current tab, open a new tab or browser window, or trigger a resource download.
        ]
      ),

      pattern-section(
        [Forces],
        [
        - HTML ``` <a>``` elements look identical by default and may also be announced identically, depending on the browser and screen reader combination _but_ they can lead to different resources or trigger different behaviours when activated.
        - Product and business stakeholders frequently want external links to open in a new browser tab so users do not lose the original page _but_ this takes control away from users, who should be able to decide how they interact with a link, and can disrupt their expected browsing and navigation behaviour.
        - Adding verbose inline descriptions to every link clutters the layout and increases the user's cognitive load _but_ relying solely on decorative icons leaves screen reader users without information about the link's behaviour.
        ]
      ),

      pattern-section(
        [Solution],
        [
          Providing icons alongside links with accompanying text for screen readers pairs a compact visual signifier with additional non-visual context. CSS attribute selectors allow the same rules to be applied to multiple links with specific behaviours, such as links opening in a new tab through ``` target="_blank"```, file downloads using the ``` download``` attribute, or in-page navigation through fragment identifiers such as ``` href^="#"```.

          To maintain visual and non-visual parity, the icon is treated as decorative and positioned directly after the link text.

          Additional context is exposed to the accessibility tree either through a visually hidden ``` <span>``` inside the link, alternative text provided through the CSS ``` content``` property, or an ``` aria-describedby``` reference to a shared visually hidden description. This allows screen readers to announce the link's purpose followed by information about its departure behaviour without replacing the primary link text.
        ]
      ),

      pattern-section(
        [Examples],
        [

          One way to provide an icon indicator alongside text that is accessible to screen readers only is to remove the icon from the accessibility tree using the ``` aria-hidden``` state and add a separate screen reader text within a ``` <span>``` inside the link. This text is visually hidden but remains available in the accessibility tree, as shown in @link-hidden-element-example. @aria_hidden

          #figure(
            align(left,
              ```html
              <style>
                .external-link-icon::after {
                  content: " \2197";
                }

                .screen-reader-only {
                  position: absolute;
                  width: 1px;
                  height: 1px;
                  overflow: hidden;
                  clip-path: inset(50%);
                  white-space: nowrap;
                }
              </style>

              <a href="https://example.com">
                Some other article
                <span class="external-link-icon" aria-hidden="true"></span>
                <span class="screen-reader-only">(external)</span>
              </a>
              ```
            ),
            caption: [Adding a span for both an icon as well as a representative alternative text that is only visible for the relevant users.],
          ) <link-hidden-element-example>

          The resulting visual representation of the external link can be seen in @external-link-image bellow.

          #figure(
            box(
              radius: 6pt,
              clip: true,
              stroke: 0.5pt + rgb("#cbd5e1"),
            {
              image("../../ressources/external-link.png", width: 35%)
            }),
            caption: [The visual representation of the external link example from above that is announced as "Some other article (external)".],
          ) <external-link-image>

          @link-content-example demonstrates a more concise way of providing both an icon and an alternative text by using the ``` content``` property with its alternative text argument. While this approach requires less markup and can be applied generically, it offers less flexibility for special cases that deviate from the expected default behaviour. @content_property

          #figure(
            align(left,
              ```html
              <style>
                a[download]::after {
                  content: " \2913" / " (file download)";
                }
              </style>

              <a href="/files/document.pdf" download>
                File name
              </a>
              ```
            ),
            caption: [Applying an icon and its alt text through CSS only.],
          ) <link-content-example>

          The resulting visual representation of the file download link can be seen in @download-link-image bellow.

          #figure(
            box(
              radius: 6pt,
              clip: true,
              stroke: 0.5pt + rgb("#cbd5e1"),
            {
              image("../../ressources/download-link.png", width: 22%)
            }),
            caption: [The visual representation of the download link example from above that is announced as "File name (file download)".],
          ) <download-link-image>
        ]
      ),

      pattern-section(
        [Consequences],
        [
          Providing additional context about a link's behaviour helps users make informed decisions before activating it. This benefits both sighted users, who can recognise the visual indicator, and screen reader users, who receive the additional information as part of the link's accessible name.

          Using visually hidden text offers greater flexibility because the additional information can be tailored to individual links and situations. However, it requires additional markup and a dedicated CSS utility class. The CSS ``` content``` property provides a more concise alternative for predictable cases, but its accessibility support and announcement behaviour can vary between browser and screen reader combinations. It can also make the generated text harder to manage when different links require different descriptions.
        ]
      ),
    ),
    /* TODO: related to the following patterns - *Parallel Context Disclosure*, *Words Before Icons*, and *Context Independent Labels*. */

  related-patterns: (
    pat-ref("Web Usability (WU)", "The rhetoric of arrival and eparture", bib: <web_usability>),
    pat-ref("Web Usability (WU)", "Prisoner of war", bib: <web_usability>),
    pat-ref("Web Usability (WU)", "No unpleasant surprises", bib: <web_usability>),
  ),
  wcag-intro: "Related WCAG success criteria",
  wcag: (
    [Success Criterion 3.2.5 Change on Request (Level AAA)],
    [Success Criterion 2.4.4 Link Purpose (In Context) (Level A)],
  ),
)
