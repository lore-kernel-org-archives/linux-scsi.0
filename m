Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299441;
	b=vZ+q443SiK8ywGaS/OHLd0GP3izzni/t9KlbDtE2U/cISdWgfJm1u3SIRU4lQy6ZHRGk
	 Ym2kr9lHX/F9iBSJuMdPIX0Ade0kVkqh2WBbw9ORHruLST7U0XVeNW6xG+ZghOB5PKxDp
	 fXaTfycvERQkTK/Pt5tw6VCcmghSujie2vEHdoLAQ/g0e0tV0hky2DEuUK7bvuCqObYHW
	 XZjgAp4LbKZc2mn7z61nV4LCiVyMLCnd0zKOv3eorNX1Lh0nDDoAiFUZwvtwievmRibjP
	 8oeVVAA1u3ouSPb3xFf9Va3KuxQkKa4VlAV5hLsoXT86nevOxNEAk5f8HsHiDynz61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299441;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=S4cdGHqr/6tFxwOfHNXiWoSxv/+OSKbCdK2dGoDE+wY=;
	b=ap1/RzWhy0n2x3y1318cX7eo5G/ap+bKZZzlKpVGx+zhHDAhMKNbi5gnzA1ULcKjwuQK
	 ieOBHbv3rQ/eLhg8CMegIPPoax9jA7d1g+K2wqNAVC4NZZSYMuygEXtbIaTP4A+/QvVrr
	 FcrrgzTuu6DXv7o3X0LWF0dAte2bPtKzDQmFTePpftCpXXWzzvnhITFDfVLsNDdj2ZeCk
	 sPxNXSK3z2E0NcwoI6m7oxbBUlRai8jrfq4YRbBivPxyrTTxauId5vXCaKPUC422TXfiJ
	 1pyxq6fgNRtxuRKVnloOsC8vDaGy+xEEBdlBNiP7ayzWIWGSWHk94Nzs6k4mDzrBUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eGEc5Xbu;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8891A606A32C;
	Thu,  3 Dec 2026 12:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8891A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eGEc5Xbu
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fbe4236;
	Thu, 3 Dec 2026 20:03:55 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ram.vegesna@broadcom.com,
	james.bottomley@hansenpartnership.com,
	mkp@kernel.org
Cc: dwagner@suse.de,
	jsmart2021@gmail.com,
	hare@suse.de,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: efct: Fix potential statistics timer use-after-free
Date: Thu,  3 Dec 2026 20:03:55 +0800
Message-ID: <20261203120355.2320120-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23bca2f8703a1kunm950c395e5cfd0b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSh5OVkNNGhlNHR9JSU8aTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eGEc5Xbu0Lud468CsAc5ZtqJade8d5ZNw5qfshueMD1XcxI93LQ0pJEk1nl9Z43dRKiH8zgF7fq5zFZ1jJDHABHTBVFYIJIT+q0B4GlhiyHEq4+BWuImQy4CkzbhBPI/63aT8OGGJrWz1+m3sMxl7b6EUQQQ7hoAG8w7ovt9zsw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=S4cdGHqr/6tFxwOfHNXiWoSxv/+OSKbCdK2dGoDE+wY=;
	h=date:mime-version:subject:message-id:from;

The statistics timer can be running when efct_xport_detach() checks
timer_pending(). Its callback can then access or rearm the timer after
the transport is freed.

Shut down the timer synchronously before tearing down the hardware.
Initialize it once during transport initialization so the callback cannot
undo the shutdown by reinitializing it.

Fixes: ab332fcbcd81 ("scsi: elx: efct: Transport and hardware teardown routines")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/scsi/elx/efct/efct_xport.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_xport.c b/drivers/scsi/elx/efct/efct_xport.c
index 9dcaef6fc188..d89001db007d 100644
--- a/drivers/scsi/elx/efct/efct_xport.c
+++ b/drivers/scsi/elx/efct/efct_xport.c
@@ -204,8 +204,6 @@ efct_xport_config_stats_timer(struct efct *efct)
 	efct_hw_get_host_stats(&efct->hw, 0, efct_xport_async_host_stats_cb,
 			       &xport->fc_xport_stats);
 
-	timer_setup(&xport->stats_timer,
-		    &efct_xport_stats_timer_cb, 0);
 	mod_timer(&xport->stats_timer,
 		  jiffies + msecs_to_jiffies(timeout));
 }
@@ -245,6 +243,7 @@ efct_xport_initialize(struct efct_xport *xport)
 	}
 
 	/* Get FC link and host statistics perodically*/
+	timer_setup(&xport->stats_timer, efct_xport_stats_timer_cb, 0);
 	efct_xport_config_stats_timer(efct);
 
 	efct_xport_init_debugfs(efct);
@@ -507,8 +506,7 @@ efct_xport_detach(struct efct_xport *xport)
 	efct_scsi_del_device(efct);
 
 	/*Shutdown FC Statistics timer*/
-	if (timer_pending(&xport->stats_timer))
-		timer_delete(&xport->stats_timer);
+	timer_shutdown_sync(&xport->stats_timer);
 
 	efct_hw_teardown(&efct->hw);
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

