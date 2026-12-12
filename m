Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079117;
	b=1xdTV5vBtwcbRLwlNQmDDWc4JAaZ2jBGPQKBEx6O8QcWVEjOjt9jCinp1cWEum9ZoC66
	 J31PgBgLKNPpLdDCywXtEQcXkwGQ+M4F4MH4058Tx9mpdAiaU48wByLmaCzakt8/0nU+3
	 /lEgcN/KHWoykDpfQIP/12BZlvkKn3sQ8Q3VilkSSNA24xBasePA4jQmGdPKgPr5jeIpu
	 9WDudDdCKBLifpfnDMzK5XJ4/Cyfb7Wc5VfVw0tv9D2Z1i8HdEdqex0tGNOngA+EHSJCD
	 jOrzQS+ImK2quuMyCkKRe3djR7gSjfi0KyR4w1mEgFBUcPRb3DEhLbgpRPoPaHo6rKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079117;
	h=DMARC-Filter:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=CChxXuo5zsR7ImHU6Y+7eV5K7q70NTQ3IMM1XLFtbXQ=;
	b=3jSnAMGp0oXTsnikHFJUQZ2T8RUyKFOXjMvlViTk+qtBiTjZBX+X2HToFurd+/oi9DcH
	 2gpghMd0W0VOijEtxAi6rip6d8OA+V2jmkV0iVY7VE1wI4OZRRgX8Ue4WthhpS1T7LIsj
	 QRYnNgpwhV1PGcVPj4JYW7z+rutF3eetbiMa3tSw1qnTytTBrCwuuEV7A5/+StP997iGF
	 BvlgPnD/3sGMQp59eTj3X1ZQWEJuga+wtnjqnXjAcJZCHpAY2tUPKb51VEphM+5OMIwYh
	 IM3SPjnk+baV1q2k8eY0h7fO+uqusuuL0Kis4SmzOfyMbtwlt1Uh9qQAJSmX9Rqgvmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A5Y3DdAP;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E141606A31A;
	Sat, 12 Dec 2026 12:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E141606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A5Y3DdAP
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:7168:3a4c:c0e6:a2a1])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70af54c65;
	Sat, 12 Dec 2026 20:38:29 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: Ram Vegesna <ram.vegesna@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Guanxin Li <202635561@mail.sdu.edu.cn>,
	Hannes Reinecke <hare@suse.de>,
	James Smart <jsmart2021@gmail.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: elx: efct: Fix I/O leaks on WQE and xfer_rdy allocation failures
Date: Sat, 12 Dec 2026 20:38:27 +0800
Message-ID: <20261212123827.1105396-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26a430f9c03a1kunmfadf163a11a69c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTxkdVhhDSh1LTENISkxJT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUxKTUNBSBpPGEEYSx5NQRpJGk
	pZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=A5Y3DdAPalqFLjgy3XtVR86iikszI5EbNDLFOMBPsoUn/zyYZaL3LBzCHbnJC0tmUIf0xSnaIGxK8ifapCqcXqwi3ezyqHPDmpN4OMQsxBZ878EbO7SjwUwcH7ls5AFu3c9TY894TfnCIBAw92z5sRvqZaN1LpqKdPkCSIUsxyI=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=CChxXuo5zsR7ImHU6Y+7eV5K7q70NTQ3IMM1XLFtbXQ=;
	h=date:mime-version:subject:message-id:from;

If WQE buffer allocation fails in efct_hw_setup_io(), the driver frees
the pointer array but leaks the I/O objects it points to and leaves
hw->io pointing to freed memory. If WQE allocation succeeds but
xfer_rdy allocation fails, the I/O objects, pointer array and WQE
buffer all remain allocated.

Use the existing error path to free the I/O objects and clear hw->io.
On xfer_rdy failure, first clear the DMA descriptor and free the WQE
buffer. Both allocations precede per-I/O resource initialization.

Fixes: 4df84e846624 ("scsi: elx: efct: Driver initialization routines")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
 drivers/scsi/elx/efct/efct_hw.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_hw.c b/drivers/scsi/elx/efct/efct_hw.c
index b79c6a7ea791..6062c67f2875 100644
--- a/drivers/scsi/elx/efct/efct_hw.c
+++ b/drivers/scsi/elx/efct/efct_hw.c
@@ -502,10 +502,8 @@ efct_hw_setup_io(struct efct_hw *hw)
 		/* Create WQE buffs for IO */
 		hw->wqe_buffs = kzalloc((hw->config.n_io * hw->sli.wqe_size),
 					GFP_KERNEL);
-		if (!hw->wqe_buffs) {
-			kfree(hw->io);
-			return -ENOMEM;
-		}
+		if (!hw->wqe_buffs)
+			goto error;
 
 	} else {
 		/* re-use existing IOs, including SGLs */
@@ -517,8 +515,12 @@ efct_hw_setup_io(struct efct_hw *hw)
 		dma->size = sizeof(struct fcp_txrdy) * hw->config.n_io;
 		dma->virt = dma_alloc_coherent(&efct->pci->dev,
 					       dma->size, &dma->phys, GFP_KERNEL);
-		if (!dma->virt)
-			return -ENOMEM;
+		if (!dma->virt) {
+			memset(dma, 0, sizeof(*dma));
+			kfree(hw->wqe_buffs);
+			hw->wqe_buffs = NULL;
+			goto error;
+		}
 	}
 	xfer_virt = (uintptr_t)hw->xfer_rdy.virt;
 	xfer_phys = hw->xfer_rdy.phys;
-- 
2.43.0

