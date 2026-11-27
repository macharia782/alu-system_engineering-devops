# Increases the Nginx open file descriptor limit in /etc/default/nginx and restarts Nginx
exec { 'fix--for-nginx':
  command => 'sed -i "s/15/4096/" /etc/default/nginx',
  path    => ['/usr/local/bin', '/bin', '/usr/bin'],
}

exec { 'nginx-restart':
  command => 'nginx restart',
  path    => ['/etc/init.d', '/usr/sbin', '/sbin', '/bin', '/usr/bin'],
  require => Exec['fix--for-nginx'],
}
