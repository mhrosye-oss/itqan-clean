<?php

namespace App\Http;

use Illuminate\Http\Request;
use Illuminate\Http\Response;

class Router {
    protected $request;
    protected $routes = [];

    public function __construct(Request $request) {
        $this->request = $request;
    }

    public function get($path, $action) {
        $this->addRoute('GET', $path, $action);
    }

    public function post($path, $action) {
        $this->addRoute('POST', $path, $action);
    }

    public function put($path, $action) {
        $this->addRoute('PUT', $path, $action);
    }

    public function patch($path, $action) {
        $this->addRoute('PATCH', $path, $action);
    }

    public function delete($path, $action) {
        $this->addRoute('DELETE', $path, $action);
    }

    protected function addRoute($method, $path, $action) {
        // تنظيف المسار
        $cleanPath = trim($path, '/');
        $this->routes[] = [
            'method' => strtoupper($method),
            'path' => $cleanPath,
            'action' => $action
        ];
    }

    public function resolve($requestMethod, $requestUri) {
        $cleanUri = trim($requestUri, '/');
        // إزالة بادئة api/v1 إن وجدت لتسهيل المطابقة
        $cleanUri = preg_replace('#^(api/v1/|api/|index\.php/api/v1/|index\.php/)#', '', $cleanUri);
        $cleanUri = trim($cleanUri, '/');

        foreach ($this->routes as $route) {
            if ($route['method'] !== strtoupper($requestMethod)) {
                continue;
            }

            $routePattern = preg_replace('#\{[a-zA-Z0-9_]+\}#', '([^/]+)', $route['path']);
            if (preg_match('#^' . $routePattern . '$#', $cleanUri, $matches)) {
                array_shift($matches);
                return $this->executeAction($route['action'], $matches);
            }
        }

        return Response::json([
            'error' => [
                'status' => 404,
                'message' => "المسار المطلوب غير موجود: $requestUri"
            ]
        ], 404);
    }

    protected function executeAction($action, array $params = []) {
        if (is_callable($action)) {
            return call_user_func_array($action, array_merge([$this->request], $params));
        }

        if (is_array($action)) {
            [$controllerClass, $method] = $action;
            $controller = new $controllerClass();
            return call_user_func_array([$controller, $method], array_merge([$this->request], $params));
        }

        return Response::json(['error' => 'تعذر تنفيذ الإجراء'], 500);
    }
}

