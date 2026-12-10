# Shared checks for CMS entries marked as placeholder drafts.
module ReviewHelpers
  module_function

  def needs_review?(item)
    item.is_a?(Hash) && item["needs_review"] == true
  end

  # Drafts show (with a Draft label) in development, and on any build run
  # with SHOW_DRAFTS=true, such as the staging site, so the owners can
  # review them. Every other build leaves them out.
  def show_drafts?
    Bridgetown.env.development? || ENV["SHOW_DRAFTS"] == "true"
  end
end
