/* Copyright © 2021 Collabora Ltd.
 * SPDX-License-Identifier: BSD-3-Clause
 * (See debian/copyright) */

char *_v3_curl_version (void);
char *_v4_curl_version (void);

char *
_v3_curl_version (void)
{
  return "mock system libcurl (CURL_OPENSSL_3 ABI)";
}

char *
_v4_curl_version (void)
{
  return "mock system libcurl (CURL_OPENSSL_4 ABI)";
}

__asm__(".symver _v3_curl_version, curl_version@CURL_OPENSSL_3");
__asm__(".symver _v4_curl_version, curl_version@CURL_OPENSSL_4");
