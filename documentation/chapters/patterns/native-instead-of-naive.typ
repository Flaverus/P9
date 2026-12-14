#import "../../template.typ": pattern-page, pat-ref, pattern-section

#pattern-page(
  title: [Native instead of Naive],
  stars: 3,

  description: (
    pattern-section(
      [Problem],
      [
        How can a web application meet users' expectations regarding established interaction patterns, such as keyboard navigation? How can the semantic meaning of components be preserved in the DOM so that it is correctly represented in the accessibility tree? How can consistent behaviour across an entire web application be ensured? How can components be implemented in a way that allows browsers to render and interpret them efficiently?
      ]
    ),

    pattern-section(
      [Context],
      [
        Developers implement complex components with business logic and interactions requested by business stakeholders, such as forms, navigation structures, or custom design-system components.
      ]
    ),

    pattern-section(
      [Forces],
      [
        - Developers often reach for generic ``` div``` or ``` span``` elements because they do not come with default browser styling _but_ replacing native HTML elements also means having to recreate built-in keyboard interactions, focus behaviour, and semantic information that browsers expose through the accessibility tree.
        - Modern component libraries and the use of Shadow DOM encourage developers to encapsulate functionality within custom components, _while_ browsers and assistive technologies already provide extensive support for standard HTML elements. Recreating this functionality instead of using existing elements can introduce unnecessary complexity and inconsistencies.
        - Creating a custom component based on ``` div``` elements initially feels faster _but_ maintaining custom event handlers for expected interactions, focus management, and ARIA state synchronisation introduces recurring accessibility regressions.
      ]
    ),

    pattern-section(
      [Solution],
      [
        Having a good understanding of the standard elements and APIs HTML provides, or doing some quick research before implementing a new feature or component, can save considerable time in the long run. Spending a few minutes upfront can prevent follow-up tickets and the effort of fixing shortcomings that were not considered during implementation but are nevertheless expected by users due to established browser behaviour. There is no need to reinvent the wheel every time a new component is built.

        Reserving ARIA for augmenting HTML components with semantics, roles, states, and properties that are not natively provided or require additional context follows the first rule of ARIA: _"If you can use a native HTML element or attribute with the semantics and behavior you require already built in, instead of re-purposing an element and adding an ARIA role, state or property to make it accessible, then do so."_ @first_rule_of_aria This also helps keep components focused on their purpose and prevents the misuse of ARIA attributes, which can unintentionally make accessibility worse than if no ARIA had been added at all.
      ]
    ),

    pattern-section(
      [Examples],
      [
        @native-html-example showcases a modal built with the native HTML ``` <dialog>``` element in combination with the ``` Invoker Commands API```. This provides the necessary semantics and built-in focus management without requiring custom JavaScript to implement the expected functionality. @the_dialog_element @command_event_interface @the_button_element

        #figure(
          align(left,
            ```html
            <button
              type="button"
              commandfor="my-dialog"
              command="show-modal">
              Open Modal
            </button>

            <dialog id="my-dialog" closedby="any">
              <p>This modal does not need any JavaScript!</p>
              <button
                type="button"
                commandfor="my-dialog"
                command="close">
                Close Modal
              </button>
            </dialog>
            ```
          ),
          caption: [Making use of the ``` <dialog>``` element in combination with the ``` Invoker Commands API``` for a slim and clearly structured modal.],
        ) <native-html-example>

        In @aria-describedby-example, the button's accessible description is extended with the paragraph directly beneath it. This ensures that the additional context is announced by screen readers when the button receives focus, without requiring users to search for the related information themselves. This example demonstrates how ARIA can complement native HTML semantics where additional context is needed, adding value without replacing or overriding the element's existing behaviour. @aria_describedby

        #figure(
          align(left,
            ```html
            <button aria-describedby="trash-desc">Move to trash</button>
            <p id="trash-desc">
              Items in the trash will be permanently removed after 30 days.
            </p>
            ```
          ),
          caption: [Providing screen reader users with additional context \ for a button using ``` aria-describedby```.],
        ) <aria-describedby-example>

        /*
        In @aria-hidden-example, the decorative icon inside the delete button is removed from the accessibility tree using ``` aria-hidden```. This prevents screen readers from announcing the icon's meaning _"wastebasket"_ before reading the button's actual label, _"Delete item"_. @aria_hidden

        #figure(
          align(left,
            ```html
            <style>
              .icon-trash::after {
                content: " \01F5D1";
              }
            </style>

            <button type="button">
              <span class="icon-trash" aria-hidden="true"></span>
              Delete item
            </button>
            ```
          ),
          caption: [Hiding decorative icon content from screen readers using ``` aria-hidden```.],
        ) <aria-hidden-example>
        */
      ]
    ),

    pattern-section(
      [Consequences],
      [
        Keyboard operability, screen reader announcements, and browser features such as Reader View, High Contrast Mode, and form autofill work reliably out of the box, requiring less code and reducing the risk of regressions.

        Native elements come with browser-specific default styles and occasional cross-browser quirks (e.g., vendor prefixes such as ``` ::-webkit``` for Chrome and ``` ::-moz``` for Firefox when applying browser-specific styling @vendor_prefixes), which may require targeted CSS normalization. Genuinely complex components that are not yet provided by native HTML elements still require careful implementation and disciplined ARIA state management.
      ]
    ),
  ),
  related-patterns: (),
  wcag-intro: "Related WCAG success criteria",
  wcag: (
    [Success Criterion 4.1.1 Parsing (Level A)],
    [Success Criterion 4.1.2 Name, Role, Value (Level A)],
    [Success Criterion 4.1.3 Status Message (Level AA)],
  ),
)
