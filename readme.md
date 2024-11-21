# This is my pico-8 workspace. 

It ain't much but it's honestly probably not working either LOL.

# How to clone this repo?

I am using git submodules for the first time. Probably so are you. Here's what I heard you have to do to get the full workspace. Sorry if this is pain, but I am including projects from others here and want to track changes independently.

```bash
git clone --recurse-submodules <carts-repo-url>
```

If you wonder how I added submodules well here's the trick:

```bash
git remote get-url origin # run this on some repo after you cloned it. copy the url to below command
git submodule add https://github.com/peabnuts123/pico8-emmylua-definitions.git pico8-emmylua-definitions/
```