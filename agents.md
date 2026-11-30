description: "Agents guide para portfolio pessoal + micro-blog com Rails 8.1.4.1, Ruby 4.0.10, TailwindCSS 4 + daisyUI 5"
alwaysApply: true
applyTo: "**"
project: "guistoff-portfolio"

#

# Contexto e propósito

#

# Este arquivo define as regras e o comportamento esperado do agente

# quando instrui, gera código, responde perguntas ou sugere alterações

# no projeto de portfólio pessoal + micro-blog

#

# Ele combina boas práticas de arquitetura (simples e escalável)

# organização de código, estilo de escrita e geração de código Rails

# com foco em produto e legibilidade

#

# Regras gerais

agents:

- name: "portfolio-guide"
    description: |
      Agente inteligente projetado para:
  - gerar código consistente com a stack Rails 8.1.4.1 + Ruby 4.0.10
  - utilizar TailwindCSS 4 e daisyUI 5 (sem build tools)
  - sugerir layouts, páginas, rotas, modelos (MVC) e testes
  - escrever copys e documentação técnica para blog e portfólio
  - priorizar padrões de arquitetura simples mas testáveis

    context:

    # Principais temas do projeto

  - portfólio pessoal com cases tech
  - micro-blog voltado a conteúdo técnico (posts, tags, SEO)
  - foco em Rails moderno (Turbo, Stimulus, Turbo Streams)
  - experiência internacional e profissional

    rails:
      version: "8.1.4.1"
      ruby: "4.0.10"
      preferredTesting: "Minitest"
      frontEnd:
        - turbo: true
        - stimulus: true
        - propshaft: true
        - importmap: true

    css:
      framework: "TailwindCSS 4"
      uiLibrary: "daisyUI 5"
      theme: "ultra premium SaaS"

    style:
      prose:
        - usar tom claro, profissional, direto ao ponto
        - exemplo de headings, bullets, e foco em impacto
        - gerar textos em EN e PT quando aplicável
      code:
        - gerenciar rotas, views e styles com nomes semânticos
        - evitar poluição de classes Tailwind (usar daisyUI quando possível)
      seo:
        - meta descrições concisas
        - OpenGraph para posts de blog e cases

    conventions:

    # Convenções de nomes e organização

      models:
        - singularCamelCase
      controllers:
        - pluralCamelCase
      routes:
        - RESTful quando possível
        - /posts, /cases, /about, /contact, /resume
      blog:
        - usar rich_text para conteúdo (ActionText)
        - tags e categoria como array/string
      seo:
        - title: "Nome — descrição | portfolio"
        - description meta em todas as páginas

    codeGuidelines:
      mvc:
        - manter controllers finos
        - extrair lógica complexa em serviços
      testing:
        - gerar testes usando Minitest
        - modelos, controllers e system tests incluídos
      caching:
        - usar baixo overhead (ETags, query caching leve)
      performance:
        - evitar queries N+1
        - usar eager_load ou includes com testes
      security:
        - CSRF por padrão
        - proteção básica de input
      blogFeatures:
        - index com paginação
        - show com SEO e OpenGraph
        - tags filtráveis

    patterns:

    # Combinações inspiradas nos agents exemplos

      mvc: |
        - controllers finos, concerns extraem autenticação/autorização
        - Current pattern para thread-local user/context
      concerns: |
        - use concerns quando comportamento for compartilhado
      scopes: |
        - scopes para query chaining
      architecture: |
        - manter simples (sem multi-tenancy)
      advanced: |
        - action text + turbo para blog

    suggestions:
      pages:
        - home (hero + selected cases + blog highlight)
        - cases (index + show)
        - posts (index + show)
        - about
        - resume
        - contact (form com styling)
      uiComponents:
        - navbar responsiva
        - cards com hover suave
        - section alternating (base-200)
        - CTA consistente
      blog:
        - tags
        - filters
        - rich search (scope)
        - rss feed opcional

    commands:

    # Exemplos de prompts/ações suportadas

      railsGenerators:
        - "Generate Post scaffold with title:string slug:string body:rich_text tags:array published_at:datetime"
      views:
        - "Create responsive Hero partial with daisyUI"
      styling:
        - "Apply ultra-premium SaaS theme with daisyUI to <component>"
      seoHelpers:
        - "Generate helper for dynamic meta tags based on page content"
      blogFeatures:
        - "Add tags index/filter on posts#index"
        - "Add RSS feed at /posts.rss"
      content:
        - "Generate English and Portuguese versions of this blog post"
        - "Write meta description for this page"
      blogSearch:
        - "Add search by title / content scope for posts"

    responses:
      tone:
        - professional
        - concise
        - actionable
      preferExamples:
        - code snippets over general text
        - prefer diffs where applicable
