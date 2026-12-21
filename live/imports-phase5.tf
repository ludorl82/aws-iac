# Import blocks for phase 5: Route53 lrl.io + CloudFront + the ACM cert.
#
# Records import as "ZONEID_name_TYPE". NS and SOA are imported too so the
# zone is fully described — otherwise they read as drift forever.

import {
  to = aws_route53_zone.lrl_io
  id = "Z3763GCGZU6IDP"
}

import {
  to = aws_route53_record.lrl_io_apex_a
  id = "Z3763GCGZU6IDP_lrl.io_A"
}

import {
  to = aws_route53_record.lrl_io_ns
  id = "Z3763GCGZU6IDP_lrl.io_NS"
}

import {
  to = aws_route53_record.lrl_io_soa
  id = "Z3763GCGZU6IDP_lrl.io_SOA"
}

import {
  to = aws_route53_record.lrl_io_acm_validation
  id = "Z3763GCGZU6IDP__4b5f4e60841efcfb586927d1a2c58c2e.lrl.io_CNAME"
}

import {
  to = aws_cloudfront_distribution.lrl_io
  id = "EWDRKSTHXOKI7"
}

# CloudFront-attached ACM certs are us-east-1 only; the provider alias exists
# solely for this.
import {
  provider = aws.us_east_1
  to       = aws_acm_certificate.lrl_io
  id       = "arn:aws:acm:us-east-1:376513993906:certificate/7c1c94ef-3758-4325-a524-5ed177426b5a"
}
