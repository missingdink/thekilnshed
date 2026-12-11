# Copies config/redirects.txt into the built site as _redirects, the file
# Cloudflare Pages uses for redirects. Kept outside src/ because Bridgetown
# skips files whose names start with an underscore.
class Builders::Redirects < SiteBuilder
  SOURCE = File.expand_path("../../config/redirects.txt", __dir__)

  def build
    hook :site, :post_write do |site|
      next unless File.exist?(SOURCE)

      File.write(site.in_dest_dir("_redirects"), File.read(SOURCE))
    end
  end
end
