# darktable Lua Documentation

This is the user documentation for the [darktable](https://darktable.org) [Lua](https://lua.org) extensions. The content is authored in markdown and rendered to HTML using [Hugo](https://gohugo.io) and to PDF and ePub using the [DITA Open Toolkit](https://dita-ot.org).

The documentation is primarily hosted at https://docs.darktable.org/lua/stable/. The current auto-built version of the website can be found at https://darktable-org.github.io/luadocs/.

## Contributing

Please see https://darktable-org.github.io/dtdocs/en/contributing/workflow/ for information about contributing content

## Obtaining and Building

### Cloning

The theme for the site uses https://gitlab.com/patdavid/hugo-bootstrap-bare as a git submodule.
In order to clone this submodule along with the site you just need to add the flag `--recurse-submodules` to the clone command:

    git clone --recurse-submodules https://github.com/darktable-org/luadocs.git

If you already have the site cloned, but haven't included the submodule before:

    git submodule update --init --recursive


### Hugo

This site is built with the static site generator Hugo, version 0.158.0 or newer.

#### SASS

The stylesheets are compiled with [Dart Sass](https://sass-lang.com/dart-sass/), which must be installed separately and available as `sass` in your `PATH`.
Hugo releases since v0.170.0 no longer support LibSass.

If cloning the repo fresh, remember to build the bootstrap assets locally:

```
cd ./themes/hugo-darktable-docs-theme/assets/
npm ci --ignore-scripts
```

`npm ci` installs exactly the versions pinned in `package-lock.json`; `--ignore-scripts` prevents the packages from running install scripts, which none of them needs. Run it again whenever `package-lock.json` changes.

### Updating

If you have the repo cloned but need to update things, it helps to make sure everything is up to date (since we are also using a submodule for the base theme).

As normal, from the project root directory, update things like normal:
```
git pull
```

Double check that the submodule is being updated as well:
```
git submodule update --init --recursive
```

And finally make sure the assets are built:
```
cd themes/hugo-darktable-docs-theme/assets/
npm ci --ignore-scripts
```
This should get things up and running.


### Building

You can build the HTML website locally, the production site to deploy to hosting, or the PDF.

## Local Website

Building the site to test locally can be done from the root of the repo.

```
hugo server -D --disableFastRender
```

The site should then be available at http://localhost:1313/luadocs/

## Production Website

Run the `hugo` command:

```
hugo
```

The static files are now available to deploy to a webhost in the `public` directory. This is currently performed automatically when new changes are pushed to the master branch, via github Actions.

## PDF

Ensure you have the [`weasyprint`](https://weasyprint.org) application installed; this will transform the generated HTML to PDF.

```
mkdir -p public
hugo server --disableFastRender --config config-pdf.yaml
weasyprint http://localhost:1313/luadocs/index.html public/darktable_lua_documentation.pdf
pkill hugo
```

The PDF is available in the `public` directory.
