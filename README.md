# Redmine Tag Archive

Archive tags of the [additional_tags](https://github.com/alphanodes/additional_tags) plugin.

- An archived tag is hidden from tag suggestions, filters and the sidebar.
- It stays on the issues that already carry it, and remains visible there.
- Administration: **Administration > Archived tags** (archive / unarchive).

## Requirements

- Redmine 5.0 or later
- additional_tags 4.7.0 or later

## Installation

    cd /path/to/redmine
    git clone https://github.com/fredericramanda/redmine_tag_archive.git plugins/redmine_tag_archive
    RAILS_ENV=production bundle exec rake redmine:plugins:migrate NAME=redmine_tag_archive

Restart Redmine.

## Known limits

- Typing the name of an archived tag on an issue attaches it again; archive does not block it.
- Archived tags are still included by `AdditionalTag.available_tags(..., include_archived: true)`.

## License

GNU GPL v2, as additional_tags.
