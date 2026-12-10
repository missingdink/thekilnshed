# Marks placeholder content wherever drafts are shown. Renders nothing elsewhere.
class Shared::ReviewFlag < Bridgetown::Component
  def initialize(item:)
    @item = item
  end

  def render?
    ReviewHelpers.show_drafts? && ReviewHelpers.needs_review?(@item)
  end
end
