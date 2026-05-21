# This patch is only needed for Redmine 2.6 which uses an old version of awesome_nested_set
# For Redmine 6.0, we don't need this patch as it uses a modern version of the gem
# Keeping this file for compatibility but the code is only executed on RM 2.6
if Redmine::VERSION::MAJOR == 2 && Redmine::VERSION::MINOR == 6
  # Legacy code for Redmine 2.6 - not used in Redmine 6.0
end
