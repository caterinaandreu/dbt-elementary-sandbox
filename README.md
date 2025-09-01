# dbt-elementary-sandbox

## Setup Instructions

### 1. Start a Postgres instance
Start a Postgres instance on your machine using Docker:
```sh
docker-compose up -d
```

### 2. Create a Python virtual environment

Open a terminal in the project directory and run:

```sh
python3 -m venv venv
```

This will create a folder named `venv` containing your virtual environment. Then activate the `venv`:

```sh
source venv/bin/activate
```

### 3. Install dependencies

With the virtual environment activated, run:

```sh
pip install -r requirements.txt
```

### 4. Start working on your project

Change to your dbt project directory and install dbt dependencies:
```sh
cd elementary_test
dbt deps      # Install dbt package dependencies
```

Run your dbt models:
```sh
dbt run       # Build models
```

Run dbt tests:
```sh
dbt test      # Run tests
```

Generate an Elementary data reliability report:
```sh
edr report --project-dir . --profiles-dir . --profile-target dev
```
