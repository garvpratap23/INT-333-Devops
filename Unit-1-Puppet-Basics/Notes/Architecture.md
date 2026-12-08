# Puppet Architecture

Puppet uses a Master–Agent (client–server) architecture over HTTPS (default port `8140`), though standalone execution is also supported with `puppet apply`.

```text
+--------------------+         1. Facts + CSR          +--------------------+
|   Puppet Agent     | ------------------------------> |   Puppet Master    |
|  (Managed Node)    |                                 |   (Control Node)   |
|                    | <------------------------------ |                    |
|  - Facter          |   2. Signed Cert + Catalog      |  - Manifests (.pp) |
|  - Catalog Apply   |                                 |  - Templates (.epp)|
|  - Report Back     | ------------------------------> |  - Files/ & CA     |
+--------------------+         3. Run Report           +--------------------+
```

## Puppet Master Components
- **Manifests:** `.pp` files declaring resources and classes (`site.pp` is the main entry point).
- **Templates:** `.erb` or `.epp` dynamic config files rendered using Facter facts and variables.
- **Files:** Static assets served to agents using `puppet:///modules/<module_name>/<file>`.
- **Certificate Authority (CA):** Issues and signs SSL certificates (`puppetserver ca list`, `puppetserver ca sign`) so only authorized agents can pull catalogs.

## Puppet Client Components
- **Puppet Agent:** Background daemon polling the master (every 30 minutes by default) and applying catalogs.
- **Facter:** Collects machine metadata (`facter os`, `facter networking`, `facter memory`) and sends it to the master so catalogs adapt to the host OS and hardware.

## Master–Agent Run Flow
1. Agent collects facts via Facter and sends them to the Master over TLS.
2. Master compiles a catalog for that node using its manifests, modules, templates, and facts.
3. Agent fetches the catalog and compares each resource against the current local state.
4. Agent fixes any drift, refreshes subscribed services, and sends a run report back to the Master.
