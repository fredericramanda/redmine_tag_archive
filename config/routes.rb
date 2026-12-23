RedmineApp::Application.routes.draw do
  get 'tag_archive', to: 'tag_archive#index', as: 'tag_archive'
  post 'tag_archive/:id/archive', to: 'tag_archive#archive', as: 'archive_tag_archive'
  post 'tag_archive/:id/unarchive', to: 'tag_archive#unarchive', as: 'unarchive_tag_archive'
end
