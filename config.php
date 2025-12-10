<?php
$CONFIG = array (
  'htaccess.RewriteBase' => '/',
  'memcache.local' => '\\OC\\Memcache\\APCu',
  'apps_paths' => 
  array (
    0 => 
    array (
      'path' => '/var/www/html/apps',
      'url' => '/apps',
      'writable' => false,
    ),
    1 => 
    array (
      'path' => '/var/www/html/custom_apps',
      'url' => '/custom_apps',
      'writable' => true,
    ),
  ),
  'upgrade.disable-web' => true,
  'instanceid' => 'ochubzmgqf5h',
  'passwordsalt' => 'sxFHAbrKBOeXvIHUfCTauD5gewcExE',
  'secret' => 'C0rSVLO8UlFCGYWskDGmygS6Ie2Wkx6AZo/lhiNsBirwxUs7',
  'trusted_domains' => 
  array (
    0 => 'localhost',
    1 => 'nextcloud',
    2 => '127.0.0.1',
  ),
  'datadirectory' => '/var/www/html/data',
  'dbtype' => 'mysql',
  'version' => '32.0.1.2',
  'overwrite.cli.url' => 'http://localhost:8080',
  'dbname' => 'nextcloud',
  'dbhost' => 'db',
  'dbtableprefix' => 'oc_',
  'mysql.utf8mb4' => true,
  'dbuser' => 'nextcloud',
  'dbpassword' => 'Admin@123',
  'installed' => true,
  'config_preset' => 7,
  'defaultapp' => 'files,dashboard',
  'overwriteprotocol' => 'http',
  'trusted_proxies' => 
  array (
    0 => '127.0.0.1',
    1 => 'onlyoffice',
  ),
  'maintenance' => false,
  'allow_local_remote_servers' => true,
  'onlyoffice' => 
  array (
    'verify_peer_off' => true,
  ),
  'overwritewebroot' => '',
);
