# Contributing

Thanks for your interest in contributing to churnobyl-api.

## Before you start

- **Bugs:** search existing issues, then open one with steps to reproduce, what you expected and what
  happened.
- **Features and larger changes:** open an issue or a discussion first so we can agree on the approach
  before you spend time on a pull request.
- **Questions:** use the repository's Discussions tab rather than an issue.

By participating you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Setup

You need Ruby 3.0.2 (see `.ruby-version`) and a MySQL server. `config/database.yml` connects as `root`
with no password through the socket `/tmp/mysql.sock`; edit it locally, or set `DATABASE_URL`
(for example `mysql2://root@127.0.0.1:3306/churnobyl_api_development`), if your server differs.

```bash
bundle install
bin/rails db:create db:schema:load db:seed
```

CI loads the schema the same way (`db:create db:schema:load`). `bin/setup` and `bin/rails db:prepare` also
work. Note that `db/schema.rb` includes an `ability_foci` table and some `npcs` columns that no migration
creates, so migrating an empty database from scratch does not reproduce it exactly; prefer loading the schema.
Then start the server with `bin/rails server` (see the README for the endpoints).

## Tests and lint

The test suite is RSpec, in `spec/`:

```bash
bundle exec rspec
```

Lint with RuboCop (config in `.rubocop.yml`). The codebase currently reports offenses on the latest
RuboCop, so make sure your change does not add new ones in the files you touch:

```bash
bundle exec rubocop
```

## Adding a random table

Random tables are models backed by a YAML file in `db/random_tables/`. Generate the scaffolding with
`bin/rails generate random_table <Name>` (creates the model, the YAML file and a spec), then list the
new class in `RandomTables::REGISTRY` in `app/models/random_tables.rb`.

## Sending a pull request

1. Fork the repository and create a branch from `main`.
2. Make a focused change. Keep unrelated cleanups in separate pull requests.
3. Add or update specs, and run the test suite and RuboCop as above.
4. Update the README and docs if behavior changes.
5. Write clear commit messages in the imperative mood ("Add X", not "Added X").
6. Open the pull request. Mark it as a draft if it is not ready for review.

CI runs on pull requests from forks only after a maintainer approves it.

## Review

I review pull requests as time allows and may ask for changes. A pull request that sits with no activity
for a while may be closed; you are welcome to reopen it.

## License of contributions

You agree that your contribution is licensed under the repository's [MIT License](LICENSE).
