unit ubugsGKJ;

interface

implementation
(*

1. File menu to big
This size is determined by the length of the memorized paths

4. Pattern search gives similar results, small difference might be explained by new search parameter functions (will test further).

Right.

5. Un-checking Base line prob.type in search parameters results in an error message � trying to continue with searching then halts the RC. Search could only be stopped with Task Manager

Unchecking should not be possible; I have removed it as well as for the significance lefvel which could not be unchecked

6. The question mark / hint bottoms in the search menu do not work.

These should have been removed as I did not find the time to write the texts. I have removed them.

7. a) In menu Project the Overview Charts will open a window called Fbasecharts.
The chart should have the same name as in menu

 Fixed.

 b)functions must also be explained in detail in the online help and manual

 Right.  (But a quick help box in the view would be very nice to have also...not enough time.)

8. In Diagram Display the ShowLines option can not be un-checked.

Fixed. Checkbox removed.


9. Search for T-packets for all files will only search in highlighted file and by clicking on the other file it will reset the other to original search findings (as Select All Patterns would do).
10. Show Path and Packet Graph buttons only show icons if a file has coordinated and/or user has searched for packets. Maybe icons should be visible but a hint would inform user if coordinates are not present or packet search has not been carried out.
11. Search for T-Compositions will reset the both files to original search findings when going between them (as Select All Patterns would do).
12. Searching for T-Markers will deliver markers for both files but user is unable to revert to original search findings with Select All Patterns. This seems to apply to all options in menu Current Pattern. This might be an option the user would check � I can imagine in some cases the user would want to brows between files without reverting them to original states.
13. Menu Current Pattern > Graphic Display > Instant Chart does not deliver anything � same for Location in Circle Chart (it they are to be activated by other functions user should be notified or options deactivated until then).
14. Menu Current Pattern > UnSelect this Pattern does not seem to work.
15. Menu Current Pattern > Select Similar Patterns results in an error message. 
 
 16. In Menu Current set Reset All in Marked and Colored Patterns does not seem to work, it does not revert to original results.
17. In Menu Current > number of options are unavailable.
18. Length and Level Charts do not always work � selecting them will sometime activate the State Data Chart, something user can not change between them � and using the desktop icon and moving from Length, Level, N and then to Event Time Plot icon on the right bottom will result in deactivating Length, Level and N.
19. In Menu Current > not sure when Unselect segment crossing patterns should work.
20. Quantitative Selection sometimes results in an error message
 
________________________________________



*)

end.
