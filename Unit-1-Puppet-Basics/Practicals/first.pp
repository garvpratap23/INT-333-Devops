file { '/tmp/int333-first-manifest.txt':
  ensure  => file,
  mode    => '0644',
  content => "INT333 Puppet Practical 3 - Managed by Puppet\n",
}
