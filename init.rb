Redmine::Plugin.register :redmine_tag_archive do
  name 'Redmine Tag Archive'
  author 'fredericramanda'
  author_url 'https://github.com/fredericramanda'
  description 'Archive additional_tags tags: hidden from suggestions and filters, kept on existing issues.'
  version '0.1.0'
  url 'https://github.com/fredericramanda/redmine_tag_archive'
  requires_redmine version_or_higher: '5.0.0'
  requires_redmine_plugin :additional_tags, version_or_higher: '4.7.0'
  menu :admin_menu, :tag_archive, { controller: 'tag_archive', action: 'index' }, caption: :tag_archive_menu
end

Rails.application.config.after_initialize do
  AdditionalTag.singleton_class.prepend(RedmineTagArchive::TagPatch) unless AdditionalTag.singleton_class.include?(RedmineTagArchive::TagPatch)
end
