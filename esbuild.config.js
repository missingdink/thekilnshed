const build = require("./config/esbuild.defaults.js");

// Fonts and other files referenced from CSS are loaded from this path.
// Include the site's base path so they resolve when the site is served
// from a sub-folder (e.g. GitHub Pages at /thekilnshed/).
const basePath = (process.env.BASE_PATH || "/").replace(/\/?$/, "/");

const esbuildOptions = {
  publicPath: `${basePath}_bridgetown/static`,
  globOptions: {
    excludeFilter: /\.(dsd\.css|dsd\.js)$/,
  },
};

build(esbuildOptions);
