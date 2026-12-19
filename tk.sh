#!/usr/bin/env bash

# rg --line-number -i -e "^.*\]\s+.*\@drravirkumar.*\s+(\#|\[\w+\:\:|).*$" 'My Tasks.md' | bat --language=markdown --style="header,header-filename,grid"
# add feature to search case-insensitive
# add feature to filter task with multiple status types (todo, done, in-progress, cancelled)
# add feature to search/filter with multiple tags
# add feature to search/filter with invert match (rg -v)
# check out `rg --smart-case`

name=""
tags=""

while [[ $# -gt 0 ]]; do
	case "${1}" in
	"-n" | "--name")
		name="${2}"
		shift 2
		;;
	"-t" | "--tags")
		tags="${2//,/|}"
		tags="(${tags//\//\\\/})"
		shift 2
		;;
	"-s" | "--status")
		status="${2//,/|}"
		shift 2
		;;
	*)
		printf "%s\n" "ERROR: Unknown option: ${1}" >&2
		exit 1
		;;
	esac
done

# printf "%s\n" "Tags: ${tags}"
# printf "%s\n" "Status: ${status}"

tags_commas="${tags//[^|]/}"
no_tags="${#tags_commas}"
# no_tags=$((no_tags + 1))
unset tags_commas

printf "%s\n" "No. of tags: ${no_tags}"

tags_regex_terms="\#${tags}"
while [[ "${no_tags}" -gt 0 ]]; do
	tags_regex_terms="${tags_regex_terms}\s+\#${tags}"
	no_tags=$((no_tags - 1))
done

if [[ "${tags_regex_terms}" == "\#" ]]; then
	tags=""
else
	tags="${tags_regex_terms}"
	unset tags_regex_terms
fi
printf "%s\n" "Tags regex: ${tags}"

# # test
# for arg in "${@}"; do
# 	echo "${arg}"
# done
#
# is_option=false
# while i -eq "$#"; do
# 	if [[]]; then
# 		//
# 	elif [[]]; then
# 	fi
# 	i=$((i + 1))
# done

# search_term="$*"
# task_status="-\s\[.*\]" # all status
# task_status="-\s\[x\]" # cancelled status
task_status="-\s\[\s\]" # cancelled status

# --regexp="^${task_status}\s+.*${search_term}.*\s+(\#|\[\w+\:\:|).*$" \
# --regexp="#trading-investment" \
# --regexp="\#skill-up" \
# --regexp="^${task_status}\s+.*${name}.*\s+(\#|\[\w+\:\:|).*$" \
command rg \
	--smart-case \
	--line-number \
	--regexp="^${task_status}\s+.*${name}.*\s+${tags}\s+(\#|\[\w+\:\:|).*$" \
	'/mnt/d/Softwares/Obsidian/ObsidianVault - RishiK/Tasks/My Tasks.md' |
	command bat --language=markdown --style="header,header-filename,grid"
# command glow
