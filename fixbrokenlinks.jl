#!/usr/bin/env julia

# fix all broken symbolic link in current directory
# usage fixbrokenlinks.jl old_string new_str
# replaces old_string with new_str in symbolic link target path

# Check if correct number of arguments provided
if length(ARGS) != 2
  filename = basename(@__FILE__)
  println("Replaces old_string with new_str in symbolic link target path for all broken links")
  println("Usage: $filename old_string new_string")
  exit(1)
end

old_string = ARGS[1]
new_string = ARGS[2]

# Find all symbolic links in current directory (non-recursive)
for link ∈ readdir(".")
  if islink(link) && !ispath(link)

    new_target = replace(readlink(link), old_string=>new_string)
    
    if isfile(new_target)
      println("Fixing $link")
      rm(link)
      symlink(new_target, link)
    else
      println("Cannot fix: $link (target not found: $new_target)")
    end
  end
end

exit(0)