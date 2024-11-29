# This is my pico-8 workspace. 

# How to clone this repo?

I am using git submodules to track project changes independently. Here are the steps to clone this on a new machine (I haven't tried this yet)

```bash
git clone --recurse-submodules <carts-repo-url>
```

To set up this repo this was how I added the submodules.

```bash
git remote get-url origin # run this on some repo after you cloned it. copy the url to below command
git submodule add https://github.com/peabnuts123/pico8-emmylua-definitions.git pico8-emmylua-definitions/
```