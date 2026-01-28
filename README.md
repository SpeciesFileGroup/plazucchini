# Plazucchini

Plazucchini is a Ruby wrapper on the [Plazi's TreatmentBank](https://api.plazi.org) API. Code follows the spirit/approach of the Gem [serrano](https://github.com/sckott/serrano), and indeed much of the wrapping utility is copied 1:1 from that repo, thanks [@sckott](https://github.com/sckott).

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'plazucchini'
```

And then execute:

    $ bundle install

Or install it yourself as:

    $ gem install plazucchini

## Usage

All Plazi API endpoints are wrapped. Please see the tests for usage examples. Here are a few examples:

### [Search by DOI](http://api.plazi.org/GgSrvApi/v1#Treatments.searchByDOI)

Get treatments for a taxon:
```ruby
Plazucchini.treatments_search_by_doi(doi: '10.5281/zenodo.8117062', limit: 1)
```

### [Treatments for Taxon](http://api.plazi.org/GgSrvApi/v1#Treatments.fetch)

Get treatments for a taxon:
```ruby
Plazucchini.treatments_for_taxon(genus: 'Arboridia', species: 'septempunctata', limit: 1)
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run bundle exec rake install. To release a new version, update the version number in version.rb, update the CHANGELOG.md, and then run bundle exec rake release, which will create a git tag for the version, push git commits and the created tag, and push the .gem file to rubygems.org.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/SpeciesFileGroup/plazucchini. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/SpeciesFileGroup/plazucchini/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT license](https://github.com/SpeciesFileGroup/plazucchini/blob/main/LICENSE.txt). You can learn more about the MIT license on [Wikipedia](https://en.wikipedia.org/wiki/MIT_License) and compare it with other open source licenses at the [Open Source Initiative](https://opensource.org/license/mit/).

## Code of Conduct

Everyone interacting in the Plazucchini project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/SpeciesFileGroup/plazucchini/blob/main/CODE_OF_CONDUCT.md).