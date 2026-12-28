#import "../../template.typ": pattern-page, pat-ref, pattern-section

#pattern-page(
  title: [Skip],
  stars: 3,
  description: (
    pattern-section(
      [Problem],
      [How can keyboard-only and screen reader users bypass repetitive navigation elements, such as navigation bars, sidebars, or tables of contents, to reach the main content efficiently without cluttering the visual interface for sighted mouse and touch users?]
    ),

    pattern-section(
      [Context],
      [
        A web page contains recurring content blocks, such as large header navigations, menus, or multi-level tables of contents, that appear before the main content.
      ]
    ),

    pattern-section(
      [Forces],
      [
        - Large navigation areas help sighted users maintain an overview and quickly access different parts of a website, and can easily be visually collapsed or hidden _while_ their content remains accessible to keyboard navigation, requiring keyboard-only users to move through it after every page load when focus returns to the beginning of the document.
        - Permanently displaying skip links at the top of a page makes the bypass mechanism immediately discoverable _yet_ it can introduce visual clutter that stakeholders and designers often want to avoid, especially for mouse and touch users.
        - Providing multiple skip links for different content areas offers greater navigational flexibility _but_ too many options can introduce additional complexity and make the bypass mechanism less efficient.
      ]
    ),

    pattern-section(
      [Solution],
      [
        Placing a visually hidden link consistently as the first focusable element on a page, before the main navigation or other repetitive content, provides users with a shortcut to reach the content they are primarily visiting the website for. This link typically points to the page's ``` <main>``` element, which can be made programmatically focusable using ``` tabindex="-1"``` to ensure that keyboard focus moves to the intended destination when the link is activated. @the_tabindex

        Hiding the link visually while keeping it in the DOM, accessibility tree, and keyboard focus order ensures that it remains available to keyboard users and assistive technologies. Techniques such as ``` display: none;``` must be avoided, as they remove the link from the rendering and accessibility tree and prevent it from receiving keyboard focus. Instead, CSS techniques that visually hide the link while preserving its focusability should be used, with the link becoming visible when it receives keyboard focus. @display_none

        #pagebreak()
      ]
    ),

    pattern-section(
      [Examples],
      [

        @hidden-skip-link demonstrates how an anchor can be visually hidden while remaining in the DOM, accessibility tree, and keyboard focus order. It becomes visible when focused. While ``` :focus``` applies whenever an element receives focus, ``` :focus-visible``` relies on browser heuristics to determine when a visible focus indicator is appropriate. @focus_visible

        Setting the ``` <main>``` element's ``` tabindex="-1"``` allows it to receive programmatic focus without adding it to the regular tab order. This ensures that focus moves to the intended destination when the skip link is activated. @the_tabindex

        Using ``` max-width``` and ``` max-height``` constrains the link's box to a single pixel. ``` overflow: hidden``` prevents content from spilling outside that box, while ``` white-space: nowrap``` prevents the text from wrapping into multiple lines. Finally, ``` clip-path: inset(50%)``` clips the remaining visible area. @clip_path

        #figure(
          align(left,
            ```html
            <style>
              .accessibility-hidden {
                  clip-path:   inset(50%);
                  overflow:    hidden;
                  white-space: nowrap;
                  max-height:  1px;
                  max-width:   1px;
              }

              .accessibility-hidden:focus-visible {
                  clip-path:   none;
                  overflow:    auto;
                  white-space: normal;
                  max-height:  revert;
                  max-width:   revert;
              }
            </style>

            <a href="#main" class="accessibility-hidden">
              Skip to main content
            </a>

            <nav>...</nav>

            <main id="main" tabindex="-1">
              <!-- Primary page content -->
            </main>
            ```
          ),
          caption: [Adding a skip link before the navigation to allow keyboard users to directly go to the main content.],
        ) <hidden-skip-link>
      ]
    ),

    pattern-section(
      [Consequences],
      [
        Keyboard users can bypass repetitive navigation elements with a single keystroke, significantly reducing navigation effort across pages without affecting the visual layout for mouse and touch users.

        Skip links are not immediately visible during visual testing and can therefore easily be overlooked when broken. Maintaining consistent behaviour in single-page applications (SPAs) can also be challenging, particularly when content changes dynamically or hash-based navigation is intercepted by the router.
      ]
    ),
  ),
  related-patterns: (
    pat-ref("Welie", "Outgoing Link", bib: <welie>),
  ),
  wcag-intro: "Related WCAG success criteria",
  wcag: (
    [Success Criterion 2.4.1 Bypass Blocks (Level A)],
  ),
)
