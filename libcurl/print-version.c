/* Copyright © 2021 Collabora Ltd.
 * SPDX-License-Identifier: BSD-3-Clause
 * (See debian/copyright) */

#include <stdio.h>

char *curl_version (void);

int main (void)
{
  printf ("%s\n", curl_version ());
  return 0;
}
