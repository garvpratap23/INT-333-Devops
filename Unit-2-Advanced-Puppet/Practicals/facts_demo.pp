$host = $facts['networking']['hostname']
$os   = $facts['os']['name']
$rel  = $facts['os']['release']['full']

file { '/tmp/host-info.txt':
  ensure  => file,
  mode    => '0644',
  content => "Host: ${host}\nOS: ${os} ${rel}\n",
}
