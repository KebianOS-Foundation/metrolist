#
# Regular cron jobs for the metrolist package.
#
0 4	* * *	root	[ -x /usr/bin/metrolist_maintenance ] && /usr/bin/metrolist_maintenance
