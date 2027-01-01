# darktable Lua Documentation

This is the user documentation for the [darktable](https://darktable.org) [Lua](https://lua.org) extensions. The content is authored in markdown and rendered to HTML using [Hugo](https://gohugo.io).

The documentation is primarily hosted at https://docs.darktable.org/lua/stable/. The current auto-built version of the website can be found at https://darktable-org.github.io/luadocs/.

## Contributing

Please see https://darktable-org.github.io/dtdocs/en/contributing/workflow/ for information about contributing content

## Obtaining and Building

### Cloning

The theme for the site is part of this repository (`themes/hugo-darktable-docs-theme`), so a normal clone is all you need:

    git clone https://github.com/darktable-org/luadocs.git

### Updating

From the project root:

```
git pull
```

## Building

This site is built with the static site generator [Hugo](https://github.com/gohugoio/hugo) (version 0.158 or newer). No other tools are needed: Hugo itself bundles the theme's CSS and JavaScript.

You can use a prebuilt binary of the latest version for your system. A detailed guide for installation of the prebuilt binaries is given in the [Hugo installation documentation](https://gohugo.io/installation/).

### Deployment image

docs.darktable.org/lua/ is built with `./tools/build-all.sh` inside the container image `registry.opensuse.org/home/darix/apps/containers/hugo:latest`. The GitHub workflows use the same image. It is the reference environment.

To run the complete build using said container with podman locally:

```
podman run --rm --user root -v "$PWD":/luadocs:Z -w /luadocs registry.opensuse.org/home/darix/apps/containers/hugo:latest ./tools/build-all.sh
```

### Local Website for development

Building the site to test locally can be done from the root of the repo.

```
hugo server -D --disableFastRender
```

This makes the site available at http://localhost:1313/lua/development/ (you can see the URL in the output of the `hugo server` command).

### Production Website

Run the build script to generate the HTML output files:

```
./tools/build-all.sh
```

The static files are now available to deploy to a webhost in the `public` directory. They are built for the `baseURL` in `config.yaml`, https://docs.darktable.org/lua/development/. For another address, pass its URL to the script:

```
./tools/build-all.sh https://docs.darktable.org/lua/stable/
```

### Theme

The theme is the one of the user manual ([dtdocs](https://github.com/darktable-org/dtdocs)), and its folder is an exact copy. Change the theme in dtdocs only, then copy it from a clone of dtdocs next to this repository:

```
./tools/sync-theme.sh ../dtdocs
```

What sets this site apart (logos, colors, version path, no PDF) is configured under `params` in `config.yaml`, see the [README of the theme](themes/hugo-darktable-docs-theme/README.md). The logos in the header are part of the theme, those on the home page are in `content/` (`*.dark.*` is the version for the dark theme); the terms of the Lua logo are in the [README next to them](themes/hugo-darktable-docs-theme/assets/images/README.md).

## Deployment

On every push to the master branch a GitHub Action runs the build script in the deployment image, checks the links within the built site and publishes it to https://darktable-org.github.io/luadocs/. Pull requests run the same build and link check, and it also runs every night.
