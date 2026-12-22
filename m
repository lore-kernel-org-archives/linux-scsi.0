Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940043;
	b=NjJpkQJX7aQf9bkx78H2E/AsdeJtGSvNt3clzB4NUQkctdpr0ngUCy/6sssLowlKxA37
	 zxmnnpFZvuKdlxKkGCxrS9hhXoG9XfEvIE9NuZr1rfhN4+hUcPuZRbNucGf7HByDi8oMv
	 qZYhy8vn0HFPBykruyRFM0JB8pv5yDnmhop4aQ80GKz2gXjHwHkj0tqh2fqf8wWZUxIBb
	 fcdIGe56iwKBrSL9l18ClmYosKtSLsA1yqsTzuqX+M9qyckxHE16gsqR754F4+8/n/KvM
	 IfiqRqBd0GdW9tNtu5pQmuu+5iups1LKZl3XT6OoN9ODgWdOJ/NquB/B6kbgvU6kySA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940043;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7Y08/1RwJ1RW97pCnan84zMPtFI6W7V7atOsCySG5AI=;
	b=r1Ng3vr42JGEf10RlhMDwU+xpm9m9lEwQp8t3JB/zcJNI0Vml+99WQb0GlSpWpuan8+c
	 mwSh8GVDZLvrBTsOwt+wdZwDPeVCc9T6ObxUf5PqizmmHPcMzk0pF4HMaTdHNdXcsXCje
	 KQs8kNkXUmArgCuLqW+Q6Jk7qHaxSAKd6qL5mqpaHiy3bONYVMF7vmRrUjfpvvcghvyqD
	 faCDvU7DCIUGcG/87gJ4fe5Go6e4jiKLZ4uF7SkS1tWDlWCaXj/9zc7ZygcEqeGbq4juH
	 /q1adshRV6EyFMlDyVFah99/OfikHIiXJf1rGCqI+q3sOvA6zL2icH/meZhq2bNi6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=KM8hySe7;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A63606A33B;
	Tue, 22 Dec 2026 11:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A63606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=KM8hySe7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797940034; bh=7Y08/1RwJ1RW97pCnan84zMPtFI6W7V7atOsCySG5AI=;
	h=From:To:Cc:Subject:Date;
	b=KM8hySe7FrpdFxaD9Pp5N/1QrVZ6XmskCsJL5UAEi2Pk8pgiEMfO1pLHKyLx/2sMb
	 +8hxXT0SQ2Zouet6DkLtvXLvHMyGmZmAZ/eWYO0QnSB9wAbHm4QhiFLZYxwP5MM4Qp
	 ZRmEBVce8FKyzAvGP/3moRYW2PCZLXsKaIEeOvjk=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id BC69D0EE; Tue, 22 Dec 2026 19:47:06 +0800
X-QQ-mid: xmsmtpt1797940026t8a8pb08f
Message-ID: <tencent_EF54380B21C1E7A0D1B5BC9F36B853E8EE0A@qq.com>
X-QQ-XMAILINFO: NEMPemWw9Fvgi7+haoHMgrF2N5qiTeIEDNOttZB7yrLBoggM/JolDE8r8eWtas
	 QTqMZ0LPcsCjVrv2piJo5XurTvnM5CTp5w4G/mQ0Jb/4xMFB5KwB1frTz4lHU1uh9Sa+LYw5CydO
	 Iy4VjqAVS/6IxA6C1kJyxLHi7vyhl3Lyy6DjK1/pxZusqTuxtdFNDo0FV9W2LOi+K83a2wH4bl80
	 jSvOTJJMZnJALWtZ+2B68nsGloLlPRu2HeHED8t0mdfelBbb2ioaX38SRWEqcVED8gmSmAEpqBcP
	 b2cSU4SfYDKS8NzEalWshclGYKn5HG/Zeq2S3+5xoBYAyH5kVoChL0CgYklAjPueUYASRG3ZAAkQ
	 ORijxwxAcpT7ldJf1/ezaldrHd9S3Jut5lLJa38vVAUicfgEzbM+/rt91+NOnuALnqfHUGEeqP2x
	 2wMXpFlPLu88tqd7rg6IP1eVy45ZSwnUOeuOGtWYpiofL40QRHvD2t6V1UZRjo4MPqK1N5oHEOoR
	 HxNgiFqPGHKBTVlQ7AsBEiC6esyt5uH4SMweHuiJx/1UvySpgODMlq1Hx9OfWsa4Z5mHAgirAt+i
	 Fa5PCos6wHBQnS+RnjcVj9yWciZTQJ3lhk+swVirpi2tYR880/vUI5UFWd3BwVflFX4Ts2d/FSZG
	 LMlQEYo7UWZamaY6oL8P+I+gPmlVcLb7PmI5xaB7E5UEAKgf/BzuX+CmPS4aVXPtkWkVZ+v+diQD
	 cXnoW5ayYCJ75S+juPPe1ju847Gr9jhBmK2tBRlndCH82gUpHILDR6UhbHmWdpx6aCP8Hy6ZUJqt
	 EYPWybejxU/oFTMJStiBqPWmUeH3/p+LIPxcqcE4JZNXf4Q9sLGkwxVkcz8MvratEazqIrcdcxz7
	 j31b1tR4k8nAF80uX08XoyAAwDK5xPOBpp7Gy98usT6xSYHRmztHyyde1iWI0GIyr4V2beYD2HvH
	 I3jD8QOyPkle0bBt5PD3UmJiu3nlKe6bhW4cyAQ50H2gPGLfCD7r0yClQe2fc+Xf99I/coOmgqME
	 RxUIsOiFjpnwQg+2zOCLEQn0snaP9b6TE4NlzgsUIJIfiFrnbBc6jkXP2poO8GEJmWnSZ369Lwir
	 DsttHJW/t2bx9tp58=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jingyi Sun <1045704958@qq.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: core: avoid integer overflow in scsi_report_lun_scan()
Date: Tue, 22 Dec 2026 19:47:04 +0800
X-OQ-MSGID: <20261222114704.47393-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In scsi_report_lun_scan(), the 32-bit LUN list length returned by the
target in the first four bytes of lun_data is added to
sizeof(struct scsi_lun) (8 bytes) without overflow checking:

    if (get_unaligned_be32(lun_data->scsi_lun) +
        sizeof(struct scsi_lun) > length) {
        length = get_unaligned_be32(lun_data->scsi_lun) +
                 sizeof(struct scsi_lun);
        kfree(lun_data);
        goto retry;
    }

If a faulty or malicious target reports a length in [0xfffffff8,
0xffffffff]:

  - On 32-bit architectures (where size_t is 32 bits), the addition
    wraps modulo 2^32 to 0..7, which is less than the initial 4096-byte
    buffer length.  The retry check is bypassed and num_luns is computed
    as 0x1fffffff, causing the subsequent loop to read far out of bounds
    past lun_data.

  - On 64-bit architectures (where size_t is 64 bits), the comparison
    succeeds, but assigning the 64-bit sum into unsigned int length
    truncates it to 0..7.  On retry, kmalloc(0) returns ZERO_SIZE_PTR
    (or allocates fewer than 8 bytes), leading to an invalid pointer
    dereference when lun_data->scsi_lun is read again.

Read the reported length once into lun_len and use check_add_overflow()
to detect overflow before comparing or retrying, falling back cleanly
with ret = 1 when the reported length exceeds 32-bit bounds.

Fixes: acd6d7382622 ("scsi: retry report-luns when reported LU count requres more memory")
Link: https://lore.kernel.org/all/6785b8f2-e089-4e02-848d-6c3327f67750@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/scsi/scsi_scan.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/scsi/scsi_scan.c b/drivers/scsi/scsi_scan.c
index 52f3b525d2fd..1b8ddf3fa533 100644
--- a/drivers/scsi/scsi_scan.c
+++ b/drivers/scsi/scsi_scan.c
@@ -34,6 +34,7 @@
 #include <linux/kthread.h>
 #include <linux/spinlock.h>
 #include <linux/async.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/unaligned.h>
 
@@ -1448,7 +1449,7 @@ static int scsi_report_lun_scan(struct Scsi_Host *shost,
 	__must_hold(&shost->scan_mutex)
 {
 	unsigned char scsi_cmd[MAX_COMMAND_SIZE];
-	unsigned int length;
+	unsigned int length, lun_len, new_len;
 	u64 lun;
 	unsigned int num_luns;
 	int result;
@@ -1570,16 +1571,21 @@ static int scsi_report_lun_scan(struct Scsi_Host *shost,
 	/*
 	 * Get the length from the first four bytes of lun_data.
 	 */
-	if (get_unaligned_be32(lun_data->scsi_lun) +
-	    sizeof(struct scsi_lun) > length) {
-		length = get_unaligned_be32(lun_data->scsi_lun) +
-			 sizeof(struct scsi_lun);
+	lun_len = get_unaligned_be32(lun_data->scsi_lun);
+	if (check_add_overflow(lun_len, sizeof(struct scsi_lun), &new_len)) {
+		sdev_printk(KERN_WARNING, sdev,
+			    "scsi scan: REPORT LUNS length %u too large\n",
+			    lun_len);
+		ret = 1;
+		goto out_err;
+	}
+	if (new_len > length) {
+		length = new_len;
 		kfree(lun_data);
 		goto retry;
 	}
-	length = get_unaligned_be32(lun_data->scsi_lun);
 
-	num_luns = (length / sizeof(struct scsi_lun));
+	num_luns = lun_len / sizeof(struct scsi_lun);
 
 	SCSI_LOG_SCAN_BUS(3, sdev_printk (KERN_INFO, sdev,
 		"scsi scan: REPORT LUN scan\n"));
-- 
2.43.0

