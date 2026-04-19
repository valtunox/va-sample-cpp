# va-sample-cpp

Minimal C++ HTTP application used as a sample deployment target by the Valtunox
provisioner. Built on the header-only [cpp-httplib](https://github.com/yhirose/cpp-httplib)
library so the repo has no compile-time dependencies beyond `g++`.

## Endpoints

| Method | Path      | Returns                          |
|--------|-----------|----------------------------------|
| GET    | `/`       | HTML landing page (`index.html`) |
| GET    | `/health` | JSON health payload              |

## Configuration

| Env var    | Default | Purpose                   |
|------------|---------|---------------------------|
| `app_port` | `8080`  | Port the server binds to  |

## Build and run

### Docker

```
docker build -t va-sample-cpp .
docker run --rm -p 8080:8080 va-sample-cpp
```

Then open http://localhost:8080.

### Local (Linux/macOS)

```
curl -fsSL -o httplib.h https://raw.githubusercontent.com/yhirose/cpp-httplib/master/httplib.h
g++ -std=c++17 -O2 -pthread -o server main.cpp
./server
```

## License

MIT — see [LICENSE](LICENSE).
