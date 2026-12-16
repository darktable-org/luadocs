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

#### SASS

The stylesheets are compiled with [Dart Sass](https://sass-lang.com/dart-sass/), which must be installed separately and available as `sass` or `dart-sass` in your `PATH`.
Hugo releases since v0.170.0 no longer support LibSass.

If cloning the repo fresh, remember to build the bootstrap assets locally:

```
cd ./themes/hugo-darktable-docs-theme/assets/
npm ci --ignore-scripts
```

`npm ci` installs exactly the versions pinned in `package-lock.json`; `--ignore-scripts` prevents the packages from running install scripts, which none of them needs. Run it again whenever `package-lock.json` changes.

### Updating

From the project root directory, update things like normal:
```
git pull
```

And make sure the assets are built:
```
cd themes/hugo-darktable-docs-theme/assets/
npm ci --ignore-scripts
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

It installs the theme assets, builds the site and writes it to the `public` directory. On every push to the master branch a GitHub Action runs it in the deployment image, checks the links within the built site and publishes it to https://darktable-org.github.io/luadocs/. Pull requests run the same build and link check.
