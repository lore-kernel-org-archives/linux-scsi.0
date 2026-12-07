Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639839;
	b=GXDuMlxAgGW6/Xd8lI4rKmptswXqEQGROuwwaXyL29V7sk/foREpREAyxlKlDlSl4Vb4
	 0gQO9xrwgUNa7EKc4MyY5w4Gvp8iOipLNMWHK/oNmvtxJuHfgF4IEDM3aj3fgFcOdofWG
	 c0aUsw8RKeCcz3QSSz8D1PshgT9pZrVU92GxJfWp0jRXcfnHZ54EHQICSopdDbpfPh0yO
	 RUdltyG0LfKfm7YMmwz2hiFRYsE8lsFU+Fdt4CLcFUkeQPJ2yM+e10CSRPlIv9Yb13Ftu
	 CwjP5XUFxMaW+EDeZMEDVhX21wvwu2efQtSlIjceex84dTOOYJ9Fz25FFrDp53PCVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fAuqI4lT8KbeqTyNQTwcNPYgjC6amr4iPt0jh0jXAK8=;
	b=TUVVPFNMogrrf+3FDIFvjpH/SvrURLMTnvXNJzouV4kN4NuPE16khU66ClEoANs1Jm5d
	 NSEs88DH62zAAPhwRrKBGsp2WlUmlCcRUZQ44+4hQDwOH9lTG8GEMIq7vGIpfuRXCHW7Z
	 QVmCUCnwS+QhEbeRynzsfXW/E/e3/kykSfSsCjumHidowq9ANEmgxgZzSYiI9JAy8s5hX
	 JHYY/g3tTHV6Tn7RkNZthbrdulLPurnGdBvnpQzgH10dThuF2tePezZd8PwqCrHm42N/6
	 L7hQmqmJEt937crvDWM2P/VdTq4pXPd4ZXvXrM2tPqQUDupDY+NPVJDnlH2nOhcgz3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeYWpwmB;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A11606A31D
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 10:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeYWpwmB
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e2e3488d2cso135217b3a.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 02:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639838; x=1797244638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fAuqI4lT8KbeqTyNQTwcNPYgjC6amr4iPt0jh0jXAK8=;
        b=TeYWpwmBDial2lzvrUomyfFWZAF5O3O/uSTkgSQho1+F0ae6ozL5sVoIkEeX0rjVfd
         GiT+dMSDzWQkol4ZDu8JEXTY8LgemwPQFKyDhybCdRkWzR/K6wT+kSBfzYYytFcXFpeV
         au2ba1vI5AJNy5+o6OOUX9cEW3794YG3TsfVigLLT3zN3xuWEEJseL3rBwOqlgmcpdHG
         YTuohxZS1z/gy+WcIsZN1fuOiIBugcf9Oj+pDdkU2AytreTWoYyAKcjAbX3waOxhuSZF
         fcstEsZwedH3Hl+R5TONi7W4NK8FkQgUT3OqwlpZDQSAeo5mwFm33VuIuv3Lp/5AvPEV
         U0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639838; x=1797244638;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fAuqI4lT8KbeqTyNQTwcNPYgjC6amr4iPt0jh0jXAK8=;
        b=lxCgfQ2qw12e57H2u5PvO8MrszbTm/1n05tMo2wSAC77t9yssbC/ZJ1aeCgBVJgdSX
         0AnCzL7aDmszgpdqAKLUIHb+CtOSqyOP7qNa/OW0lknWmzWKjLLgUCqWyGcecAjGvhPX
         6OODR+2IWNPUuipLVyUKnTXcRT34a3GY8CU1gRmTKT0jvtD1NbDVFx8P1KLIcfWNmOud
         yn8Ms7kepJ024mOxnov9jhdyJ67pEORpvBaaTYP+MTXxxtIk+QyDBjvNgg9hKDg+K3hK
         9fzWdiJTl/2iawK8YEQnDfipGWVs8dK/fVsDpRM/CH3+qxNLPjojk9jTKVzpSS6zmPw3
         4gZw==
X-Forwarded-Encrypted: i=1; AL+hErHmmVabcNWAIYGhz5Eet2Ha0frirzYh+oI/A5b2bjIO+a6NkEHgOm2udPfdSKOG06M9wJcK1O2HWWXa@vger.kernel.org
X-Gm-Message-State: AB4q+uHJNR1Nf0sHfkDzW7ypFWkx4SFCsJVGKLtazQrn2vI5RSUXgAmF
	bgEd3juHS1xymjDEqr6rG3w48kdJ8iiVxP6+cFhZ+KDdwu2Wc/0vtBiV
X-Gm-Gg: AZFdTZe1AxEqqXz8kMN4077ozet9BsUhuXkosdu5xc1D7b/YUmCxifCePoAtlAN0bmt
	fcGoltCiyAeHuzh+024AjaFTRXvkAac70LKkK4LAaKPcyw/Mtn81/K4O5el5LqJWkQDNCWX6sUh
	8bA9v0kzuLi7ElLU9yZv2i+Sv/ZtmXItziJu8CKrZOw53OwyRREgOe3nsadpAehYrqEw9YHi3lS
	7oPZULKfx9oWEjO9rm7sbszphVWn+yLDMx0QIS+ucNyAZMWHfUiwy533t2PbpulOpJ29Hdutxs6
	dEb1cyzIMykRPhGMJiG60C8u8xhWGQcLmGFIppseoFUP360PTTAEFEYP3OmQlKH2ijItuzC/EkT
	HODKN6UAQIlz5BmHJpcYPOvRIL0r+K4zDgfytFqtJunS3bupqso49i8Aa+GkXG6eV7R4Ktlr/a3
	wqpoRK+pKZhPXoxMKB1sNkaizauClmIaulAMyXKi8ykpu0hjJEH2TQ1Pj5/g9U+BN4RNm52tj31
	1YK2Rx6LR4t3ghL+uombSyQ+GanhfEUARO5+ZdPdMxYehGhXSNtvlrhM4E74WVdlx5egin0QWss
	rKGcRGCQfadtMGxd0hSTBJ94HRCO8/OzO0osFadgq/kMbkE/h/2aarxNF9YN717zBmnJYX1NPA=
	=
X-Received: by 2002:a17:90b:384e:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b5e054f0c4mr9655048a91.7.1796639837909;
        Mon, 07 Dec 2026 02:37:17 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm16858467a91.0.2026.12.07.02.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:37:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Subject: [PATCH] scsi: elx: efct: Remove the unused debugfs directories
Date: Mon, 07 Dec 2026 07:37:12 -0300
Message-ID: <4837b1fe-932d-4def-9576-927b1c576b54@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each efct instance creates a "sessions" directory under a shared
"efct" debugfs root, and counts the instances to know when to remove
the root. Nothing is ever created inside those directories.

The counting is also wrong. Every instance uses the same name, so on
a host with two efct ports the second debugfs_create_dir() fails with
-EEXIST:

  debugfs: 'sessions' already exists in 'efct'
  efct 0000:02:00.3: failed to create debugfs entry for sessions

The error is ignored, so the port stays bound, and the count is not
incremented, but efct_xport_delete_debugfs() decrements it
unconditionally. Unbinding that second port drops the count to zero
and removes the root recursively, which removes the first port's
"sessions" directory and leaves the first port's pointer to it stale.
Detaching the first port later passes that pointer to
debugfs_remove():

  BUG: kernel NULL pointer dereference, address: 0000000000000098
  RIP: 0010:down_write+0x21/0x80
  Call Trace:
   __simple_recursive_removal+0x55/0x240
   simple_recursive_removal+0x10/0x20
   debugfs_remove+0x44/0x80
   efct_xport_detach+0x4e/0xa0 [efct]
   efct_device_detach.isra.0+0x7c/0xd0 [efct]
   efct_pci_remove+0x2b/0x110 [efct]
   ...
   efct_exit+0x10/0xc70 [efct]

Seen on an LPe31004 with two functions bound to efct through
driver_override: unbind the second function, then rmmod efct.

The directories have been empty since the driver was added, and the
shared root is also created without locking. Remove the code instead
of fixing the reference counting.

Tested on the same card: binding and unbinding the second function
twice, then rmmod efct, no longer oopses.

Fixes: ae3272ec5e97 ("scsi: elx: efct: Fix pointer error checking in debugfs init")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_driver.h |  2 --
 drivers/scsi/elx/efct/efct_xport.c  | 48 -----------------------------
 2 files changed, 50 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_driver.h b/drivers/scsi/elx/efct/efct_driver.h
index 0e3c931db..09706e780 100644
--- a/drivers/scsi/elx/efct/efct_driver.h
+++ b/drivers/scsi/elx/efct/efct_driver.h
@@ -11,7 +11,6 @@
  * OS specific includes
  */
 #include <linux/module.h>
-#include <linux/debugfs.h>
 #include <linux/firmware.h>
 #include "../include/efc_common.h"
 #include "../libefc/efclib.h"
@@ -91,7 +90,6 @@ struct efct {
 	u32				target_io_timer_sec;
 
 	int				speed;
-	struct dentry			*sess_debugfs_dir;
 };
 
 #define FW_WRITE_BUFSIZE		(64 * 1024)
diff --git a/drivers/scsi/elx/efct/efct_xport.c b/drivers/scsi/elx/efct/efct_xport.c
index 9dcaef6fc..815466b33 100644
--- a/drivers/scsi/elx/efct/efct_xport.c
+++ b/drivers/scsi/elx/efct/efct_xport.c
@@ -7,9 +7,6 @@
 #include "efct_driver.h"
 #include "efct_unsol.h"
 
-static struct dentry *efct_debugfs_root;
-static atomic_t efct_debugfs_count;
-
 static const struct scsi_host_template efct_template = {
 	.module			= THIS_MODULE,
 	.name			= EFCT_DRIVER_NAME,
@@ -36,47 +33,6 @@ efct_xport_alloc(struct efct *efct)
 	return xport;
 }
 
-static int
-efct_xport_init_debugfs(struct efct *efct)
-{
-	/* Setup efct debugfs root directory */
-	if (!efct_debugfs_root) {
-		efct_debugfs_root = debugfs_create_dir("efct", NULL);
-		atomic_set(&efct_debugfs_count, 0);
-	}
-
-	/* Create a directory for sessions in root */
-	if (!efct->sess_debugfs_dir) {
-		efct->sess_debugfs_dir = debugfs_create_dir("sessions",
-							efct_debugfs_root);
-		if (IS_ERR(efct->sess_debugfs_dir)) {
-			efc_log_err(efct,
-				    "failed to create debugfs entry for sessions\n");
-			goto debugfs_fail;
-		}
-		atomic_inc(&efct_debugfs_count);
-	}
-
-	return 0;
-
-debugfs_fail:
-	return -EIO;
-}
-
-static void efct_xport_delete_debugfs(struct efct *efct)
-{
-	/* Remove session debugfs directory */
-	debugfs_remove(efct->sess_debugfs_dir);
-	efct->sess_debugfs_dir = NULL;
-	atomic_dec(&efct_debugfs_count);
-
-	if (atomic_read(&efct_debugfs_count) == 0) {
-		/* remove root debugfs directory */
-		debugfs_remove(efct_debugfs_root);
-		efct_debugfs_root = NULL;
-	}
-}
-
 int
 efct_xport_attach(struct efct_xport *xport)
 {
@@ -247,8 +203,6 @@ efct_xport_initialize(struct efct_xport *xport)
 	/* Get FC link and host statistics perodically*/
 	efct_xport_config_stats_timer(efct);
 
-	efct_xport_init_debugfs(efct);
-
 	return rc;
 
 tgt_dev_out:
@@ -511,8 +465,6 @@ efct_xport_detach(struct efct_xport *xport)
 		timer_delete(&xport->stats_timer);
 
 	efct_hw_teardown(&efct->hw);
-
-	efct_xport_delete_debugfs(efct);
 }
 
 static void
-- 
2.55.0

