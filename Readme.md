# Tinkering with Reflex-FRP

This is a personal learning project designed to explore the **Reflex-FRP** framework and **Haskell Lenses**, which are heavily utilized within the Reflex ecosystem. This project is a technical exercise and is not intended for production use.

## Project Overview

The application is a reactive web-based password validator with the following features:

* **Security Validation**: Checks if a password meets complexity requirements (length, casing, digits, and special characters).
* **Confirmation Flow**: Once a secure password is entered, a second input field appears to verify the password was remembered correctly.
* **Dynamic Visibility**: Input fields mask their content by default (password type) but include a toggle button to reveal the plain text.
* **Reactive Feedback**: Real-time validation messages explain exactly which security criteria are missing.

## Technical Implementation

The project demonstrates several core Reflex and Lens concepts:

* **FRP Primitives**: Usage of `Dynamic`, `Event`, and `MonadHold` to manage state.
* **Lens Integration**: Using the `&` operator and lenses like `inputElementConfig_attributes` to modify deeply nested configuration records.
* **Higher-Order Widgets**: The `passwdWidget` is a reusable component that encapsulates its own internal state (visibility toggle).

## Building and Running

This project uses a `flake.nix` based on the **Reflex-FRP Platform** to ensure reproducible builds.

### Prerequisites

To use the binary cache and speed up the build process, it is recommended to follow the [Obelisk installation instructions](https://github.com/obsidiansystems/obelisk#installing-obelisk) for setting up Nix caches.

### Build Environments

The flake provides two primary build environments:

1. **GHCJS**: Compiles the project to JavaScript for the browser.
```shell
nix build .#ghcjs
# Open the resulting application
xdg-open result/bin/reflex-tinkering.jsexe/index.html

```


2. **Default**: Builds a `jsaddle-warp` server:
```shell
nix run
```
Open [localhost:3003](http://localhost:3003) in your browser (Note: Currently known not to work with Firefox).

*Note: Building via `cabal-install` may work but is currently untested.*
