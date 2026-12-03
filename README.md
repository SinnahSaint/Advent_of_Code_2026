# Advent of Code 2026

Ensure you have ruby 4.0.x (asdf/mise/etc)

`bundle install`

## Set up your AoC Cookie

Visit `https://adventofcode.com/`

Log in (with Github? or whatever)

Open web inspector, storage tab, cookies, copy session cookie value into new file
called `aoc_cookie`

## Create new day

```sh
bin/generate_day 1
```

## Running against the real data

```sh
# run all days and parts
bin/aoc
# run one day all parts
bin/aoc 3
# run one day one part
bin/aoc 11 b
```

## Run the specs

```sh
# run all specs
bundle exec rspec
# run specific spec
bundle exec rspec spec/filename_spec.rb
```
