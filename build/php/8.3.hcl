variable "PHP_8_3" {
  type = map(string)
  default = {
    PHP_BASE_IMAGE = "php:8.3.38-fpm-alpine3.24@sha256:03482bdb1bb4b96ef1c503a060e41e6cd5193adaf71eb3e17b26a968a2dcdc5f"
    EXTENSIONS = "bcmath gd exif intl calendar ldap zip pcntl opcache sockets mysqli pdo_pgsql pdo_mysql redis amqp xdebug pcov xhprof opentelemetry grpc protobuf"
    PACKAGES = ""
    # renovate: datasource=packagist depName=phpredis/phpredis
    REDIS_VERSION = "6.3.0"
    # renovate: datasource=packagist depName=php-amqp/php-amqp
    AMQP_VERSION = "2.3.0"
    # renovate: datasource=packagist depName=xdebug/xdebug
    XDEBUG_VERSION = "3.5.3"
    # renovate: datasource=packagist depName=pecl/pcov
    PCOV_VERSION = "1.0.12"
    # renovate: datasource=packagist depName=open-telemetry/ext-opentelemetry
    OPENTELEMETRY_VERSION = "1.5.0"
    # renovate: datasource=packagist depName=grpc/grpc-php-ext
    GRPC_VERSION = "1.86.1"
    # renovate: datasource=packagist depName=extport/protobuf
    PROTOBUF_VERSION = "36.2.0.1"
    PROTOBUF_MODULE_VERSION = "5.36.2"
    # renovate: datasource=github-tags depName=longxinH/xhprof
    XHPROF_TAG = "v2.3.10"
    XHPROF_COMMIT = "da774867b337de4a1caeb5dfdd6a3f6793f73391"
  }
}

group "ci-8-3" {
  targets = ["php-8-3-alpine", "php-8-3-alpine-node24", "php-8-3-trixie", "php-8-3-trixie-node24"]
}

target "_php-8-3-alpine" {
  labels = { "io.github.marlub.docker-php.base-target" = "php-8-3-alpine" }
  inherits = ["_common"]
  args = extension_args(PHP_8_3)
}

target "php-8-3-alpine" {
  inherits = ["_php-8-3-alpine"]
  target = "php"
  tags = ["docker-php:8.3-fpm-alpine3.24"]
}

target "php-8-3-alpine-node24" {
  inherits = ["_php-8-3-alpine"]
  target = "php-node"
  tags = ["docker-php:8.3-fpm-alpine3.24-node24"]
}

target "_php-8-3-trixie" {
  inherits = ["_common", "_debian"]
  labels = { "io.github.marlub.docker-php.base-target" = "php-8-3-trixie", "io.github.marlub.docker-php.default-debian" = "true" }
  args = extension_args(merge(PHP_8_3, {
    PHP_BASE_IMAGE = "php:8.3.38-fpm-trixie@sha256:c24aed77ef82ee05681d34d564b016460f26279537ee15b3ec12e1d795915075"
  }))
}

target "php-8-3-trixie" {
  inherits = ["_php-8-3-trixie"]
  target = "php"
  tags = ["docker-php:8.3-fpm-trixie"]
}

target "php-8-3-trixie-node24" {
  inherits = ["_php-8-3-trixie"]
  target = "php-node"
  tags = ["docker-php:8.3-fpm-trixie-node24"]
}
