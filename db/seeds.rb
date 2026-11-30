cases = [
  {
    slug: "guardcenter",
    title: "GuardCenter · Modernizing a mission-critical platform",
    description: "Incremental modernization of security and logistics software, customer-facing applications, and integrations.",
    tags: "Rails, Modernization, Integrations",
    body: <<~HTML
      <h2>Context</h2>
      <p>GuardCenter’s products support security and logistics operations. Existing operational workflows had to remain available as the platform and its customer-facing applications evolved.</p>
      <h2>My role</h2>
      <p>I first joined as an intern and later as a junior engineer under CLT employment. I returned for a separate modernization engagement contracted through Atlantis Software Solutions.</p>
      <h2>What the work covered</h2>
      <p>I worked on the evolution of operational and customer-facing software, API integrations, and engineering workflows for adopting AI agents. The work used Ruby on Rails and React/Next.js and focused on making changes incrementally within an operating system.</p>
    HTML
  },
  {
    slug: "creditcorpbr",
    title: "CreditCorpBR · Improving fintech engineering quality",
    description: "Expanded automated coverage and worked on database performance and production reliability.",
    tags: "Rails, Fintech, Testing",
    body: <<~HTML
      <h2>Context</h2>
      <p>I worked as a contractor on a production fintech application. The engagement covered automated testing, database performance, and reliability.</p>
      <h2>Result</h2>
      <p>Automated test coverage increased from approximately 45% to 98% during the engagement. The broader engineering work included SQL and database performance and changes to the application’s architecture.</p>
    HTML
  },
  {
    slug: "classepay",
    title: "ClassePay · Checkout and payment integrations",
    description: "Engineering work on a high-volume checkout platform and its payment-provider integrations.",
    tags: "Payments, Integrations, Fintech",
    body: <<~HTML
      <h2>Context</h2>
      <p>I worked as a contractor on a checkout platform processing 150,000+ transactions per month with 80+ payment-provider integrations.</p>
      <h2>What the work covered</h2>
      <p>The engagement covered checkout engineering, third-party payment integrations, and asynchronous workflows. The transaction volume and integration count describe the platform at the time of the engagement.</p>
    HTML
  },
  {
    slug: "saberpay",
    title: "SaberPay · School billing software",
    description: "SaaS for school billing, overdue accounts, and operational automation.",
    tags: "Fintech, Rails",
    body: <<~HTML
      <h2>Product scope</h2>
      <p>SaberPay is a SaaS project for school billing. It brings payment collection, overdue accounts, and routine operational workflows into one product.</p>
    HTML
  },
  {
    slug: "cesar-hp-rd",
    title: "CESAR · Software integration for HP Inc. R&D",
    description: "Enterprise research and development in device management, printing, and applied generative AI.",
    tags: "Enterprise R&D, Applied AI, Integrations",
    body: <<~HTML
      <h2>Context</h2>
      <p>I worked on HP Inc. research and development related to device management and printing as a software engineer employed by CESAR.</p>
      <h2>Scope of the work</h2>
      <p>My work included integrating software and generative AI in a global product environment. The engineering stack included Python, Node.js, and TypeScript.</p>
    HTML
  }
]

cases.each_with_index do |item, position|
  case_study = CaseStudy.find_or_initialize_by(slug: item.fetch(:slug))
  if case_study.new_record?
    case_study.assign_attributes(item.except(:slug).merge(position: position + 1, published: true))
    case_study.save!
  elsif case_study.body.blank?
    case_study.update!(body: item.fetch(:body))
  end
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
