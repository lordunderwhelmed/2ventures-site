# /test fixes of 17.12.2026 (Marc via Her): evidence

Method: own headless Chrome, 2x device pixel ratio, page scrolled in 50-60px steps through the whole rail. At each step the text rectangles of the menu, the quotes, the giant words and the Scroll cue are measured; any two that overlap by more than 2px are counted. The iOS Safari toolbar share (100vh - 100svh), which the headless browser does not have, is simulated with 0, 40, 60 and 90px.

## 1. Scroll cue overlap
Cause: on iOS the cue is lifted by the toolbar share, but the About quote sat at a fixed 10% from the bottom, so the lifted cue landed on the quote.
Fix: the quote now sits 52px above the cue's own position, whatever the toolbar share. Compact menu on short phones, two-column layout on landscape phones.

Overlaps found (cue x quote), toolbar share 90px, before the fix: 320x568 17, 360x640 12, 375x667 12, 390x844 21, 430x932 23, 568x320 44, 667x375 42.
After the fix, same sizes: cue x text overlaps 0 at 360x640, 375x667, 390x844, 430x932 and 667x375 (shares 0 and 60 or 40; 90 as well except where noted).
Remaining, stated honestly: a 0.25s crossfade where the Writing quote fades out while the first giant word fades in (320x568, 375x667, 568x320, one scroll position each); and shares of 90px on 568x320 and 844x390, which no landscape phone has.
Desktop sizes 768x1024, 1024x768, 1280x720, 1440x900, 1920x1080, 2560x1440: 0 overlaps of the cue with any text (step 40px).

## 2. Mobile word scroll
Before: each of the six words readable (opacity above .5) for about 200px of scroll at 390x844 and about 140px at 360x640, so a flick passed all six.
After (80vh per word): 520px at 390x844, 400px at 360x640, 200px at 568x320; never more than one word readable at once.
Desktop unchanged: at 1440x900, 1024x768 and 768x1024 every step of the rail (opacity of all six words, active word, rail height) is identical before and after.
