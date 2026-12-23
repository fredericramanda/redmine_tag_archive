class AddArchivedToAdditionalTags < ActiveRecord::Migration[7.2]
  def change
    add_column :additional_tags, :archived, :boolean, default: false, null: false
    add_index :additional_tags, :archived
  end
end
