#!/usr/bin/env bash

# rg --line-number -i -e "^.*\]\s+.*\@drravirkumar.*\s+(\#|\[\w+\:\:|).*$" 'My Tasks.md' | bat --language=markdown --style="header,header-filename,grid"
# add feature to search case-insensitive or `rg --smart-case`
# add feature to filter task with multiple status types (todo, done, in-progress, cancelled)
# add feature to search/filter with multiple tags
# add feature to search/filter with invert match (rg -v)
# input multiple files using the `-f` switch
# add feature to search/filter Due date
# add feature to search/filter Priority

name=".*"
tags=".*"
status="-\\s\\[.*\\]"
# priority="\w"

while [[ $# -gt 0 ]]; do
	case "${1}" in
	"-n" | "--name")
		name="${2}"
		shift 2
		;;
	"-t" | "--tags")
		# tags="${2//,/|}"
		# tags="(${tags//\//\\\/})"
		# tags="\\s+(\\#.+\\s|)(?=.*\\#${2//,/)\\s+(\\#.+\\s|)(?=.*\\#})"
		# tags="(?=.*\\#${2//,/)\\s+(\\#.+\\s|)(?=.*\\#})"
		tags="(?=.*\\#${2//,/)(?=.*\\#})"
		shift 2
		;;
	"-s" | "--status")
		status="(${2//,/|})"
		# status="${status//all/-\\s\\[.*\\]}"
		status="${status//todo/-\\s\\[\\s\\]}"
		status="${status//in-progress/-\\s\\[\\/\\]}"
		status="${status//cancelled/-\\s\\[-\\]}"
		status="${status//done/-\\s\\[x\\]}"
		shift 2
		;;
	*)
		printf "%s\n" "ERROR: Unknown option: ${1}" >&2
		exit 1
		;;
	esac
done

# # test
# printf "%s\n" "Status: ${status}"
# printf "%s\n" "Name: ${name}"
# printf "%s\n" "Tags: ${tags}"

command rg --line-number --pcre2 "^${status}" '/mnt/d/Softwares/Obsidian/ObsidianVault - RishiK/Tasks/My Tasks.md' |
	command rg --smart-case --pcre2 "(?=.*${name})(?=.*${tags})" |
	command bat --language=markdown --style="header,header-filename,grid"
# command rg --pcre2 "${tags}" |
# command rg --pcre2 "^${status}\s+.*${name}.*\s+${tags}\s+(\#.+|\[\w+\:\:|).*$" '/mnt/d/Softwares/Obsidian/ObsidianVault - RishiK/Tasks/My Tasks.md'
