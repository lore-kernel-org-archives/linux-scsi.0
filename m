Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717346;
	b=mT/DgfwD5agEXqpFPWKCU4Qer1aT1IOuNA3oDmESuWuZ7QIS9jmTB+yVjmboBkBnhCAb
	 oKSyyaHzUx4Vx2sG+wj3UGnVwgzlmGFztQkeJBMA+F3h33vfcXDLn7bW/c0JGuOp2hacd
	 q9LWC/2SKmeT1fhn14PUG9Ma0uA00PS0hRiiNkdY5vZcDfs3a/afJEn2YoZSMiU86FNNQ
	 QB2rnm8lpTW288w08WdRWelLo10YkDzcN0rEGV32LfVwPQALEfjg9K8Ot7nxR33wsCi1M
	 ReC6kV/UH2r8B39TMXNvZNCAQzGibU000fgS5vO0v4vIupczWt4DjVcj5yTsKMwVISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717346;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=U7EzmnGxSNBkUrDFeExdJWEy5SLWebuM1kcj5DZLLDs=;
	b=rDAqJzFBjKpClmmMmLyOBaO52OnKaB4jxwDBrINEKIo3y00LgmJocicsFp0haWmLiaVK
	 hk17yra7gm67rnl+1zaYjHMTZk9ntOrdouKuS3sRMkoDqRzHILj55wIGlZ5APm9r8ZyTw
	 c/QAExoMuUVwMCXlfBZqY9L7EKevZawoDjEk8knxbBB9vqNLN9168JqKIeYcRkDeENp6S
	 IMQ5x3vn+LI53yBFryMW1IzQzOfCtiX0DUWOi2m4WXhV1BWGtEYM8Ajgvn4nQ38ftjj45
	 MyEyt3t3I2yfDwzMxXtQOHRFrvTNq8GUvwz91lkKhkd0/+YxYdbtXDa4kcMWdwzKMHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=hGHOmwdn;
	arc=none smtp.remote-ip=160.236.53.44
Received: from mail-m1602365344.xmail.ntesmail.com (mail-m1602365344.xmail.ntesmail.com [160.236.53.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C442C606A683;
	Thu, 31 Dec 2026 11:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C442C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=hGHOmwdn
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72df613dc;
	Thu, 31 Dec 2026 19:42:13 +0800 (GMT+08:00)
From: Dongdong Hao <doubled@leap-io-kernel.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: dlemoal@kernel.org,
	hare@kernel.org,
	doubled@leap-io-kernel.com,
	yjzhang@leap-io-kernel.com,
	kezijie@leap-io-kernel.com,
	baikefan@leap-io-kernel.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/5] scsi: leapraid: Reject negative poll queue counts
Date: Thu, 31 Dec 2026 19:42:07 +0800
Message-Id: <20261231114211.602265-2-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231114211.602265-1-doubled@leap-io-kernel.com>
References: <20261231114211.602265-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2cbe85e4d03aekunmfec901ef188a8b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTx1KVk1JHh4dHR5CHxhMSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=hGHOmwdnYHSbPFkYTOgH9y/QvNdBK/BYhNAbZqeasqAo7V1rfLq8wktNy7xe4lC7QrMxAXUBBmal4StiDiLCM844KWfT/Bn0HY4NI8fKqsqyFNkZuIC1YWdNeXIgi7KFG/ZwNF2YDPGJt/NmYQLq0+y7HM9dJbzyvg42gpL9HEzXVKXnXUlzRgqMjv9UWZPe+7IiU82CyL1RkCZSD0UkibLpIOGpo/jD9K18jwgcqMCh7MBvLYDMsigrw2K+1+Et1SbJdG0s0uuGZiGAmj+6evCh2DPEfGgtgJNgjKioPkOm2QjmWuqAO8ZpwYBErEglRQCWEjTN1JXKs6QR1zS3Vg==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=U7EzmnGxSNBkUrDFeExdJWEy5SLWebuM1kcj5DZLLDs=;
	h=date:mime-version:subject:message-id:from;

The poll_queues module parameter accepts negative values, which
can bypass the existing upper bound check and result in an
invalid allocation size.

Use an unsigned integer for poll_queues and the corresponding
local variables in both the MSI and MSI-X setup paths. Use
min_t() to keep the queue count comparisons type-consistent.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 66b43c1c72e1..1c5ba04b79ad 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -8,8 +8,8 @@
 
 #include "leapraid_func.h"
 
-static int poll_queues;
-module_param(poll_queues, int, 0444);
+static unsigned int poll_queues;
+module_param(poll_queues, uint, 0444);
 MODULE_PARM_DESC(poll_queues,
 		 "specifies the number of queues for io_uring poll mode.");
 
@@ -7229,7 +7229,7 @@ static int leapraid_set_legacy_int(struct leapraid_adapter *adapter)
 
 static int leapraid_set_msix(struct leapraid_adapter *adapter)
 {
-	int iopoll_qcnt = 0;
+	unsigned int iopoll_qcnt = 0;
 	unsigned int i;
 	int rc, msix_cnt;
 
@@ -7268,8 +7268,9 @@ static int leapraid_set_msix(struct leapraid_adapter *adapter)
 		if (!adapter->notification_desc.blk_mq_poll_rqs)
 			return -ENOMEM;
 		adapter->adapter_attr.rq_cnt =
-			min(adapter->adapter_attr.rq_cnt + iopoll_qcnt,
-			    msix_cnt);
+			min_t(unsigned int,
+			      adapter->adapter_attr.rq_cnt + iopoll_qcnt,
+			      msix_cnt);
 	}
 
 	adapter->notification_desc.iopoll_qdex =
@@ -7324,7 +7325,7 @@ static int leapraid_set_msix(struct leapraid_adapter *adapter)
 
 static int leapraid_set_msi(struct leapraid_adapter *adapter)
 {
-	int iopoll_qcnt = 0;
+	unsigned int iopoll_qcnt = 0;
 	unsigned int i;
 	int rc, msi_cnt;
 
@@ -7365,8 +7366,9 @@ static int leapraid_set_msi(struct leapraid_adapter *adapter)
 			return -ENOMEM;
 
 		adapter->adapter_attr.rq_cnt =
-			 min(adapter->adapter_attr.rq_cnt + iopoll_qcnt,
-			     msi_cnt);
+			min_t(unsigned int,
+			      adapter->adapter_attr.rq_cnt + iopoll_qcnt,
+			      msi_cnt);
 	}
 
 	adapter->notification_desc.iopoll_qdex =
-- 
2.25.1

