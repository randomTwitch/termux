#this block is for twitch app only
echo $1 |& grep "https...www.twitch.tv.*" >& /dev/null; set s=$status; #echo $s; set a=$<;
if ( $s == 1) then;
    #wait; exit 3;
    wait; goto label0;
endif
set e=`echo $1 | sed -e 1,2s/https...www.twitch.tv.// | sed -e 1,2s/http...m.twitch.tv.//`;
if ( $s == 0 ) then;
    #set a=$<;
	grep /$e/ $p1 >& /dev/null; set s=$status;
	if ( $s == 0 ) then;
		(termux-toast "$e found in 1stTwitchRed.ascii";&);&; (play-audio $mgs_error;&)&;
		(am start -n tv.twitch.android.app/tv.twitch.android.app.core.LandingActivity -d bingo;&);&;
		#(am start -n com.android.chrome/com.google.android.apps.chrome.Main > /dev/null;&);&
		#(am start -n mark.via.gp/mark.via.Shell;&);&;
		wait; exit 1;
	endif

	grep /$e/ $p2 >& /dev/null; set s=$status;
	if ( $s == 0 ) then;
		(termux-toast "$e found in 2ndTwitchViolet.ascii";&);&; (play-audio $mgs_error;&)&;
		(am start -n tv.twitch.android.app/tv.twitch.android.app.core.LandingActivity -d bingo;&);&;
		#(am start -n com.android.chrome/com.google.android.apps.chrome.Main > /dev/null;&);&
		#(am start -n mark.via.gp/mark.via.Shell;&);&;
		wait; exit 1;
	endif

	grep /$e/ $p3 >& /dev/null; set s=$status;
	if ( $s == 0 ) then;
		(termux-toast "$e found in 3rdTwitchLblue.ascii";&);&; (play-audio $mgs_error;&)&;
		(am start -n tv.twitch.android.app/tv.twitch.android.app.core.LandingActivity -d bingo;&);&;
		#(am start -n com.android.chrome/com.google.android.apps.chrome.Main > /dev/null;&);&
		#(am start -n mark.via.gp/mark.via.Shell;&);&;
		wait; exit 1;
	endif

	grep /$e/ $p4 >& /dev/null; set s=$status;
	if ( $s == 0 ) then;
		(termux-toast "$e found in 4thTwitchWhite.ascii";&);&; (play-audio $mgs_error;&)&;
		(am start -n tv.twitch.android.app/tv.twitch.android.app.core.LandingActivity -d bingo;&);&;
		#(am start -n com.android.chrome/com.google.android.apps.chrome.Main > /dev/null;&);&
		#(am start -n mark.via.gp/mark.via.Shell;&);&;
		wait; exit 1;
	endif

    #set a=$<;
    set l = `echo $1 | sed 1,2s/www/m/`/home;
    #(am start -a android.intent.action.VIEW -d "$l" > /dev/null;&);&
    termux-clipboard-set $l;
    #(am start -n com.android.chrome/com.google.android.apps.chrome.Main > /dev/null;&);&
    (am start -n mark.via.gp/mark.via.Shell;&);&;
    #unset l s c e ee p0 p1 p2 p3 p4 mgs_error mgs_exit mgs_pass;
    wait; exit 2;
endif

label0:
wait; exit 3;
