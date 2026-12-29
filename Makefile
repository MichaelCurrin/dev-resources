default: install

all: hooks install build

h help:
	@grep '^[a-z]' Makefile


.PHONY: hooks
hooks:
	cd .git/hooks && ln -s -f ../../hooks/pre-push pre-push

install:
	bundle config set --local path vendor/bundle
	bundle install

upgrade:
	bundle clean
	bundle update


s serve:
	RUBYLIB="./lib$${RUBYLIB:+:$$RUBYLIB}" bundle exec jekyll serve --trace --livereload
i serve-i:
	RUBYLIB="./lib$${RUBYLIB:+:$$RUBYLIB}" bundle exec jekyll serve --trace --livereload --incremental

build:
	RUBYLIB="./lib$${RUBYLIB:+:$$RUBYLIB}" JEKYLL_ENV=production bundle exec jekyll build --trace
