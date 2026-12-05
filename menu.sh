#!/bin/bash
# Creator: Todor Uzunov a.k.a. Teo
# License: GNU - free like free speech and free beer for everybody!
# https://github.com/teou1/manjarocheatsheet
# https://forum.manjaro.org/t/my-manjaro-cheatsheet-in-a-menu-form/145943
# For the referenced external scripts check my other topics in the manjaro forum.
VERSION=05.12.2026-2
# Changelog: see github
#
# NOTE: if your display language is not English, prepend every command 
# containing grep, awk, sed (text processing tools) with LC_ALL=C 

# Check if dependencies are present and ask for installation if not
if ! [[ "$(which dialog)" =~ (dialog) ]] &>/dev/null; then
	echo "dialog dependency is not found, please install: sudo pacman -S dialog"
	exit 1
fi

tux () {
echo -e "                .88888888:.\n               88888888.88888.\n             .8888888888888888.\n             888888888888888888\n             88' _\`88'_  \`88888\n             88 88 88 88  88888\n             88_88_::_88_:88888\n             88:::,::,:::::8888\n             88\`:::::::::'\`8888\n            .88  \`::::'    8:88.\n           8888            \`8:888.\n         .8888'             \`888888.\n        .8888:..  .::.  ...:'8888888:.\n       .8888.'     :'     \`'::\`88:88888\n      .8888        '         \`.888:8888.\n     888:8         .           888:88888\n   .888:88        .:           888:88888:\n   8888888.       ::           88:888888\n   \`.::.888.      ::          .88888888\n  .::::::.888.    ::         :::\`8888'.:.\n ::::::::::.888   '         .::::::::::::\n ::::::::::::.8    '      .:8::::::::::::.\n.::::::::::::::.        .:888:::::::::::::\n:::::::::::::::88:.__..:88888:::::::::::'\n \`'.:::::::::::88888888888.88:::::::::'\n       \`':::_:' -- '' -'-' \`':_::::'\`"
}

# Set custom theme if there is one - 2 examples, black-red and black-green in github. If the file is not found default is grey-blue. 
export DIALOGRC=/home/$USER/.dialogrctheme

OPTIONS=(
"pacman-mirrors" "Mirror Sync status and branch"
"sudo pacman-mirrors -f" "Refresh the mirror list" # sudo pacman-mirrors --country Germany --api --protocol https
"checkupdates" "Check for repo updates without downloading or installing" # pamac install pacman-contrib
"sudo pacman -Syu" "Update all without AUR"
"DIFFPROG=meld pacdiff -s" "Run pacdiff with Meld to compare changed configs" # pamac install meld
"pacman -Qm" "List foreign (AUR) packages"
"pacman -Qdt" "List orphaned packages"
"sudo pacman -Rsu \$(pacman -Qtdq)" "Remove orphaned packages"
"yay -Qua" "Check for updates of AUR with YAY, do not update" # pamac install yay
"yay -Sua" "Update only AUR packages with YAY" # pamac install yay
"yay -Scc" "Clean YAY, Pacman and Pamac cache" # pamac install yay
"sudo rm /var/cache/pacman/pkg/download*/*; sudo rmdir /var/cache/pacman/pkg/download*" "Remove the temporary download cache folders from ALPM" # if yay -Scc errors out on download folders
"flatpak update" "Check for flatpak updates and update"
"flatpak uninstall --unused" "Remove orphaned (unused) flatpak runtimes"
"rm -rfv /var/tmp/flatpak-cache-*" "Clean flatpak cache"
"journalctl -b -p3 --no-pager" "Show journal errors from current boot"
"journalctl -b -1 -p3 --no-pager" "Show journal errors from previous boot"
"journalctl -b -t systemd" "Show systemd bootlog only (q to exit)"
"journalctl -k" "Show kernel log (q to exit)"
"sudo fstrim -v /" "Trim the root of the SSD" #normally runs weekly automatically
"journalctl --since yesterday -t modulejail --no-pager" "Listing blocked modules from last 24 hours (full log)" # for realtime notification and more info https://forum.manjaro.org/t/howto-modulejail/187877
"journalctl --since yesterday -t modulejail --no-pager | awk -F'blocked: ' '/blocked: / {split(\$2, a, \" \"); if (!seen[a[1]]++) print a[1]}'" "Filtered list of blocked modules from last 24 hours"
"read dependent; modprobe --show-depends \$dependent" "Show dependencies for a module. Paste module name" # produces artifacts with modulejail on, but works
"sudo micro /etc/modulejail/whitelist.conf" "Edit modulejail whitelist.conf" # install micro or edit to use nano, vi, vim, whatever you like
"sudo modulejail -p desktop --verbose-logging" "Apply modulejail profile desktop"
"sudo /root/verifier.sh -update" "Regenerate hashes for the boot files after update" # requires the extra script, see https://forum.manjaro.org/t/utility-script-my-take-on-a-verified-boot/164729
"sudo updatedb" "Update database for locate" #normally runs daily automatically
"systemctl list-units --user --failed && systemctl list-units --failed" "Check for failed systemd units"
"sudo \$HOME/.local/bin/user-analysis.sh q" "Check for unused but unlocked user accounts" #https://github.com/graysky2/user-analysis/
"sudo \$HOME/.local/bin/user-analysis.sh f" "Fully lock the unused accounts" 
"coredumpctl" "Check for coredumps"
"sudo rm -f /var/lib/systemd/coredump/*" "Clear coredumps on disk" #normally runs biweekly automatically
"sudo smartctl --all /dev/nvme0" "S.M.A.R.T. status of the disk and write cycles" # smartctl --scan
"inxi -zv8" "Gather system info with inxi (privacy filtered)"
"sudo checkupdates -d" "Download all updates to cache for fast install later" # pamac install pacman-contrib
"pamac update --aur --force-refresh" "Force refresh and fix AUR database in pamac"
"pamac update --aur" "Pamac update AUR packages"
"wavemon" "Run wavemonitor to check Wifi channel and strength" # pamac install wavemon
"nmcli dev wifi" "List wifi networks around with strength and channel"
"\$HOME/.local/bin/mapare -IP" "Use MAPARE to check if missing default packages in Manjaro" # https://gitlab.com/cscs/mapare/-/raw/main/mapare
"sudo pacman -Qk 2>/dev/null | grep -v ' 0 missing files' " "Check for missing files from packages"
"sudo pacman -Qkk | grep -v ' 0 altered files' | grep -v 'backup file' " "Check for altered files from packages (expect false positives)"
"cd \$HOME/Downloads/archcanary && git pull && ./archcanary.sh --refresh --full" "Archcanary - update, refresh database and run" # cd ~/Downloads && git clone https://github.com/musqz/archcanary.git
"read fileowner; pacman -Qo \$fileowner" "Which package owns an existing file (paste filepath)"
"read whogotit; sudo pacman -Fyx \$whogotit" "Which (installed or not) package owns a file (paste filename, online check)"
"rm -f ~/.bash_history-*.tmp" "Clean tmp bash history files"
"rm -f ~/.cache/totem/stream-buffer/*" "Clean Totem stream cache"
"du -sh -t +100M ~/.cache/* ~/.config/* ~/.local/share/*" "Show hidden spaceeaters above 100M in HOME"
"journalctl --disk-usage" "Show journal size"
"sudo journalctl --vacuum-time=2weeks" "Cut journal to 2 weeks" # that probably also sets it fixed on 2 weeks
"sudo nethogs" "Display the apps making most network traffic. Exit with q" # pamac install nethogs
"sudo netscanner" "Netscanner. Exit with q" # pamac install netscanner
"read nethog; ss -tuap | grep \$nethog" "Show all network connections of an app (paste name or pid)" 
"read ipaddress; whois \$ipaddress" "Whois (paste ip address)"
"sudo netstat -tulpn" "List all processes, listening on a network port"
"bmon" "Bandwidth monitor and network (error) statistics"
"sudo iotop -o -b" "Continuously list processes with disk activity, ctrl-c to stop"
"read process; sudo lsof -p \$process | grep -E \"REG|DIR\"" "List all open files for a given process (paste PID or TID)"
"sudo find / -xdev -mmin -1 2>/dev/null" "List files which were edited in the last minute"
"time echo \"scale=5000; 4*a(1)\" | bc -l > /dev/null" "A 10-20 sec. cpu benchmark using bc to calculate PI" # pamac install bc
"watch -e -n 1 sensors" "Read sensors every second, press CTRL-C to exit"
"stress -c 16" "Stress the CPU for thermal or throttling tests, CTRL-C stops"
"vnstat -d --style 0 --limit 5 | grep -v estimated && vnstat -m --style 0 --limit 3 | grep -v estimated" "Traffic statistic for the last days and current month" # install vnstat and start daemon
"systemctl start --user spotlight.service" "Spotlight background refresh" # requires the extra script, see https://forum.manjaro.org/t/spotlight-wallpaper-changer-for-xfce/181665
"xfce4-terminal --hold -e \"journalctl -t spotlight --no-pager\"" "Spotlight background info" # requires the extra script, see above or https://github.com/teou1/spotlight-xfce/
"sudo conservation_mode.sh 0" "Temporary disable Ideapad battery conservation mode" # pamac build conservation_mode
"===========================                                                                                              ; clear; echo -e \"This is just a separator, did you expect it to do something?\"; sleep 3; echo -e \"\\n\\nOK, since you are patient...\"; sleep 2; echo -e \"\\n\\nTux says hello! \"; sleep 2; clear; tux " "                                                                                                                                                                                                                                                                                                                                                    " # this shitty padding of spaces is just to control the column widths since they are guessed automagically. 1 character is offset with 10 spaces
"Manjaro cheatsheet settings                                                                                              ; clear; settings" " "
)

# check for updates if you have jq and curl installed
UPDATE=" "
if [[ "$(which curl)" =~ (curl) && "$(which jq)" =~ (jq) ]] &>/dev/null; then
VERSIONONLINE=$(curl -s --max-time 1 "https://api.github.com/repos/teou1/manjarocheatsheet/releases/latest" | jq -r '.name')
[[ ! $VERSIONONLINE ]] || if [ $VERSION != "$VERSIONONLINE" ]; then UPDATE="Latest version on https://github.com/teou1/manjarocheatsheet is $VERSIONONLINE"; fi
else
UPDATE="Install curl and jq to automatically check for updates"
fi

customcmds="/home/$USER/.config/cheatsheetcommands"

settings () {
	echo "Manjaro cheatsheet by Teo source - https://github.com/teou1/manjarocheatsheet"
	echo ""
	echo -e "You will be notified for updates in the titlebar, if you have \033[1mcurl\033[0m and \033[1mjq\033[0m."
	echo ""
	echo "Currently there is only one setting :) - customization of the command list."
	echo "By default there is a builtin list of commands. If you want to rearrange it,"
	echo "or maybe add or delete a command, the list can be copied to a separate file,"
	echo "and will NOT be changed on update of the main script. Remember: the input is"
	echo "eval-ed without being sanitized! The format of the file will be:"
	echo "COMMAND"
	echo "DESCRIPTION"
	echo "(each on new line, description below the corresponding command)"
	echo ""
	echo -e "Do you want to copy all commands to \033[1m/home/$USER/.config/cheatsheetcommands\033[0m ?"
	echo "If you later delete this file, the default builtin list and order will be used."
	echo ""
	echo -e "Press \033[1mc\033[0m to copy defaults to file (it will be overwritten so backup your changes)"
	echo -e "press \033[1me\033[0m to edit the file with the micro or nano editor,"
	echo -e "press \033[1md\033[0m to delete the custom file and use defaults, any other key cancels:"
	read -n 1 -s -r -p "" REPLY2;
	echo ""
	if [[ $REPLY2 == "c" ]]; then printf '%s\n' "${OPTIONS[@]}" > "$customcmds"; echo "File saved, filled with defaults!"; fi
	if [[ "$(which micro)" =~ (micro) ]] &>/dev/null; then EDTR=micro; else EDTR=nano; fi
	if [[ $REPLY2 == "e" ]]; then $EDTR "$customcmds"; echo "File edited, restart for the changes to take effect!"; fi
	if [[ $REPLY2 == "d" ]]; then rm -f "$customcmds" && echo "File deleted or not found!" || echo "Error ocurred!"; fi
	echo ""
	# clear
}

if [[ -f "$customcmds" ]]; then mapfile -t OPTIONS < "$customcmds"; fi

while true; do
CHOICE=$(dialog --clear \
		--no-shadow \
		--keep-tite \
		--scrollbar \
		--ok-label "Press Enter to run command" \
		--cancel-label "Press ESC to exit" \
		--cursor-off-label \
                --backtitle "" \
                --title "A Manjaro cheatsheet by Teo, ver. $VERSION" \
		--menu "$UPDATE" \
                79 185 0 \
                "${OPTIONS[@]}" \
                2>&1 >/dev/tty)
[[ $CHOICE ]] || break
echo "$CHOICE"
echo ""
eval "$CHOICE"
echo ""
# read -n 1 -s -r -p "Press q to quit, s for settings, any other key returns to cheatsheet." REPLY;
read -n 1 -s -r -p "Press q to quit, any other key returns to cheatsheet." REPLY;
echo ""
echo ""
echo "====================================================================="
echo ""
if [[ $REPLY == "q" ]]; then break; fi
# if [[ $REPLY == "s" ]]; then settings; fi
done
