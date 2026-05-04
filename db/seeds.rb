# Admin user
User.find_or_create_by!(email_address: "admin@guistoff.dev") do |u|
  u.password = "changeme123"
  u.password_confirmation = "changeme123"
end

# Case Studies
CaseStudy.find_or_create_by!(slug: "saberpay") do |cs|
  cs.title = "SaberPay"
  cs.description = "Plataforma SaaS para cobranca escolar com fluxos de inadimplencia, billing e automatizacoes operacionais."
  cs.tags = "Fintech, Rails"
  cs.position = 1
  cs.published = true
end

CaseStudy.find_or_create_by!(slug: "classepay") do |cs|
  cs.title = "Classepay"
  cs.description = "Checkout unificado com multi-provedores de pagamento, roteamento e resiliencia para operacao escalavel."
  cs.tags = "Payments, TypeScript"
  cs.position = 2
  cs.published = true
end

CaseStudy.find_or_create_by!(slug: "guardcenter") do |cs|
  cs.title = "GuardCenter Portal"
  cs.description = "Portal moderno para clientes com fundacoes preparadas para recursos de IA, integracoes e visibilidade operacional."
  cs.tags = "B2B, React"
  cs.position = 3
  cs.published = true
end
