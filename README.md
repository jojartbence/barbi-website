# BarbiWebsite

This project was generated using [Angular CLI](https://github.com/angular/angular-cli) version 21.0.1.

## Environment Setup

### Web3Forms API Key

The contact form uses [Web3Forms](https://web3forms.com/) to send emails. You need to set up your API key:

1. Copy `src/config.example.ts` to `src/config.ts`
2. Replace `YOUR_WEB3FORMS_ACCESS_KEY_HERE` with your actual Web3Forms access key
3. Never commit `src/config.ts` to version control (it's in `.gitignore`)

## Contributing

### Build and host locally

```bash
npm install
ng serve --host 0.0.0.0
```

### Publish to web hosting via SSH

Copy `config/deploy.config.example` to `config/deploy.config` and configure the deployment destination. The local config is gitignored. To build and publish the site, run:

```bash
npm run deploy
```

### Publish to github pages (no longer in use)

```bash
git checkout main
ng serve --host 0.0.0.0
# ... Do your changes ...
# ... Commit and push your changes to main ...
# Update github pages branch while keep main checked out:
ng build --base-href "https://jojartbence.github.io/barbi-website/"
angular-cli-ghpages --dir=dist/barbi-website/browser
```

## Development server

To start a local development server, run:

```bash
ng serve
```

Once the server is running, open your browser and navigate to `http://localhost:4200/`. The application will automatically reload whenever you modify any of the source files.

## Code scaffolding

Angular CLI includes powerful code scaffolding tools. To generate a new component, run:

```bash
ng generate component component-name
```

For a complete list of available schematics (such as `components`, `directives`, or `pipes`), run:

```bash
ng generate --help
```

## Building

To build the project run:

```bash
ng build
```

This will compile your project and store the build artifacts in the `dist/` directory. By default, the production build optimizes your application for performance and speed.

## Running unit tests

To execute unit tests with the [Vitest](https://vitest.dev/) test runner, use the following command:

```bash
ng test
```

## Running end-to-end tests

For end-to-end (e2e) testing, run:

```bash
ng e2e
```

Angular CLI does not come with an end-to-end testing framework by default. You can choose one that suits your needs.

## Additional Resources

For more information on using the Angular CLI, including detailed command references, visit the [Angular CLI Overview and Command Reference](https://angular.dev/tools/cli) page.
