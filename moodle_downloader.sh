#!/usr/bin/env bash

# Definitions
# view_url:
# 	the php endpoint redirecting to the actual resource
# 	e.g. https://elearning.unime.it/mod/resource/view.php?id=1
#
# resource_url:
# 	the actual url of the resource's file

if (($# < 1)); then
	echo >&2 "usage: $0 <moodle_cookie>"
	exit 1
fi

RESOURCES_FILE=./resources.csv
COOKIE=$1

# get resource url from view_url
get_resource_url() {
	local view_url=$1

	set -e
	curl --cookie "$COOKIE" -I -o /dev/null --silent -w '%header{Location}' "$view_url"
	set +e
}

# get resource's file name from resource_url
get_filename() {
	local resource_url=$1
	echo "${resource_url##*/}"
}

lineno=0
base_url=""
while IFS=$'\n' read -r line; do
	((lineno++))
	if ((lineno == 1)); then
		if [[ ! $line =~ ^https://.* ]]; then
			echo >&2 "error: first line of resources file should be the base_url"
			exit 1
		fi
		base_url="$line"
		continue
	fi
	IFS=, read -r resource_id resource_name <<<"$line"

	view_url=${base_url}${resource_id}
	resource_url=$(get_resource_url "$view_url")

	filename=$(get_filename "$resource_url")
	file_ext=${filename##*.}

	# if no resource_name is specified in the csv file line
	# use the resource filename from the resource url
	if [[ -z $resource_name ]]; then
		resource_name=$filename
	fi

	# append file extension taken from resource_url
	# to avoid extension-content mismatches
	resource_name="$resource_name.$file_ext"

	echo "Downloading $resource_name"
	curl --cookie "$COOKIE" --silent --location "$resource_url" -o "$resource_name"
	exit_code=$?

	if ((exit_code != 0)); then
		echo "  failed to download $resource_name"
	else
		echo "  successfully downloaded $resource_name"
	fi
	echo
done <"$RESOURCES_FILE"
