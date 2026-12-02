module
public import Fmxai.Route

/-! # `/vibecheck/` -/

namespace Fmxai.Pages

open Sites Sites.Html Fmxai

@[expose] public section

/-- A way people took part, as the sign-up form offered it. -/
def role (heading : String) (body : List (Node Route .phrasing)) : Node Route .flow :=
  div [.cls "card"] [h3 [] [heading], p [] body]

/-- A sponsor: its name, linking to its site. -/
def sponsor (name url : String) : Node Route .flow :=
  ext' [.cls "sponsor"] url [name]

/-- The venue, 447 Battery St, on Google Maps. -/
def vibecheckVenueMapUrl : String :=
  "https://maps.google.com/?q=447+Battery+St,+San+Francisco,+CA"

/-- The Vibecheck hackathon page, kept as a record of the event now that it is over. -/
def vibecheck : Page Route :=
  { title := "Vibecheck — the usable formal methods hackathon"
    description := "Vibecheck was a hackathon on whether formal methods are ready for real-world software: teams built a piece of production software and formally verified it. Weekend of November 1, 2026, at TheGP, 447 Battery St, San Francisco. Read the write-up on LessWrong."
    body :=
      [ siteHeader "Vibecheck"
          ([ a [.href (.url "#writeup")] ["Write-up"], a [.href (.url "#about")] ["About"],
             a [.href (.url "#roles")] ["Who took part"], a [.href (.url "#sponsors")] ["Sponsors"],
             a [.href (.route .home)] ["FMxAI"] ] ++ navTail),
        div [.cls "hero"]
          [ div [.cls "container"]
              [ div [.cls "eyebrow"] ["Weekend of November 1, 2026 · TheGP, San Francisco"],
                h1 [] ["Vibecheck"],
                p [.cls "lede"] ["The usable formal methods hackathon. Teams built a piece of real-world production software, and formally verified it."],
                div [.cls "facts"]
                  [ div [] [strong [] ["Date"], " ", span [] ["· Weekend of November 1, 2026"]],
                    div [] [strong [] ["Where"], " ", span [] ["· ", ext vibecheckVenueMapUrl ["TheGP, 447 Battery St, San Francisco"]]],
                    div [] [strong [] ["Who"], " ", span [] ["· Competitors, experts and sponsors"]] ],
                div [.cls "btn-row"]
                  [ ext' [.cls "btn"] vibecheckWriteupUrl ["Read the write-up ↗"],
                    a [.cls "btn-ghost", .href (.url "#about")] ["What was this?"] ],
                div [.cls "promo"]
                  [ iframe [.cls "promo-frame", .src (vibecheckPromoUrl ++ "#embed"),
                      .title "Vibecheck promo animation"] [],
                    p [.cls "promo-caption"] ["A 25-second loop. Click it to pause, or ",
                      a [.href (.url vibecheckPromoUrl)] ["open it on its own page"],
                      " to jump between scenes."] ] ] ],
        «section» [.id "writeup"]
          [ div [.cls "container narrow"]
              [ h2 [] ["Write-up"],
                p [] ["What did we learn about whether formal methods are ready for mainstream software? Read ",
                  ext vibecheckWriteupUrl ["Reflections from Vibecheck, the formal methods hackathon"],
                  " on LessWrong."],
                div [.cls "btn-row"]
                  [ ext' [.cls "btn"] vibecheckWriteupUrl ["Read the write-up on LessWrong ↗"] ],
                p [.cls "mt-2"] ["The conversation continues on the ",
                  ext vibecheckZulipUrl ["Vibecheck Zulip"], ". Questions? Email ",
                  a [.href (.url contactUrl)] ["quinn@for-all.dev"], "."] ] ],
        «section» [.id "about"]
          [ div [.cls "container narrow"]
              [ h2 [] ["Is FM ready for prime time?"],
                p [] [ext "https://x.com/bcherny/status/2102543349102338309" ["Formal methods have officially entered the zeitgeist"],
                  ". But are these techniques actually ready for prime time?"],
                p [] ["We know FM can be brought to bear on stodgy academic software: basically mathematical in nature, not reliant on external dependencies, and lacking a GUI, a database, or third-party APIs. But could it be brought to bear on Microsoft Word, or Flappy Bird, or Claude Code? Is FM ready for truly mainstream adoption? Could the next hot YC company build its product to be formally verified from the very start, without needing to first complete a PhD at Carnegie Mellon?"],
                p [] ["To answer these questions, we ran a hackathon. Teams picked a piece of software people would actually use, built it, and set out to prove it correct. Some worked alone, some brought a team, and some found one in the room."] ] ],
        «section» [.id "roles"]
          [ div [.cls "container"]
              [ h2 [] ["Who took part"],
                p [.cls "narrow"] ["Competitors were people with little or no formal methods experience; experts were people with a lot of it."],
                div [.cls "cards"]
                  [ role "Compete" [strong [] ["Zero to not a lot of FM experience."], " Built a piece of real-world production software and formally verified it. Solo, with a team they brought, or with people they met on the day."],
                    role "Help" [strong [] ["Significant FM experience."], " A year or more of full-time work with at least one FM tool, or close to it. Walked around the room and unstuck competitors when they got stuck."],
                    role "Sponsor" ["Provided prizes, swag, food, compute, tokens, and other things that made the weekend go better."] ],
                div [.cls "callout mt-2"]
                  [ p [] ["We aimed for roughly ", strong [] ["five competitors to one expert"],
                      ", so there was always someone nearby who had seen your error before."] ] ] ],
        «section» [.id "sponsors"]
          [ div [.cls "container"]
              [ h2 [] ["Sponsors"],
                p [.cls "narrow"] ["Vibecheck was made possible by these organizations. Thank you."],
                div [.cls "sponsors"]
                  [ sponsor "Theorem" "https://theorem.dev",
                    sponsor "workers.io" "https://workers.io",
                    sponsor "Anthropic" "https://www.anthropic.com",
                    sponsor "TheGP" "https://www.thegp.com",
                    sponsor "Omni" "https://omni.co",
                    sponsor "Prime Intellect" "https://www.primeintellect.ai",
                    sponsor "Math Inc" "https://www.math.inc",
                    sponsor "Forall R&D" "https://for-all.dev",
                    sponsor "Atlas Ignota" "https://atlasignota.org",
                    sponsor "Lanyon AI" "https://lanyon.ai",
                    sponsor "Astrio Labs" "https://astriolabs.com",
                    sponsor "Harmonic" "https://www.harmonic.fun/",
                    sponsor "Party" "https://party.build",
                    sponsor "Random Labs" "https://randomlabs.ai",
                    sponsor "Ulyssean" "https://ulyssean.com",
                    sponsor "Antithesis" "https://antithesis.com",
                    sponsor "Datadog" "https://www.datadoghq.com",
                    sponsor "Apollo GraphQL" "https://www.apollographql.com"
                  ] ] ],
        siteFooter ] }

end

end Fmxai.Pages
