default:
    @just --list

# Prepare development dependencies
setup:
    rustup component add clippy rustfmt llvm-tools-preview
    command -v cargo-llvm-cov >/dev/null || cargo install --locked cargo-llvm-cov
    cargo fetch --locked

run *args:
    cargo run --bin porter -- {{args}}

run-ai *args:
    AGENT=1 cargo run --bin porter -- {{args}}

build:
    cargo build --locked --release --bin porter
    mkdir -p bin
    cp target/release/porter bin/porter

test:
    cargo test --locked --all-targets

lint:
    rustfmt --check --edition 2024 --config skip_children=true src/lib.rs src/main.rs src/process.rs src/socket_diag.rs src/ui.rs tests/behavior.rs
    cargo clippy --locked --all-targets -- -D warnings

coverage:
    cargo llvm-cov --locked --all-targets --fail-under-lines 90

check: lint test coverage
