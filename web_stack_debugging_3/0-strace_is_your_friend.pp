# Fixes the typo in WordPress wp-settings.php causing Apache 500 errors
exec { 'fix-wordpress':
  command => 'sed -i s/phpp/php/g /var/www/html/wp-settings.php',
  path    => ['/bin', '/usr/bin'],
}
