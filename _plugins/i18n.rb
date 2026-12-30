# 테마는 언어가 하나라고 보고 site.title, site.lang, site.data.cv를 그대로 쓴다.
# 페이지를 그리기 직전에 그 페이지의 lang에 맞는 값으로 바꿔 끼운다. 한국어 값은 _config.yml의 ko, _data/ko/.
I18N_KEYS = %w[lang title description keywords].freeze

Jekyll::Hooks.register :site, :post_read do |site|
  site.config["en"] ||= site.config.slice(*I18N_KEYS)
  site.data["en"] = { "cv" => site.data["cv"] }
end

Jekyll::Hooks.register [:pages, :documents], :pre_render do |doc|
  lang = doc.data["lang"] == "ko" ? "ko" : "en"
  doc.site.config.merge!(doc.site.config[lang])
  doc.site.data["cv"] = doc.site.data[lang]["cv"]
end
