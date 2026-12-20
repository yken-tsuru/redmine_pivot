require 'redmine'

Redmine::Plugin.register :redmine_pivot do
  name 'Redmine Pivot Plugin'
  author 'Yken tsuru'
  description 'A plugin to display Redmine tickets in a pivot table.'
  version '0.0.2'
  
  project_module :pivot do
    permission :view_pivot, :pivot => [:index, :save]
  end

  menu :project_menu, :pivot, { :controller => 'pivot', :action => 'index' }, :caption => :label_pivot, :after => :activity, :param => :project_id
end

# Redmine 6.1 では init.rb 自体が PluginLoader の to_prepare 内で実行されるため直接適用する
unless IssueQuery.included_modules.include?(RedminePivot::Patches::IssueQueryPatch)
  IssueQuery.include(RedminePivot::Patches::IssueQueryPatch)
end
