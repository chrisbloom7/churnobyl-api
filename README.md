# Churnobyl

A Rails API that generates random characters (NPCs) from weighted random tables. Each table (first
names, surnames, age group, attitude, ancestry, gender expression, origin and ability scores) lives in
a YAML file under `db/random_tables/`, and a *collection* strings several tables together into a
template that is rolled with a single request.

## Requirements

- Ruby 3.0.2 (see `.ruby-version`)
- MySQL (the app uses the `mysql2` gem; see `config/database.yml`)

## Setup

```bash
bundle install
bin/rails db:create db:schema:load db:seed
```

`config/database.yml` connects as `root` with no password through `/tmp/mysql.sock`. Edit it locally,
or set `DATABASE_URL`, if your MySQL server is different. `db:seed` creates three collections:
`basic_npc`, `expanse_npc` and `statted_expanse_npc`.

## Run

```bash
bin/rails server
```

The API listens on <http://localhost:3000>.

## Endpoints

All responses are JSON. Routes are versioned with `versionist`: use the `/v1` prefix, or send
`Accept: application/vnd.api+json; version=1` (version 1 is also the default).

| Method and path | Description |
| --- | --- |
| `GET /v1/collections` | List collections |
| `GET /v1/collections/:id` | A collection and the templates (label and generator) it is made of |
| `GET /v1/collections/:id/generate` | Roll every template in the collection and return the results |
| `GET /v1/generators` | List the available random tables |
| `GET /v1/generators/:slug` | One random table with sample data, for example `age_groups` or `age/ability_scores` |

For example:

```bash
curl http://localhost:3000/v1/collections/1/generate
```

## Tests

```bash
bundle exec rspec
```

The test suite is RSpec (`spec/`) and needs the MySQL test database (`bin/rails db:create db:schema:load RAILS_ENV=test`).
The linter is RuboCop: `bundle exec rubocop`.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for setup and how to send a pull request. Please follow the
[Code of Conduct](CODE_OF_CONDUCT.md). For help see [SUPPORT.md](SUPPORT.md), and report security
issues as described in [SECURITY.md](SECURITY.md).

## License

Released under the [MIT License](LICENSE).
