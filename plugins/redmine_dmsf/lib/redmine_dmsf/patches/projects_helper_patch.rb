# Redmine plugin for Document Management System "Features"
#
# Copyright © 2011    Vít Jonáš <vit.jonas@gmail.com>
# Copyright © 2012    Daniel Munn <dan.munn@munnster.co.uk>
# Copyright © 2011-18 Karel Pi?man <karel.picman@kontron.com>
#
# This program is free software; you can redistribute it and/or
# modify it under the terms of the GNU General Public License
# as published by the Free Software Foundation; either version 2
# of the License, or (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.

module RedmineDmsf
  module Patches
    module ProjectsHelperPatch
      def self.included(base)
        base.send(:include, InstanceMethods)

        base.class_eval do
          unloadable

          alias_method_chain :project_settings_tabs, :dmsf
        end
      end

      module InstanceMethods
        def project_settings_tabs_with_dmsf
          tabs = project_settings_tabs_without_dmsf

          dmsf_tabs = []
          dmsf_tabs.push({  :name => 'dmsf',
                            :action => {:controller => 'dmsf_state', :action => 'user_pref_save'},
                            :partial => 'dmsf_state/user_pref',
                            :label => :menu_dmsf})
          dmsf_tabs.push({  :name => 'dmsf_workflow',
                            :action => {:controller => 'dmsf_workflows', :action => 'index'},
                            :partial => 'dmsf_workflows/main',
                            :label => :label_dmsf_workflow_plural })
          dmsf_tabs.each { |tab| tabs << tab if User.current.allowed_to?( tab[:action], @project) }
          tabs
        end
      end

    end
  end
end

unless ProjectsHelper.included_modules.include?(RedmineDmsf::Patches::ProjectsHelperPatch)
  ProjectsHelper.send(:include, RedmineDmsf::Patches::ProjectsHelperPatch)
end
