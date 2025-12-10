# EasyBroker Viewer

A lightweight Ruby CLI tool that consumes the EasyBroker Test API and displays properties using a clean, interactive console interface.
Includes Markdown report generation, unit tests, and a simple OOP structure.

## 📦 Requirements
```
* Ruby 2.7+
* Bundler
```

## EasyBroker Test API Key

### ⚙️ Installation
```bash
bundle install
```

### 🚀 Usage
1. Export your EasyBroker test environment API key
```bash
export EASYBROKER_API_KEY="your_test_api_key"
```

2. Run the application
```bash
ruby run.rb
```


You will see an interactive menu powered by TTY::Prompt:

```bash

EasyBroker Viewer - Select an option:
› List Properties
  Generate Markdown Report
  Run tests
  Exit
```

### 📋 Features
##### ✔ List Properties
*Fetches properties from the EasyBroker API and displays them in a formatted console table using TTY::Table.*

##### ✔ Generate Markdown Report
*Creates a clean .md report with all properties and saves it to:
/reports/properties_<timestamp>.md*

##### ✔ Run Tests
*Runs the test suite:*
```bash
rspec
```

## 📁 Project Structure
```json
lib/
  easybroker/
    client.rb
    properties_fetcher.rb
    property.rb
  ui/
    table_render.rb
    doc_render.rb
run.rb
spec/
  easybroker/
    client_spec.rb
    properties_fetcher_spec.rb
    property_spec.rb
README.md
```

## 🧪 Running Tests
To run the test suite, execute:
```bash
rspec
```

#### *📝 Notes*
<small>
  The application loops until you select Exit.
  API failures are safely rescued and displayed to the user.
  Markdown reports are generated automatically without requiring external tools.
</small>
