#import "../../template.typ": pattern-page, pat-ref, pattern-section

#pattern-page(
  title: [Respect Preferences],
  stars: 1,

  description: (
    pattern-section(
      [Problem],
      [
        How can a web application automatically adapt to accessibility preferences configured at the operating system or browser level, particularly regarding visual presentation and motion, without requiring users to configure every website individually, while still allowing them to override these preferences for specific contexts?
      ]
    ),

    pattern-section(
      [Context],
      [
        Users configure accessibility preferences, such as reduced motion, increased contrast, forced colors, or a preferred color scheme, at the operating system or browser level and visit a web application that uses visual styling, animations, or theming.
      ]
    ),

    pattern-section(
      [Forces],
      [
        - Users configure accessibility preferences once at the operating system or browser level, _but_ many web applications only respect ``` prefers-color-scheme``` while ignoring other preference media features.
        - Providing application-level preference settings gives users additional control, _yet_ requiring them to configure these settings on every website creates repetitive friction when equivalent system-level preferences are already available.
        - System-level preferences provide a useful baseline for adapting an application, _but_ individual needs can vary depending on the context, making a universal preference unsuitable for every situation.
      ]
    ),

    pattern-section(
      [Solution],
      [
        Treat operating system and browser preferences as the initial baseline by responding to standard CSS media features, such as ``` prefers-reduced-motion```, ``` prefers-contrast```, ``` forced-colors```, and ``` prefers-color-scheme```, before introducing application-specific overrides. @media

        Allow users to modify these preferences when their needs change depending on the context, rather than assuming that system-level settings are always suitable. Users should not have to configure anything unless they want to deviate from their system preferences. Persist explicit overrides locally, for example, using ``` localStorage```, when this aligns with the application's privacy and storage policies. Otherwise, keep overrides session-scoped and gracefully fall back to the system preferences.
      ]
    ),

    pattern-section(
      [Examples],
      [
        @prefers-color-scheme demonstrates how the widely supported ``` prefers-color-scheme``` media feature can be used to change CSS custom properties holding background and text colours. These properties can then be reused throughout the application to maintain consistent styling while respecting the user's preferred colour scheme.

        #figure(
          align(left,
            ```css
            body {
              --background-color: #FFFFFF;
              --text-color:       #000000;
            }

            @media (prefers-color-scheme: dark) {
              body {
                --background-color: #18191B;
                --text-color:       #FFFFFF;
              }
            }
            ```
          ),
          caption: [Changing CSS custom property values depending on the \ user's ``` prefers-color-scheme``` setting.],
        ) <prefers-color-scheme>

        @prefers-reduced-motion provides a simplified example of respecting the user's preference regarding animated content through the ``` prefers-reduced-motion``` media feature. Although the example disables animations, it deliberately does not remove transitions. Reduced motion does not necessarily mean that all transitions should be eliminated, as some carefully controlled transitions can still improve the user experience. For example, a subtle transition when switching colour themes can prevent abrupt visual changes that might otherwise cause discomfort or strain. The key is to avoid unnecessary motion while retaining transitions where they provide a genuine benefit.

        #figure(
          align(left,
            ```css
            @media (prefers-reduced-motion: reduce) {
              .animated {
                animation: none;
              }
            }
            ```
          ),
          caption: [Disabling animations for elements with the ```.animated``` class when \ the user prefers reduced motion.],
        ) <prefers-reduced-motion>

        A more comprehensive implementation of the *Preferences Widget* was developed in a previous project that served as preparation for this one. It not only respects users' system-level preferences but also allows for custom extensions and persistent preference overrides stored in the ``` localStorage```. The previous project also included a separate implementation called *Custom Property Toggle*, which provides a light and dark theme switch using CSS custom properties. Both implementations served as inspiration for this pattern. @p8

        #pagebreak()
      ]
    ),

    pattern-section(
      [Consequences],
      [
        Users who configure accessibility preferences at the operating system or browser level benefit from a more comfortable experience across websites without having to configure each one individually. They still retain the ability to override these preferences on a per-site basis when their needs differ depending on the context.

        However, supporting multiple preference combinations increases the number of visual states that need to be designed and tested, adding considerable complexity to the development and maintenance process. Persisting user preferences locally to provide a consistent experience for returning visitors may also introduce legal requirements, depending on the region and how the stored data is used. If this requires a consent dialog solely for storing accessibility preferences, it can introduce unnecessary friction, particularly in otherwise simple applications.
      ]
    ),
  ),
  /* TODO: related to the following pattern - *Remember Me*. */

  related-patterns: (
    pat-ref("Web Usability (WU)", "Return Visitors", bib: <web_usability>),
    pat-ref("Web Usability (WU)", "Follow Standards", bib: <web_usability>),
  ),
  wcag-intro: "Related WCAG success criteria",
  wcag: (
    [Success Criterion 1.4.3 Contrast (Minimum) (Level AA)],
    [Success Criterion 1.4.6 Contrast (Enhanced) (Level AAA)],
    [Success Criterion 1.4.11 Non-text Contrast (Level AA)],
    [Success Criterion 2.3.3 Animation from Interactions (Level AAA)],
    [Success Criterion 2.2.2 Pause, Stop, Hide (Level A)],
  ),
)
