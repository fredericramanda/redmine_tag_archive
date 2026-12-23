module RedmineTagArchive
  # Hides archived tags from every list built by AdditionalTag.available_tags
  # (suggestions, filters, sidebar). Tags already on an issue stay visible there.
  module TagPatch
    def available_tags(klass, **options)
      scope = super
      return scope if options[:include_archived]

      scope.where("#{AdditionalTag.table_name}.archived = ?", false)
    end
  end
end
