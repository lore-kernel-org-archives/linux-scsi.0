Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796547823;
	b=Q8viZnrUz6jWoXVMJBGiXiu1EeveZCKCk+H3n6m2Wys+T3Imz2HqD2GAByut4wwdHY/a
	 LCMvODfppFSAtpj5hqOJObl2so6RlyqlK9UnVWgBkacLKSdOWUkCs1vM2owybrDwHjiBX
	 oQe0w7iS5ZERCh6P0ZVIrDvjxzbgSwCL7oSwsAO71u5wG3FV5/sxIs/dL0MzgQQ2+sgoi
	 EH0qHenoPGtUN3kWSt5+8SPylSl+qTwaJ2Wg9LoZ+QVtFRPbrP2YnR/Kfjr0Wonh0V0Ma
	 aaMuSt5FYZzjhk6vBaN46v9yoCAskFTI5dbrrMei5UqhHl36RRDt+c+7QXGDJjQId+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547823;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=k7RbpFowNjFfUU5d8gBsvzAu1VDKEQ1XED9I8htqrGo=;
	b=otF1R7X2jpy382jDh8zgB81KF3QnxpI2n8th8OtgVLfOfig4gU+hkLy70584K/W+Fuy8
	 EowMAQvOQgt8Ohqt5WZ2d4+k3/YR5E8G2sXsVtj0dO1GX6XHHnc5dAehPWpxo+T6FM4Sg
	 jij5a4a3T/EUIkZ4xjHrCG3r0GNl8xDICraeFwiVHqOFrW1YJDuLu38dGbsqRhMPF3eUy
	 g+Qrk5Xqe31N5P6LL9Oepdnybe+KbD8kwxMEVl8QYtgdtm1JbMIM6Bl9gALBWFhydsv30
	 tVbgIGUn6AcqJPdeOA26VurJj4LVWZfB/jU8HUKcfj7GMHch31Ps3/Nc8OkwSX7UliQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pv0EKyGm;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117A0606A31F;
	Sun,  6 Dec 2026 09:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pv0EKyGm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=k7
	RbpFowNjFfUU5d8gBsvzAu1VDKEQ1XED9I8htqrGo=; b=Pv0EKyGmogxGCSldtH
	U2Ri3Kd2Lp5ghamqUs5FiTi/SUKmux/9VmGdqtai/kR+EXxoYfmdq3U0Vbq0SfmB
	KExKEs4YjWwQuZSaQdlyGW4T9DlbFfOt10lL+ZUVW7hOIB+6wwDJrvyj8754C1Bm
	PbIoAWgT1vsl7aUgvWcEbZ8PE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgB3fxTSJBVr1WlzJg--.40955S2;
	Sun, 06 Dec 2026 17:03:15 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Paul Ely <paul.ely@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] scsi: lpfc: drop orphaned continuation IOCB in lpfc_sli_process_unsol_iocb()
Date: Sun,  6 Dec 2026 17:03:13 +0800
Message-ID: <20261206090313.10315-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205074457.84293-1-zihengw03@163.com>
References: <20261205074457.84293-1-zihengw03@163.com>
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
X-CM-TRANSID:PSgvCgB3fxTSJBVr1WlzJg--.40955S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF4DKF1DJF4rZFyxXrW8WFg_yoW5tF15pF
	4rC345CwnrAF4ftFsIvr48Zw1ay3yfu3yj9a9Fy3yjkF1DtFWIyrW3AFnru3s8AF4rKFy3
	tFs2gFs8W34UXFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jy89NUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RRermsVJNSaNQAA3o

In lpfc_sli_process_unsol_iocb(), if list_for_each_entry() does not find
a matching XRI on pring->iocb_continue_saveq, iocbq points to a type-
confused container_of() address derived from the list head.  When
saveq->iocb.ulpStatus != IOSTAT_INTERMED_RSP, the code still executes
list_del_init(&iocbq->clist) and assigns saveq = iocbq, corrupting the
list head and dereferencing invalid memory.

Reaching the non-intermediate branch with !found only happens for an
orphaned CMD_IOCB_RCV_CONT64_CX continuation IOCB whose sequence head is
missing from pring->iocb_continue_saveq, so it should not be dispatched
downstream as a sequence-start IOCB.

When !found and saveq->iocb.ulpStatus != IOSTAT_INTERMED_RSP, free the
receive buffers retrieved for saveq (and any chained HBQ entries on
saveq->list) via lpfc_in_buf_free() and return 1 so the caller releases
the orphaned IOCB.  When !found and ulpStatus == IOSTAT_INTERMED_RSP,
queue saveq onto iocb_continue_saveq and return 0 directly.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 9c2face68782 ("[SCSI] lpfc 8.2.4 : Fix Unsolicited Data items")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Drop orphaned CMD_IOCB_RCV_CONT64_CX continuation IOCBs by freeing
  their receive buffers and returning 1 instead of setting iocbq = saveq
  and dispatching them downstream as sequence-start IOCBs (flagged in
  Sashiko v1 review).
- v1: https://lore.kernel.org/r/20261205074457.84293-1-zihengw03@163.com

 drivers/scsi/lpfc/lpfc_sli.c | 37 +++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
index 9173263c8..b22ab26e6 100644
--- a/drivers/scsi/lpfc/lpfc_sli.c
+++ b/drivers/scsi/lpfc/lpfc_sli.c
@@ -3417,6 +3417,35 @@ lpfc_sli_prep_unsol_wqe(struct lpfc_hba *phba,
 	}
 }
 
+static void
+lpfc_sli_free_unsol_iocb_bufs(struct lpfc_hba *phba, struct lpfc_iocbq *saveq)
+{
+	struct lpfc_iocbq *iocbq;
+
+	if (saveq->iocb.ulpBdeCount != 0 ||
+	    !(phba->sli3_options & LPFC_SLI3_HBQ_ENABLED)) {
+		lpfc_in_buf_free(phba, saveq->cmd_dmabuf);
+		saveq->cmd_dmabuf = NULL;
+	}
+	if (saveq->iocb.ulpBdeCount == 2) {
+		lpfc_in_buf_free(phba, saveq->bpl_dmabuf);
+		saveq->bpl_dmabuf = NULL;
+	}
+	if (!(phba->sli3_options & LPFC_SLI3_HBQ_ENABLED))
+		return;
+
+	list_for_each_entry(iocbq, &saveq->list, list) {
+		if (iocbq->iocb.ulpBdeCount != 0) {
+			lpfc_in_buf_free(phba, iocbq->cmd_dmabuf);
+			iocbq->cmd_dmabuf = NULL;
+		}
+		if (iocbq->iocb.ulpBdeCount == 2) {
+			lpfc_in_buf_free(phba, iocbq->bpl_dmabuf);
+			iocbq->bpl_dmabuf = NULL;
+		}
+	}
+}
+
 /**
  * lpfc_sli_process_unsol_iocb - Unsolicited iocb handler
  * @phba: Pointer to HBA context object.
@@ -3566,9 +3595,15 @@ lpfc_sli_process_unsol_iocb(struct lpfc_hba *phba, struct lpfc_sli_ring *pring,
 				break;
 			}
 		}
-		if (!found)
+		if (!found) {
+			if (saveq->iocb.ulpStatus != IOSTAT_INTERMED_RSP) {
+				lpfc_sli_free_unsol_iocb_bufs(phba, saveq);
+				return 1;
+			}
 			list_add_tail(&saveq->clist,
 				      &pring->iocb_continue_saveq);
+			return 0;
+		}
 
 		if (saveq->iocb.ulpStatus != IOSTAT_INTERMED_RSP) {
 			list_del_init(&iocbq->clist);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

