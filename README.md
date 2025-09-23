# RSpec Testing Playground

A comprehensive demonstration project showcasing the powerful testing capabilities of RSpec in Ruby applications.

## Features

This project demonstrates several advanced RSpec features:

- **Shared Examples**: Reuse test behavior across multiple specs
- **Shared Contexts**: Share setup and objects between tests
- **VCR**: Record and replay HTTP interactions for reliable tests
- **Mocking & Stubbing**: Control test behavior with test doubles
- **Argument Matchers**: Test method calls with specific arguments

## Getting Started

### Prerequisites

- Ruby 3.0+
- Bundler

### Installation

```bash
# Clone the repository
git clone <repository-url>

# Install dependencies
bundle install
```

## Running Tests

### Run All Tests (Excluding VCR)

```bash
bundle exec rspec --exclude-pattern "spec/vcr/**/*_spec.rb"
```

### Run Specific Test Files

```bash
bundle exec rspec spec/user_spec.rb
bundle exec rspec spec/recipe_spec.rb
bundle exec rspec spec/ingredient_spec.rb
```

### Run Tests by Tag

```bash
bundle exec rspec --tag focus
```

### Run VCR Examples

The VCR examples require a different setup:

```bash
# Navigate to the VCR directory
cd spec/vcr

# Run the tests in the VCR context
RACK_ENV=test bundle exec rspec spec/hello.rb
RACK_ENV=test bundle exec rspec spec/film_spec.rb
```

## Project Structure

```
├── lib/              # Core classes being tested
│   ├── dog.rb
│   ├── ingredient.rb
│   ├── recipe.rb
│   └── user.rb
│
├── spec/             # Test specifications
│   ├── argument_matcher/      # Argument matching examples
│   ├── shared_contexts/       # Reusable test contexts
│   ├── shared_examples/       # Reusable test behaviors
│   ├── vcr/                   # HTTP recording/replay tests
│   ├── *_spec.rb              # Individual test files
│   └── spec_helper.rb         # RSpec configuration
```

## Contributing

1. Fork the project
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request
