Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915841;
	b=JGKLCUxkcsDguvLViGUYwyyOEVu9W0PEwqRx3bzw4+pkOpbImhIjgwZQ063kLApIxZgU
	 0DVdSlA957nfNiLuEhVg9oM148PGNw2H7kfP6fiwWT2MY+zMZo1Aj3tz5a0VkzXDl2XEM
	 RVODchLcQha7+tMBtzjobsTOueNd7h5I9ce3nicSMB2Ssm3aaTcZIgkvpcsv5jNQS+XAW
	 rYKYbJqpmY5UME+5F+mtxex+nt9lLdX7EWtr+DRv72Fbravn1n/f2PXldwzwEcx0pUc+o
	 +TTr1uCuWKEee/ZhijFSzUOI2RtHqOWWoghbkgnMC6E/uXdglt6q81QC7yc5AmsrZJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915841;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=LGfDqvPWlIk7hLY4lSGMvz/1nrdz/u2HIE+BiXl3GBg=;
	b=g5+uvtOdvNcVWAWUu8QIKfvMxI1m11XUS9cDuB8NJkHLdA1yUSMOnjJQNng2pWPmv2Eb
	 B/mdp6sXLzMq3d7G6lAZvN/W+66Oq0iJj0UBmudGHkUSQ4KLLRTTYisiLK3FbCL7OyeX+
	 sfCeI2+lXNK6PkXDXzhOGxa+92inX5jB4P6xZG7unwUgoy2pUkO9tCs6iGELS5U72/CS2
	 0pIvMBgoll8ZGtB6RLojsMi3ESgQjpids5rsALqWEHgWhQoqgvMM/xWBC1oHPMinFzgAj
	 gGTgWsLLP2BGDv1URe9bhBcbYHPmbxAmlBQ+c21mqC+dr00v/2v9cBiPn80JPesjtFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GCaBbX+z;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08932606A31A;
	Thu, 10 Dec 2026 15:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08932606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GCaBbX+z
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079abda6;
	Thu, 10 Dec 2026 23:17:13 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ram.vegesna@broadcom.com
Cc: james.bottomley@hansenpartnership.com,
	mkp@kernel.org,
	hare@suse.de,
	dwagner@suse.de,
	jsmart2021@gmail.com,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: efct: Fix potential request tag pool leak during initialization
Date: Thu, 10 Dec 2026 23:17:12 +0800
Message-ID: <20261210151712.428676-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26087a9be03a1kunm2a9633e19a54b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHxlMVklCTUpJGEhKTkkZQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GCaBbX+zsz3dLVEReWaCb5wHyedlFlXi3KAMT1y/PxDvcBD5zleAfH0fSd0brSmI1AaBX6tViJOO+Mm666A4TwOqEYEUS84GfMV6YmIFoQw/CgAzYxwqW9iIDaLgfq+IFUJS38iLKc2CwAjVUVZxEHrgNsYJhs78NXwvTOQBIY0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=LGfDqvPWlIk7hLY4lSGMvz/1nrdz/u2HIE+BiXl3GBg=;
	h=date:mime-version:subject:message-id:from;

After creating the request tag pool, IO setup, IO initialization or
loop-map allocation may fail. These returns bypass the pool teardown,
and transport initialization does not call hardware teardown on them.

Release the request tag pool before returning these errors.

This issue was found by our static analysis tool under development.

Fixes: 4df84e846624 ("scsi: elx: efct: Driver initialization routines")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/scsi/elx/efct/efct_hw.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_hw.c b/drivers/scsi/elx/efct/efct_hw.c
index b79c6a7ea791..eb2fcd7ad1b1 100644
--- a/drivers/scsi/elx/efct/efct_hw.c
+++ b/drivers/scsi/elx/efct/efct_hw.c
@@ -1051,21 +1051,23 @@ efct_hw_init(struct efct_hw *hw)
 	rc = efct_hw_setup_io(hw);
 	if (rc) {
 		efc_log_err(hw->os, "IO allocation failure\n");
-		return rc;
+		goto free_reqtag_pool;
 	}
 
 	rc = efct_hw_init_io(hw);
 	if (rc) {
 		efc_log_err(hw->os, "IO initialization failure\n");
-		return rc;
+		goto free_reqtag_pool;
 	}
 
 	dma = &hw->loop_map;
 	dma->size = SLI4_MIN_LOOP_MAP_BYTES;
 	dma->virt = dma_alloc_coherent(&hw->os->pci->dev, dma->size, &dma->phys,
 				       GFP_KERNEL);
-	if (!dma->virt)
-		return -EIO;
+	if (!dma->virt) {
+		rc = -EIO;
+		goto free_reqtag_pool;
+	}
 
 	/*
 	 * Arming the EQ allows (e.g.) interrupts when CQ completions write EQ
@@ -1114,6 +1116,10 @@ efct_hw_init(struct efct_hw *hw)
 	atomic_set(&hw->send_frame_seq_id, 0);
 
 	return 0;
+
+free_reqtag_pool:
+	efct_hw_reqtag_pool_free(hw);
+	return rc;
 }
 
 int

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.43.0

