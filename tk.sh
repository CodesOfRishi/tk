#!/usr/bin/env bash

# rg --line-number -i -e "^.*\]\s+.*\@drravirkumar.*\s+(\#|\[\w+\:\:|).*$" 'My Tasks.md' | bat --language=markdown --style="header,header-filename,grid"
# add feature to search case-insensitive
# add feature to filter task with multiple status types (todo, done, in-progress, cancelled)
# add feature to search/filter with multiple tags
# add feature to search/filter with invert match (rg -v)
# check out `rg --smart-case`

name=""
tags=""
status="-\\s\\[.*\\]"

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
		status="${status//all/-\\s\\[.*\\]}"
		status="${status//todo/-\\s\\[\\s\\]}"
		status="${status//in-progress/-\\s\\[\/\\]}"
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

tags_commas="${tags//[^|]/}"
no_tags="${#tags_commas}"
# no_tags=$((no_tags + 1))
unset tags_commas

tags_regex_terms="\#${tags}"
while [[ "${no_tags}" -gt 0 ]]; do
	tags_regex_terms="${tags_regex_terms}\s+\#${tags}"
	no_tags=$((no_tags - 1))
done

if [[ "${tags_regex_terms}" == "\#" ]]; then
	tags=""
else
	tags="${tags_regex_terms}"
fi
unset tags_regex_terms

# --regexp="^${task_status}\s+.*${search_term}.*\s+(\#|\[\w+\:\:|).*$" \
# --regexp="#trading-investment" \
# --regexp="\#skill-up" \
# --regexp="^${task_status}\s+.*${name}.*\s+(\#|\[\w+\:\:|).*$" \
command rg \
	--smart-case \
	--line-number \
	--regexp="^${status}\s+.*${name}.*\s+${tags}\s+(\#|\[\w+\:\:|).*$" \
	'/mnt/d/Softwares/Obsidian/ObsidianVault - RishiK/Tasks/My Tasks.md' |
	command bat --language=markdown --style="header,header-filename,grid"
# command glow
