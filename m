Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619697;
	b=iFJaid8HH7Ub0Y90GTRDmSV5/8U7L7QdkLD9J/AXcQs2vHqR5zbkQAM6yHuzoa+hQ9aO
	 5ldJmOb/dEgDoRjNDknBXyH1DhXgrKxov22mobGw+hr1zMQ0Oe5FyG8EE4KETVWcXweEO
	 yQkT9qjrMsxe3XdEZWHd14VSUZmmv+cJGK93veDYbRrwG1IaGZdODbC6E7GfiLGx08HdH
	 mOwD1lw81s4HGiEDABl8eJvBPWcSBMgMvF8PaTs4Cl84tZ09Bux3rb+AV9pLordKpCUkg
	 IKZtgwtD5D45cIQz05Qnfhv7uYu5LI5Osq4l2kSFVNY9PYDE5ypD/DIui/o6Q5u+Mrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619697;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=+c5nFxrEVW1fRNuq3GeZktnjjnYLNN2GlPBQ8+DtgLI=;
	b=ZrHOJjkP+gp226bm7LAHIfFEFTw2pNkzLEITQfldqpaFR8qR/aMVCBSJgc8Zu2Fk5Na/
	 tMAk7AiX25BhZfD9W/sDBlA3MfthJloX5Kwl24MQluV9wE+NyiqGJrMYD7TSlV3OOEvvz
	 Z3HODnkNmNt6WLe70eNwi/XDAnse6kCIyEm/ShwEz/yE+zjxFsLC6DWKDUbLDh805+Uoc
	 gRuRsfrDbF0xUqm2I9m8k/03Jz7X/TQSua7ilCxTf0DKEH9Zg0s0PeAiHTunGCCQhHALh
	 L5pCLA2PkcLnmbd/xyqDAr7eVjuZ48XTilGGf6oiOHDwAt+itS+EEEG15JGf5sxMchA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b="lSK/VGtx";
	arc=none smtp.remote-ip=160.236.53.119
Received: from mail-m16023653119.xmail.ntesmail.com (mail-m16023653119.xmail.ntesmail.com [160.236.53.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291C4606A685;
	Wed, 30 Dec 2026 08:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291C4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=lSK/VGtx
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b8ed681;
	Wed, 30 Dec 2026 16:34:44 +0800 (GMT+08:00)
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
Subject: [PATCH 1/5] scsi: leapraid: Reject negative poll queue counts
Date: Wed, 30 Dec 2026 16:34:39 +0800
Message-Id: <20261230083443.464248-2-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230083443.464248-1-doubled@leap-io-kernel.com>
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2c6165d9903aekunm37e18f50a6773
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ05IVkhITk4YQ0lNTU5PTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=lSK/VGtx1tyeAj5WlYEN4WRU4e+RemkvH0Px8lchul3u0C5kxZ7OPOW8b4xPMS8AkrjzIKpEE2lSx99Q4Hu5GuLr99zjpQB12bWUe5bzmoIOQtTjWu1g1er4xnJOvDSwsKbCkNiFejGWzlJV+Vaec8ZqhB06v5n2BWxjpaD8Q74AqXCfutGNSRc4DFpSHvWw7nsziKQP8wt4Pmz2WOgVW7PxC0VtGJZ9ONyLCPAwQS8YL4RW20qYdnYZfw2/KT0WsqlrwjmODCpFH1gBvmRRAwEeRE0XlDnTOY1tFmmNXj4QENRT30o0Hl456b2zXTXx5Hmxr2dn1+l6UJp2g3kLVw==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=+c5nFxrEVW1fRNuq3GeZktnjjnYLNN2GlPBQ8+DtgLI=;
	h=date:mime-version:subject:message-id:from;

The poll_queues module parameter accepts negative values, which
can bypass the existing upper bound check and result in an
invalid allocation size.

Use an unsigned integer for poll_queues and the corresponding
local variables in both the MSI and MSI-X setup paths. Use
min_t() to keep the queue count comparisons type-consistent.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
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

