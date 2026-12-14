# Changelog

## Not released

## 0.29.0
- **Behavior change:** a `has_many` with an explicit `relationship_name` ending in `__r` uses that name exactly as given in `includes` subqueries, instead of pluralizing it. `relationship_name: 'Account__r'` now queries `FROM Account__r` rather than `FROM Accounts__r`. Names that are already plural produce the same SOQL as before. Explicit names ending in `__c` and names inferred from the table name are still pluralized. (https://github.com/Beyond-Finance/active_force/pull/131)

## 0.28.1
- `modified_attributes` computes the changed attribute names once instead of once per attribute, making it linear in the number of fields. The result is unchanged. (https://github.com/Beyond-Finance/active_force/pull/126)

## 0.28.0
- Add `delete` / `delete_all` (class, relation and instance) using the Composite sObject Collections API. Ids are deleted in chunks of 200, each chunk all-or-none, and the first failing chunk raises `ActiveForce::DeleteFailed` with the Salesforce `errors` and the `deleted_count` from earlier chunks, which stay deleted. Nothing is retried, and ids that are already deleted or never existed are errors like any other. (https://github.com/Beyond-Finance/active_force/pull/119)
- `delete` raises `ArgumentError` before sending any request when an id's key prefix belongs to another object, so `Account.delete(a_contact_id)` no longer deletes the Contact. The prefix comes from `Model.key_prefix`, read from describe once per class and cached. Objects with no key prefix are not checked, and objects that share a prefix (`ContentDocument` and `ContentNote`) can still be mixed up. (https://github.com/Beyond-Finance/active_force/pull/122)
- `delete_all` raises `ActiveForce::UnscopedDelete` before querying anything when the query has no `where` condition, so `Account.delete_all` can no longer delete every record of an object. Unlike ActiveRecord, `delete_all` is reserved for scoped queries. (https://github.com/Beyond-Finance/active_force/pull/123)

## 0.27.1
- `find` and `find!` quote the id the same way `where` quotes string values. The SOQL does not change for ids without `'` or `\`. (https://github.com/Beyond-Finance/active_force/pull/TBD)

## 0.27.0
- Emit `query.active_force` notifications for logical query executions, including aggregates and composite batch queries, with SOQL, model, client identity, transport, and standard exception payloads. Cache hits count as logical queries, not API calls. (https://github.com/Beyond-Finance/active_force/pull/117)

## 0.26.0
- Add ability to query using Composite Batch Api (https://github.com/Beyond-Finance/active_force/pull/114)

## 0.25.0
- Add support for Rails 8.x (https://github.com/Beyond-Finance/active_force/pull/108)

## 0.24.0
- Add support for nested select statements that are used in conjuction with nested includes (https://github.com/Beyond-Finance/active_force/pull/102)

## 0.23.0
- Partially addresses #90. `#select` accepts a block and returns an array of filtered SObjects. (https://github.com/Beyond-Finance/active_force/pull/99)

## 0.22.1
- Fixes #94. Moved query logic and corrected ActiveQuery `ids` method (https://github.com/Beyond-Finance/active_force/pull/97)

## 0.22.0
- Add `ids` method to ActiveQuery interface (https://github.com/Beyond-Finance/active_force/pull/94)
- Add missing standard type for ContentNote and fix the way the model generator handles the name input so it acts a bit more predictably. (https://github.com/Beyond-Finance/active_force/pull/95)

## 0.21.1
- Fixes #91. Applies scopes to eager-loaded associations when they are nested. (https://github.com/Beyond-Finance/active_force/pull/92)

## 0.21.0

- Uninitialized attributes will ERROR instead of returning as `nil` (https://github.com/Beyond-Finance/active_force/pull/78)
- Add Range condition support (https://github.com/Beyond-Finance/active_force/pull/87)
- Use ':decimal' type for Salesforce currency fields in model generation (#88) (https://github.com/Beyond-Finance/active_force/pull/88)
- Fix includes with has_one associations when no associated record (https://github.com/Beyond-Finance/active_force/pull/83)
- Raise `UnknownFieldError` if `.where` is given non-existent attribute names (https://github.com/Beyond-Finance/active_force/pull/80)
- Fix `.update` and `.update!`: include given `nil` valued attributes in request (https://github.com/Beyond-Finance/active_force/pull/79)
- Change `.first` to not query the API if records have already been retrieved (https://github.com/Beyond-Finance/active_force/pull/77)

## 0.20.1

- Revert "ActiveForce .first performance enhancement (#73)" (https://github.com/Beyond-Finance/active_force/pull/76)

## 0.20.0

- Change `.first` to not query the API if records have already been retrieved (https://github.com/Beyond-Finance/active_force/pull/73)
- Bugfix: Transform NULL values for SF Bulk API, which expects "#N/A" (https://github.com/Beyond-Finance/active_force/pull/74)

## 0.19.0

- Bulk API methods. (https://github.com/Beyond-Finance/active_force/pull/65)

## 0.18.0

- Fix eager loading of scoped associations. (https://github.com/Beyond-Finance/active_force/pull/67)
- Adding `.blank?`, `.present?`, and `.any?` delegators to `ActiveQuery`. (https://github.com/Beyond-Finance/active_force/pull/68)
- Adding `update` and `update!` class methods on `SObject`. (https://github.com/Beyond-Finance/active_force/pull/66)
- Allow an argument to `last` allowing the query to select the `last(n)` records. Default is 1. (https://github.com/Beyond-Finance/active_force/pull/66)

## 0.17.0

- Fix bug with has_many queries due to query method chaining mutating in-place (https://github.com/Beyond-Finance/active_force/pull/10)

## 0.16.0

- Fix `default` in models when default value is overridden by the same value, it is still sent to salesforce (https://github.com/Beyond-Finance/active_force/pull/61)
- Support to fetch multi-level associations during eager load (https://github.com/Beyond-Finance/active_force/pull/62)

## 0.15.1

- Revert new `pluck` implementation due to compatibility issues (https://github.com/Beyond-Finance/active_force/pull/60)

## 0.15.0

- Fix model defaults so data is persisted in Salesforce (https://github.com/Beyond-Finance/active_force/pull/55)
- Add `pluck` query method (https://github.com/Beyond-Finance/active_force/pull/51)
- Add `#order` method to active query that accepts arguments in several formats ( symbol, string that has raw soql) (https://github.com/Beyond-Finance/active_force/pull/58)

## 0.14.0

- Add `scoped_as` option to `has_one` association (https://github.com/Beyond-Finance/active_force/pull/50)
- Add `default` to model fields (https://github.com/Beyond-Finance/active_force/pull/49)
- Allow `nil` datetimes as `:datetime` fields (https://github.com/Beyond-Finance/active_force/pull/52)

## 0.13.2
- Add `#loaded?` method for ActiveQueries to allow the detection of records loaded in memory or pending to be loaded. (https://github.com/Beyond-Finance/active_force/pull/45)
- Use attributes' values_for_database (serialize) value instead of using the type casted value to allow more flexibility when creating your own ActiveModel type

## 0.13.1

- Fix constructor of `ActiveForce::RecordNotFound` (https://github.com/Beyond-Finance/active_force/pull/44)
- Add `.to_json` and `.as_json` to `SObject` to allow JSON serialization (https://github.com/Beyond-Finance/active_force/pull/37)
- Memoize the `ActiveForce::Mapping#mappings` Hash since it is based on the fields and those are generally only set when the class is loaded. Also use `Hash#key` which returns the key for a value rather than `Hash#invert` which creates a new Hash with key/value inverted. (https://github.com/Beyond-Finance/active_force/pull/41)

## 0.13.0

- Add `.find!` to `SObject` (https://github.com/Beyond-Finance/active_force/pull/39)

## 0.12.0

- Add `.describe` to `SObject` to allow convenient metadata fetching (https://github.com/Beyond-Finance/active_force/pull/36)

## 0.11.4

- Properly escape single quote (https://github.com/Beyond-Finance/active_force/pull/29)
- Fix `Time` value formatting in `.where` (https://github.com/Beyond-Finance/active_force/pull/28)

## 0.11.3

- Fix has_one assignment when receiver does not have id (https://github.com/Beyond-Finance/active_force/pull/23)

## 0.11.2

- Fix: prevent association methods from running queries when keys do not exist (https://github.com/Beyond-Finance/active_force/pull/20)

## 0.11.1

- Fix `datetime` fields of SObjects to use iso(8601) format when sending to SF (https://github.com/Beyond-Finance/active_force/pull/18)

## 0.11.0

- Added support for 'or' and 'not' clauses (https://github.com/Beyond-Finance/active_force/pull/13)
- Added support for the SUM aggregate function (https://github.com/Beyond-Finance/active_force/pull/14)
- Allow `model` to be passed as a string or a constant (https://github.com/Beyond-Finance/active_force/pull/16)

## 0.10.0

- Fix `#where` chaining on `ActiveQuery` (https://github.com/Beyond-Finance/active_force/pull/7)
- Add `#find_by!` which raises `ActiveForce::RecordNotFound` if nothing is found. (https://github.com/Beyond-Finance/active_force/pull/8)
- Fix `#includes` to find, build, and set the association. (https://github.com/Beyond-Finance/active_force/pull/12)

## 0.9.1

- Fix invalid error class (https://github.com/Beyond-Finance/active_force/pull/6)

## 0.9.0

- Add support for Rails 7 and update Restforce dependency to newer version. (https://github.com/Beyond-Finance/active_force/pull/3)
- Add `has_one` association. (https://github.com/Beyond-Finance/active_force/pull/3)
- Model generator enhancements (https://github.com/Beyond-Finance/active_force/pull/3):
  - automatically add types to fields
  - sort fields alphabetically
  - add `table_name` to class
  - add optional namespace parameter so generated models can be namespaced
- Add get/set via `[]` and `[]=` for `SObject` attributes. (https://github.com/Beyond-Finance/active_force/pull/3)

## 0.7.1

- Allow sfdc_client to be set. ([#92][])

## 0.7.0

- Rails4-style conditional has_many associations ([Dan Olson][])
- Add `#includes` query method to eager load has_many association. ([Dan Olson][])
- Add `#includes` query method to eager load belongs_to association. ([#65][])
- SObject#destroy method.

## 0.6.1

- Fix missing require of 'restforce'. Now clients don't need to add an initializer.

## 0.6.0

- Add select statement functionality. ([Pablo Oldani][], [#33][])
- Add callback functionality ([Pablo Oldani][], [#20][])
- Support bind parameters. ([Dan Olson][], [#29][])
- Fix when passing nil value in a :where condition. ([Armando Andini][])
- Model generator complete ([Armando Andini][], [#19][])

## 0.5.0

- Provide a default id field for all SObject subclassees ([Dan Olson][], [#30][])
- Fix Ruby 2.0 compatibility issue ([Dan Olson][], [Pablo Oldani][], [#28][])
- Normalize rspec syntax to remove deprecation warnings ([Dan Olson][], [#26][])
- Remove namespace when inferring default SObject.table_name ([Dan Olson][], [#24][])
- Add create! and save! methods. ([Pablo Oldani][], [#21][])
- Refactor update and create methods. ([Pablo Oldani][], [#21][])
- Add a generator. ([José Piccioni][], [#19][])
- ActiveQuery now provides :each, :map and :inspect. ([Armando Andini][])
- Add SObject.create class mehtod. ([Pablo Oldani][], [#10][])
- SObject.field default mapping value follows SFDC API naming convention.
  ([Dan Olson][], [#14][] [#15][])

## 0.4.2

- Use ActiveQuery instead of Query. ([Armando Andini][])
- Add instructions to use validations ([José Piccioni][])
- Lots of refactoring.

## 0.3.2

- Fixed gemspec.

## 0.3.1

- Create different classes for associations. ([#4][])
- Big refactor on has_many association. ([Armando Andini][])
- Add a lot of specs and refactors. ([Armando Andini][])
- Add a Finders module. ([Armando Andini][])
- Add fist and last method to SObject.

## 0.2.0

- Add belogns_to and has_many associations.
- Changed when the SOQL query is sent to the client.
- Add join method to query to use associtations.

## 0.1.0

- Add query builder object to chain conditions.
- Update update and create methods.
- Add Campaing standard table name.

## 0.0.6.alfa

- ActiveForce::SObject#table_name is auto populated using the class
  name. It adds "\_\_c" to all non standard types.

<!--- The following link definition list is generated by PimpMyChangelog --->

[#4]: https://github.com/ionia-corporation/active_force/issues/4
[#9]: https://github.com/ionia-corporation/active_force/issues/9
[#10]: https://github.com/ionia-corporation/active_force/issues/10
[#14]: https://github.com/ionia-corporation/active_force/issues/14
[#15]: https://github.com/ionia-corporation/active_force/issues/15
[#19]: https://github.com/ionia-corporation/active_force/issues/19
[#20]: https://github.com/ionia-corporation/active_force/issues/20
[#21]: https://github.com/ionia-corporation/active_force/issues/21
[#24]: https://github.com/ionia-corporation/active_force/issues/24
[#26]: https://github.com/ionia-corporation/active_force/issues/26
[#28]: https://github.com/ionia-corporation/active_force/issues/28
[#29]: https://github.com/ionia-corporation/active_force/issues/29
[#30]: https://github.com/ionia-corporation/active_force/issues/30
[#33]: https://github.com/ionia-corporation/active_force/issues/33
[#65]: https://github.com/ionia-corporation/active_force/issues/65
[#92]: https://github.com/ionia-corporation/active_force/issues/92
[pablo oldani]: https://github.com/olvap
[armando andini]: https://github.com/antico5
[josé piccioni]: https://github.com/lmhsjackson
[dan olson]: https://github.com/DanOlson
