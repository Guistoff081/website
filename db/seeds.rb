# Case studies listed here are kept in sync on every `bin/rails db:seed`.
# Cases created through the admin with other slugs are left untouched.
cases = [
  {
    slug: "guardcenter",
    title: "GuardCenter · Product engineering for security operations",
    description: "Leading new customer-facing products, authentication, tracking integrations, and the incremental modernization of a mission-critical Rails platform.",
    tags: "Rails, Next.js, Tech Lead, Integrations",
    body: <<~HTML
      <h2>Context</h2>
      <p>GuardCenter runs armed escort and security operations. Its core platform, the SGC, covers real-time monitoring, routes, billing, customers, and field agents, and it cannot stop while it changes.</p>
      <h2>My role</h2>
      <p>I started at GuardCenter as an intern and junior engineer between 2020 and 2022. I came back through Atlantis Software Solutions: in 2024 Atlantis built GuardCenter’s customer portal in-house, with Ana Carolina Torchia, Atlantis’s co-founder, as product owner. In early 2025 I joined the GuardCenter team. As tech lead and senior engineer, contracted through Atlantis since November 2024, I am responsible for structuring the platform’s evolution, not only for modernizing it.</p>
      <h2>What the work covers</h2>
      <ul>
        <li>New customer-facing products that help GuardCenter serve more clients and open new sales channels, starting with a standalone customer portal in Next.js and TypeScript, with domain and data ownership defined between the portal and the SGC.</li>
        <li>Cross-system authentication with Devise and Devise-JWT, and OAuth single sign-on with Doorkeeper.</li>
        <li>A multi-provider satellite-tracking architecture, including the Autotrac integration, that routes each vehicle to its configured provider and feeds telemetry into operations.</li>
        <li>A facial-capture application for field agents built with Preact, TypeScript, Bun, AWS SAM, and the Serverless Framework.</li>
        <li>Incremental modernization of the SGC on Ruby 4 and Rails 8.1, with 1,126 automated examples, RuboCop, Brakeman, and dependency auditing in CI.</li>
        <li>Structured AI-assisted engineering: versioned context, reusable agent workflows, MCP integrations, automated checks, and human review.</li>
      </ul>
    HTML
  },
  {
    slug: "creditcorpbr",
    title: "CreditCorpBR · B2B credit and receivables platform",
    description: "Features and integrations for corporate credit analysis, receivables anticipation, supplier risk, and debentures, plus a testing effort that raised coverage from 45% to 98%.",
    tags: "Rails, Fintech, Credit, Testing",
    body: <<~HTML
      <h2>Context</h2>
      <p>CreditCorpBR is a B2B fintech that analyzes the credit of companies, anticipates receivables, and handles supplier-risk (risco sacado) and debenture operations. I worked there from January 2022 to July 2023, contracted through Atlantis.</p>
      <h2>What I built</h2>
      <ul>
        <li>Features and integrations for the credit products, including scripts that analyze the credit of client companies.</li>
        <li>Integrations with payment providers (Asaas, CashU, Celcoin) and banks (BTG, Daycoval, Itaú, Bradesco, Inter). I wrote the CNAB 240 and 400 files by hand from the banks’ specifications and sent them straight to the bank integrations, so nobody had to upload them manually. I also built Excel and CSV exports and digital signatures.</li>
        <li>SQL data models and query and configuration improvements for data integrity.</li>
        <li>A testing effort with RSpec, Cucumber, Capybara, and Cuprite that raised the reported automated coverage from about 45% to 98%.</li>
      </ul>
      <p>I also reviewed code, mentored junior engineers, and supported deployments on Heroku and AWS. The stack was Ruby on Rails and Vue.js.</p>
    HTML
  },
  {
    slug: "classepay",
    title: "ClassePay · One checkout for every payment method",
    description: "A checkout-as-a-service platform: payment-provider, bank, and Pix integrations behind one merchant-branded checkout processing 150,000+ transactions a month.",
    tags: "Rails, Payments, Integrations, Fintech",
    body: <<~HTML
      <h2>Context</h2>
      <p>ClassePay offered checkout as a service. A merchant got a single, dynamic checkout page with its own branding, connected to every payment method it chose to offer. The platform processed over 150,000 transactions a month. ClassePay later joined ID2 Venture Capital’s fintech builder and became NovoSaque, with a stronger focus on credit; I left during that transition.</p>
      <h2>What I built</h2>
      <ul>
        <li>A large share of the payment-provider integrations, including Stripe, Asaas, Iugu, CashU, and Celcoin.</li>
        <li>Digital banks and wallets such as PicPay, Mercado Pago, PagBank, and Nubank, and Pix.</li>
        <li>The unified checkout experience that keeps the customer inside the merchant’s site, and the Shopify and WooCommerce connectors.</li>
        <li>Infrastructure, observability, and end-to-end tests with Capybara and Cuprite for payment flows.</li>
      </ul>
      <p>I worked there from January to June 2024, contracted through Atlantis.</p>
    HTML
  },
  {
    slug: "rw-interactive",
    title: "RW Interactive · DevSecOps and incident response",
    description: "Full-stack and DevSecOps work for international clients, including the response to a security incident on a client’s critical system.",
    tags: "DevSecOps, Security, Terraform, Kubernetes",
    body: <<~HTML
      <h2>Context</h2>
      <p>RW Interactive is a digital agency in Portugal that builds websites and platforms for international clients. From August 2025 to January 2026 I worked with them through Atlantis as a full-stack and DevSecOps engineer, on a global contract.</p>
      <h2>Everyday work</h2>
      <ul>
        <li>Applications for clients with Laravel, Node.js, Next.js, React, Vue, and the TALL stack, including IoT device integrations.</li>
        <li>Environments on AWS, GCP, and Hetzner provisioned with Terraform, and workloads on Kubernetes and Docker Swarm.</li>
        <li>CI/CD pipelines and smaller Docker images, with Snyk, Wapiti, and Trivy in the pipeline and New Relic, Grafana, Prometheus, and Sentry for observability.</li>
        <li>LLM features through Amazon Bedrock, OpenRouter, and OpenAI.</li>
      </ul>
      <h2>Incident response</h2>
      <p>One client relied on a critical system that it had built itself and that had no DevOps support. RW Interactive took over its operation. The system was repeatedly taken down by automated scanners and then compromised.</p>
      <p>I first delivered an incident report with the required actions, prepared with the help of AI tools. After the client approved it, we moved the data and the application under our control, rebuilt the application with corrected authentication, monitoring, and intrusion protection, deployed it across multiple availability zones, and fixed vulnerable dependencies in its Docker images. We asked the client to rotate credentials, delivered a security roadmap, and kept improving authentication afterwards.</p>
    HTML
  },
  {
    slug: "bora-impactar",
    title: "Bora Impactar · Public platform for social impact",
    description: "End-to-end development of Recife City Hall’s platform that connects social-impact organizations and projects.",
    tags: "Rails, React, Elasticsearch, GovTech",
    body: <<~HTML
      <h2>Context</h2>
      <p><a href="https://boraimpactar.recife.pe.gov.br/">Bora Impactar</a> is Recife City Hall’s platform that connects social-impact organizations with projects and supporters. I led its development at Roadmapps from October 2024 to March 2025, contracted through Atlantis.</p>
      <h2>What I built</h2>
      <ul>
        <li>The Ruby on Rails backend and responsive interfaces with React and Material UI.</li>
        <li>Search and filters with Elasticsearch, so people can discover institutions and initiatives.</li>
        <li>Background processing with polling to keep the interface up to date.</li>
        <li>A faster frontend workflow with Bun, Vite, and Vite Rails.</li>
      </ul>
    HTML
  },
  {
    slug: "cesar-hp-rd",
    title: "CESAR · HP device-management R&D",
    description: "Research and development for web-based management of printers and multifunction devices, with microfrontends and AI-enabled features.",
    tags: "Enterprise R&D, Node.js, Microfrontends, Applied AI",
    body: <<~HTML
      <h2>Context</h2>
      <p>From May to December 2024 I was employed by CESAR as a software engineer on an HP research and development project. The product manages and monitors printers and multifunction devices for small and medium businesses through the web.</p>
      <h2>What I worked on</h2>
      <ul>
        <li>Node.js services and API integrations for device management and telemetry.</li>
        <li>Interfaces in React, Vue, and Angular organized as microfrontends.</li>
        <li>AI-enabled widgets and features in the device-management interfaces.</li>
        <li>More automated tests with Jest and Vitest.</li>
      </ul>
      <p>During this period I also contributed to EcoQuantum, a carbon-credit project that started inside CESAR.</p>
    HTML
  },
  {
    slug: "wtf-omnichannel",
    title: "WTF Tecnologia · Omnichannel customer service",
    description: "Customer-service products with automated flows across chat, email, voice, and WhatsApp for a contact-center group.",
    tags: "Node.js, .NET, Vue, Chatbots",
    body: <<~HTML
      <h2>Context</h2>
      <p>WTF Tecnologia, in Salvador, builds customer-service technology for a contact-center and marketing group that integrates many service channels. I worked there from January to May 2024.</p>
      <h2>What I worked on</h2>
      <ul>
        <li>Cosmos, a multichannel service platform where agents manage and automate their own flows and serve customers over chat, email, voice, and WhatsApp.</li>
        <li>Lorne, a service and calling platform for telecom operators.</li>
        <li>Dialogflow chatbot integrations with Node.js, .NET Core, C#, and SignalR, and interfaces with Vue and Nuxt.</li>
        <li>The company website.</li>
      </ul>
    HTML
  },
  {
    slug: "saberpay",
    title: "SaberPay · Financial management for small private schools",
    description: "An Atlantis product: a multi-tenant SaaS for billing, financial health, and AI-assisted insights for schools without a finance team.",
    tags: "Rails, SaaS, Fintech, AI",
    body: <<~HTML
      <h2>The problem</h2>
      <p>Small private schools usually have an accountant focused on taxes, but nobody looking after the school’s financial health. There is no CFO or finance specialist.</p>
      <h2>The product</h2>
      <p>SaberPay started as billing software for a pilot school and grew into a multi-tenant SaaS for private schools. It handles billing and overdue accounts, shows the school’s financial health, and adds AI-assisted insights. It integrates with Banco Cora, the bank the pilot school uses as its main account.</p>
      <p>SaberPay is built and operated by Atlantis Software Solutions. The <a href="/projects">projects page</a> also describes Step, the attendance system built for the same school.</p>
    HTML
  }
]

cases.each_with_index do |item, position|
  case_study = CaseStudy.find_or_initialize_by(slug: item.fetch(:slug))
  case_study.assign_attributes(item.except(:slug).merge(position: position + 1, published: true))
  case_study.save!
end

Post.find_or_create_by!(slug: "characterization-tests-before-refactoring") do |post|
  post.title = "Characterization tests before refactoring a production system"
  post.tags = "Rails, Testing, Modernization"
  post.published_at = Time.utc(2026, 11, 30, 3)
  post.body = <<~HTML
    <p>A refactor starts with a question: Which behavior does someone depend on? The answer often lives in production data and integration contracts as much as in the implementation. Write tests around those boundaries before changing the code.</p>
    <h2>Capture one workflow end to end</h2>
    <p>For a payment callback, start with an integration test that receives the same event twice. Assert the externally visible outcome: one payment state transition and one downstream effect. Run it against the existing implementation and confirm that its result matches the intended contract.</p>
    <h2>Test the states that survive retries</h2>
    <p>Include invalid input, an out-of-order event, and a retry after a partial failure when the integration supports those cases. Distinguish a behavior you intend to preserve from a defect that needs its own fix. When the old implementation disagrees with the contract, write down the desired behavior before changing it.</p>
    <h2>Move in small steps</h2>
    <p>Keep the new tests stable while moving code behind the same public boundary. If an AI agent helps with the refactor, give it the test commands, the permitted files, and a short statement of the invariants. Review the diff, run the integration suite, and watch the production signals tied to the changed workflow after release.</p>
  HTML
end
