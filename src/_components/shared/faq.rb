class Shared::Faq < Bridgetown::Component
  def initialize(question:, answer:, button_text: nil, link: nil)
    @question = question
    @answer  = answer
    @button_text = button_text
    @link = link
  end

  private

  # Links to pages on this site (starting with a single /) get the site's
  # base path, so they work when the site is served from a sub-folder.
  def site_link(url)
    url = url.to_s
    url.match?(%r{\A/(?!/)}) ? relative_url(url) : url
  end

  def answer_html
    base = relative_url("/")
    @answer.to_s.gsub(%r{href="/(?!/)}) { %(href="#{base}) }
  end
end
