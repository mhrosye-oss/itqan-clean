<?php

namespace Illuminate\Foundation;

use Illuminate\Http\Request;
use Illuminate\Http\Response;

class Application {
    protected static $instance;
    protected $basePath;

    public function __construct($basePath = null) {
        $this->basePath = $basePath;
        static::$instance = $this;
    }

    public static function getInstance() {
        if (!static::$instance) {
            static::$instance = new static(dirname(__DIR__));
        }
        return static::$instance;
    }

    public function handleRequest(Request $request) {
        $response = $this->dispatch($request);
        $response->send();
    }

    public function dispatch(Request $request) {
        $uri = $request->getRequestUri();
        $method = $request->getMethod();

        // تحميل ملف التوجيهات
        $router = new \App\Http\Router($request);
        require dirname(__DIR__) . '/routes/api.php';

        return $router->resolve($method, $uri);
    }
}

namespace Illuminate\Http;

class Request {
    protected $server;
    protected $get;
    protected $post;
    protected $headers;
    protected $content;
    protected $json;

    public function __construct() {
        $this->server = $_SERVER;
        $this->get = $_GET;
        $this->post = $_POST;
        $this->content = file_get_contents('php://input');
        $this->json = json_decode($this->content, true) ?: [];
        $this->headers = function_exists('getallheaders') ? getallheaders() : [];
    }

    public static function capture() {
        return new static();
    }

    public function getMethod() {
        return $this->server['REQUEST_METHOD'] ?? 'GET';
    }

    public function getRequestUri() {
        $uri = $this->server['REQUEST_URI'] ?? '/';
        $pos = strpos($uri, '?');
        return $pos !== false ? substr($uri, 0, $pos) : $uri;
    }

    public function getQueryParams() {
        return $this->get;
    }

    public function query($key, $default = null) {
        return $this->get[$key] ?? $default;
    }

    public function input($key = null, $default = null) {
        if ($key === null) {
            return array_merge($this->get, $this->post, $this->json);
        }
        return $this->json[$key] ?? $this->post[$key] ?? $this->get[$key] ?? $default;
    }

    public function all() {
        return array_merge($this->get, $this->post, $this->json);
    }

    public function header($name, $default = null) {
        foreach ($this->headers as $key => $val) {
            if (strcasecmp($key, $name) === 0) {
                return $val;
            }
        }
        return $default;
    }

    public function bearerToken() {
        $auth = $this->header('Authorization', '');
        if (preg_match('/Bearer\s+(.*)$/i', $auth, $matches)) {
            return trim($matches[1]);
        }
        return null;
    }
}

class Response {
    protected $content;
    protected $statusCode;
    protected $headers;

    public function __construct($content = '', $statusCode = 200, array $headers = []) {
        $this->content = $content;
        $this->statusCode = $statusCode;
        $this->headers = $headers;
    }

    public static function json($data, $statusCode = 200, array $headers = []) {
        $headers['Content-Type'] = 'application/json; charset=UTF-8';
        return new static(json_encode($data, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT), $statusCode, $headers);
    }

    public function send() {
        http_response_code($this->statusCode);
        foreach ($this->headers as $key => $value) {
            header("$key: $value");
        }
        echo $this->content;
        exit;
    }
}

// Bootstrap return
return new \Illuminate\Foundation\Application(dirname(__DIR__));

