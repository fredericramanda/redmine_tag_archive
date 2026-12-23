class TagArchiveController < ApplicationController
  layout 'admin'
  before_action :require_admin
  before_action :find_tag, only: %i[archive unarchive]

  def index
    @archived_only = params[:show] == 'archived'
    scope = AdditionalTag.order(:name)
    scope = scope.where(archived: true) if @archived_only
    @tags = scope.to_a
  end

  def archive
    @tag.update!(archived: true)
    flash[:notice] = l(:tag_archive_archived_notice)
    redirect_to tag_archive_path
  end

  def unarchive
    @tag.update!(archived: false)
    flash[:notice] = l(:tag_archive_unarchived_notice)
    redirect_to tag_archive_path
  end

  private

  def find_tag
    @tag = AdditionalTag.find(params[:id])
  end
end
