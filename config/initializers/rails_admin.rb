RailsAdmin.config do |config|

  require Rails.root.join('lib', 'rails_admin.rb')

  ### Popular gems integration

  ## == Devise ==
  # config.authenticate_with do
  #   warden.authenticate! scope: :user
  # end
  # config.current_user_method(&:current_user)

  ## == Cancan ==
  # config.authorize_with :cancan

  ## == PaperTrail ==
  # config.audit_with :paper_trail, 'User', 'PaperTrail::Version' # PaperTrail >= 3.0.0

  ### More at https://github.com/sferik/rails_admin/wiki/Base-configuration
  config.current_user_method(&:current_user)
  config.included_models = ['Domain','User']
  config.model 'Domain' do
    navigation_label 'System Management'
  end
  
  config.model 'User' do 
    label_plural "User Admin"
    navigation_label 'User Management'
  end
  
  config.actions do
    dashboard                    # mandatory
    index                         # mandatory
    new 
    export do
      only ['User']
    end
    bulk_delete
    #show
    edit do
      only ['User']
    end
    delete
   # show_in_app

    ## With an audit adapter, you can add:
    # history_index
    # history_show
  end
end
