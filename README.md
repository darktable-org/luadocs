# darktable Lua Documentation

This is the user documentation for the [darktable](https://darktable.org) [Lua](https://lua.org) extensions. The content is authored in markdown and rendered to HTML using [Hugo](https://gohugo.io).

The documentation is primarily hosted at https://docs.darktable.org/lua/stable/. The current auto-built version of the website can be found at https://darktable-org.github.io/luadocs/.

## Contributing

Please see https://darktable-org.github.io/dtdocs/en/contributing/workflow/ for information about contributing content

## Obtaining and Building

### Cloning

The theme for the site is part of this repository (`themes/hugo-darktable-docs-theme`), so a normal clone is all you need:

    git clone https://github.com/darktable-org/luadocs.git

### Hugo

This site is built with the static site generator Hugo, version 0.158.0 or newer.

No other tools are needed: Hugo itself bundles the theme's CSS and JavaScript.

### Theme

The theme is the one of the user manual ([dtdocs](https://github.com/darktable-org/dtdocs)), and its folder is an exact copy. Change the theme in dtdocs only, then copy it from a clone of dtdocs next to this repository:

```
./tools/sync-theme.sh ../dtdocs
```

What sets this site apart (logos, colors, version path, no PDF) is configured under `params` in `config.yaml`, see the [README of the theme](themes/hugo-darktable-docs-theme/README.md). The logos in the header are part of the theme, those on the home page are in `content/` (`*.dark.*` is the version for the dark theme); the terms of the Lua logo are in the [README next to them](themes/hugo-darktable-docs-theme/assets/images/README.md).

### Updating

From the project root directory, update things like normal:
```
git pull
```

This should get things up and running.


### Deployment image

docs.darktable.org/lua/ is built with `./tools/build-all.sh` inside the container image `registry.opensuse.org/home/darix/apps/containers/hugo:latest`. The GitHub workflows use the same image. It is the reference environment.

To run the complete build using said container with podman locally:

```
podman run --rm --user root -v "$PWD":/luadocs:Z -w /luadocs registry.opensuse.org/home/darix/apps/containers/hugo:latest ./tools/build-all.sh
```

### Building

You can build the HTML website locally or the production site to deploy to hosting.

## Local Website

Building the site to test locally can be done from the root of the repo.

```
hugo server -D --disableFastRender
```

The site should then be available at http://localhost:1313/luadocs/

## Production Website

Run the build script, optionally with the base URL of the deployment:

```
./tools/build-all.sh https://darktable-org.github.io/luadocs/
```

It builds the site and writes it to the `public` directory. On every push to the master branch a GitHub Action runs it in the deployment image, checks the links within the built site and publishes it to https://darktable-org.github.io/luadocs/. Pull requests run the same build and link check.
