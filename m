Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634978;
	b=F/d6hqqyHq9vdFBjM8/1I6gNoQ+x9pGFd5WxoNH/SH1uSveGvCOB7ICPNfOKaqsiANpg
	 yeV1ZRMbNfuM3M/7STtef9VXGmwnaQXxGQmkmWeRGCvOWrjT64LQTRnX2QpgM1VYT9R+T
	 2STGksfdfvVAd2FTZgDYdyuqZp/IpT/WnvSlJegjH+5tDbwgYlFzNxJRvBQPZZUo0s3/9
	 Waj0EoZeIdh71gr5/Vvla3TIWT78J+Yae4sOAaK/qLohCqpxRI2WU7ykPqNtYizSnbn0c
	 RVk1SYPmadrIbyIohkWGn7C5lq8zon3uljQTFZrsyiWtoV2rQ/ywD3B4oeKQqm+U7fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=e5yDfikc7MEH3ZtOAj5hIOuxOy/3BgH4mw6wg8B4om8=;
	b=3ksHzol6ia41E0x6+G49G52r1vP0o6l7/Iwl9qNxztKvO4HP8k5XjZXkxQn88pElPpI7
	 tE45/dw2rY8YfxqeWnVZaE1BTT5GcMeVjVa8uQXDqGw7AODq5TopLYrx1VPsN3WImcxgd
	 tpbm76omyUzjYGQyoBAE6RDzJHvlkjrWJHhZ3EZFMEOJOZUX6EgCDqEfIgxde6Gs6+URL
	 VD1qPCk5UId//IFOu8g1uam9/Jnrmd8hnPvWoRif7DAHwFDiP2cIdFds7FZKpqqZ0+BqF
	 dxcqznsi77msl9DhHsliCrvZTdMm3MpslDfCHcf6n54FvBqpdrpzUkmINY2rD67s3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IDM3t5ou;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CE3606A322;
	Mon,  7 Dec 2026 09:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CE3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IDM3t5ou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=e5
	yDfikc7MEH3ZtOAj5hIOuxOy/3BgH4mw6wg8B4om8=; b=IDM3t5ouCNw+Fp3ZcX
	4tOUocZ8FOty7DITbLnrSgcg85r6N25In1clzNZQziNsOLKBiA/RJqym1Qf2wauG
	1WvQSFNiVa3O34SF3ODVjSmJqpU8vgCNbFX+czNyL8Zr+prOmy3RERh4e1aGodvD
	aQRlFjycnBx3A51KYjGAdaSWQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3Iis8eRZrWzMaKg--.24323S2;
	Mon, 07 Dec 2026 17:15:41 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Paul Ely <paul.ely@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4] scsi: lpfc: drop orphaned continuation IOCB in lpfc_sli_process_unsol_iocb()
Date: Mon,  7 Dec 2026 17:15:39 +0800
Message-ID: <20261207091539.56677-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206115252.49257-1-zihengw03@163.com>
References: <20261206115252.49257-1-zihengw03@163.com>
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
X-CM-TRANSID:PigvCgC3Iis8eRZrWzMaKg--.24323S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jry5ZrWfXr17CFyDAry5Arb_yoWfXFW8pF
	WfK3W5Cwn3JF4xtr4fAF4rZFn0yayrZ34jkFZrt34UuF4vyFyIqF13Jr17WFZ8JF40kFy3
	tFs29Fn8Ww47JFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jv89NUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7R7NHmsWeT4g7wAA3V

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

When !found and saveq->iocb.ulpStatus != IOSTAT_INTERMED_RSP, release the
receive buffers retrieved for saveq (and any chained HBQ entries on
saveq->list) and return 1 so the caller frees the orphaned IOCB:
- In HBQ mode, check QUE_BUFTAG_BIT on the IOCB tag words (ulpWord[3] and
  sli3Words[7]) rather than dereferencing mp->buffer_tag, so normal HBQ
  buffers are passed straight to lpfc_in_buf_free() (which validates
  phba->hbq_in_use under phba->hbalock) without racing
  lpfc_sli_hbqbuf_free_all().
- In non-HBQ mode, mark diagnostic loopback buffers posted by
  lpfcdiag_sli3_loop_post_rxbufs() with QUE_BUFTAG_BIT and zero-allocate
  normal buffers in lpfc_sli3_post_buffer().  Since non-HBQ buffers are
  already unlinked from pring->postbufq by lpfc_sli_ringpostbuf_get(),
  check mp->buffer_tag & QUE_BUFTAG_BIT to free diagnostic buffers as
  struct lpfc_dmabufext via lpfc_bsg_diag_buf_free(), and free normal
  buffers via lpfc_in_buf_free() followed by lpfc_sli3_post_buffer()
  replenishment.
When !found and ulpStatus == IOSTAT_INTERMED_RSP, queue saveq onto
iocb_continue_saveq and return 0 directly.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 9c2face68782 ("[SCSI] lpfc 8.2.4 : Fix Unsolicited Data items")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v3 -> v4:
- In HBQ mode, test QUE_BUFTAG_BIT on the IOCB tag words (ulpWord[3] and
  sli3Words[7]) instead of dereferencing mp->buffer_tag, avoiding a UAF
  race with lpfc_sli_hbqbuf_free_all() before lpfc_in_buf_free() checks
  phba->hbq_in_use under phba->hbalock.
- v3: https://lore.kernel.org/r/20261206115252.49257-1-zihengw03@163.com

v2 -> v3:
- Distinguish diagnostic loopback lpfc_dmabufext buffers (QUE_BUFTAG_BIT
  in both HBQ and non-HBQ modes, with normal non-HBQ buffers zero-
  allocated in lpfc_sli3_post_buffer()) and release them via
  lpfc_bsg_diag_buf_free() instead of lpfc_in_buf_free().
- Replenish non-HBQ ring receive buffers with lpfc_sli3_post_buffer()
  after freeing normal buffers for dropped orphans.
- v2: https://lore.kernel.org/r/20261206090313.10315-1-zihengw03@163.com

v1 -> v2:
- Drop orphaned CMD_IOCB_RCV_CONT64_CX continuation IOCBs by freeing
  their receive buffers and returning 1 instead of setting iocbq = saveq
  and dispatching them downstream as sequence-start IOCBs.
- v1: https://lore.kernel.org/r/20261205074457.84293-1-zihengw03@163.com

 drivers/scsi/lpfc/lpfc_bsg.c  | 12 ++++++
 drivers/scsi/lpfc/lpfc_crtn.h |  1 +
 drivers/scsi/lpfc/lpfc_init.c |  4 +-
 drivers/scsi/lpfc/lpfc_sli.c  | 74 ++++++++++++++++++++++++++++++++++-
 4 files changed, 88 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_bsg.c b/drivers/scsi/lpfc/lpfc_bsg.c
index 7354ae9ba..d2df43313 100644
--- a/drivers/scsi/lpfc/lpfc_bsg.c
+++ b/drivers/scsi/lpfc/lpfc_bsg.c
@@ -892,6 +892,17 @@ diag_cmd_data_free(struct lpfc_hba *phba, struct lpfc_dmabufext *mlist)
 	return 0;
 }
 
+void lpfc_bsg_diag_buf_free(struct lpfc_hba *phba, struct lpfc_dmabuf *mp)
+{
+	struct lpfc_dmabufext *ext = container_of(mp, struct lpfc_dmabufext,
+						  dma);
+
+	if (ext->dma.virt)
+		dma_free_coherent(&phba->pcidev->dev, ext->size,
+				  ext->dma.virt, ext->dma.phys);
+	kfree(ext);
+}
+
 /*
  * lpfc_bsg_ct_unsol_event - process an unsolicited CT command
  *
@@ -2950,6 +2961,7 @@ static int lpfcdiag_sli3_loop_post_rxbufs(struct lpfc_hba *phba, uint16_t rxxri,
 			cmd->unsli3.que_xri64cx_ext_words.ebde_count = 0;
 
 		} else {
+			mp[i]->buffer_tag = QUE_BUFTAG_BIT;
 			cmd->un.cont64[i].addrHigh = putPaddrHigh(mp[i]->phys);
 			cmd->un.cont64[i].addrLow = putPaddrLow(mp[i]->phys);
 			cmd->un.cont64[i].tus.f.bdeSize =
diff --git a/drivers/scsi/lpfc/lpfc_crtn.h b/drivers/scsi/lpfc/lpfc_crtn.h
index 8a5b76bde..52caf8b92 100644
--- a/drivers/scsi/lpfc/lpfc_crtn.h
+++ b/drivers/scsi/lpfc/lpfc_crtn.h
@@ -439,6 +439,7 @@ void *lpfc_nvmet_buf_alloc(struct lpfc_hba *phba, int flags,
 void lpfc_nvmet_buf_free(struct lpfc_hba *phba, void *virtp, dma_addr_t dma);
 
 void lpfc_in_buf_free(struct lpfc_hba *, struct lpfc_dmabuf *);
+void lpfc_bsg_diag_buf_free(struct lpfc_hba *phba, struct lpfc_dmabuf *mp);
 void lpfc_rq_buf_free(struct lpfc_hba *phba, struct lpfc_dmabuf *mp);
 void lpfc_setup_fdmi_mask(struct lpfc_vport *vport);
 int lpfc_link_reset(struct lpfc_vport *vport);
diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
index 6df5f4e7c..497e52e93 100644
--- a/drivers/scsi/lpfc/lpfc_init.c
+++ b/drivers/scsi/lpfc/lpfc_init.c
@@ -2828,7 +2828,7 @@ lpfc_sli3_post_buffer(struct lpfc_hba *phba, struct lpfc_sli_ring *pring, int cn
 
 		/* 2 buffers can be posted per command */
 		/* Allocate buffer to post */
-		mp1 = kmalloc_obj(struct lpfc_dmabuf);
+		mp1 = kzalloc_obj(struct lpfc_dmabuf);
 		if (mp1)
 		    mp1->virt = lpfc_mbuf_alloc(phba, MEM_PRI, &mp1->phys);
 		if (!mp1 || !mp1->virt) {
@@ -2841,7 +2841,7 @@ lpfc_sli3_post_buffer(struct lpfc_hba *phba, struct lpfc_sli_ring *pring, int cn
 		INIT_LIST_HEAD(&mp1->list);
 		/* Allocate buffer to post */
 		if (cnt > 1) {
-			mp2 = kmalloc_obj(struct lpfc_dmabuf);
+			mp2 = kzalloc_obj(struct lpfc_dmabuf);
 			if (mp2)
 				mp2->virt = lpfc_mbuf_alloc(phba, MEM_PRI,
 							    &mp2->phys);
diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
index 9173263c8..feca70ee3 100644
--- a/drivers/scsi/lpfc/lpfc_sli.c
+++ b/drivers/scsi/lpfc/lpfc_sli.c
@@ -3417,6 +3417,71 @@ lpfc_sli_prep_unsol_wqe(struct lpfc_hba *phba,
 	}
 }
 
+static int
+lpfc_sli_free_unsol_buf(struct lpfc_hba *phba, struct lpfc_dmabuf *mp,
+			bool is_diag)
+{
+	if (!mp)
+		return 0;
+
+	if (is_diag) {
+		lpfc_bsg_diag_buf_free(phba, mp);
+		return 0;
+	}
+
+	lpfc_in_buf_free(phba, mp);
+	return !(phba->sli3_options & LPFC_SLI3_HBQ_ENABLED);
+}
+
+static void
+lpfc_sli_free_unsol_iocb_hbq_bufs(struct lpfc_hba *phba,
+				  struct lpfc_iocbq *iocbq)
+{
+	if (iocbq->iocb.ulpBdeCount != 0) {
+		lpfc_sli_free_unsol_buf(phba, iocbq->cmd_dmabuf,
+					iocbq->iocb.un.ulpWord[3] &
+					QUE_BUFTAG_BIT);
+		iocbq->cmd_dmabuf = NULL;
+	}
+	if (iocbq->iocb.ulpBdeCount == 2) {
+		lpfc_sli_free_unsol_buf(phba, iocbq->bpl_dmabuf,
+					iocbq->iocb.unsli3.sli3Words[7] &
+					QUE_BUFTAG_BIT);
+		iocbq->bpl_dmabuf = NULL;
+	}
+}
+
+static void
+lpfc_sli_free_unsol_iocb_bufs(struct lpfc_hba *phba,
+			      struct lpfc_sli_ring *pring,
+			      struct lpfc_iocbq *saveq)
+{
+	struct lpfc_iocbq *iocbq;
+	int repost_cnt = 0;
+
+	if (phba->sli3_options & LPFC_SLI3_HBQ_ENABLED) {
+		lpfc_sli_free_unsol_iocb_hbq_bufs(phba, saveq);
+		list_for_each_entry(iocbq, &saveq->list, list)
+			lpfc_sli_free_unsol_iocb_hbq_bufs(phba, iocbq);
+		return;
+	}
+
+	repost_cnt += lpfc_sli_free_unsol_buf(phba, saveq->cmd_dmabuf,
+					      saveq->cmd_dmabuf &&
+					      (saveq->cmd_dmabuf->buffer_tag &
+					       QUE_BUFTAG_BIT));
+	saveq->cmd_dmabuf = NULL;
+	if (saveq->iocb.ulpBdeCount == 2) {
+		repost_cnt += lpfc_sli_free_unsol_buf(phba, saveq->bpl_dmabuf,
+						      saveq->bpl_dmabuf &&
+						      (saveq->bpl_dmabuf->buffer_tag &
+						       QUE_BUFTAG_BIT));
+		saveq->bpl_dmabuf = NULL;
+	}
+	if (repost_cnt)
+		lpfc_sli3_post_buffer(phba, pring, repost_cnt);
+}
+
 /**
  * lpfc_sli_process_unsol_iocb - Unsolicited iocb handler
  * @phba: Pointer to HBA context object.
@@ -3566,9 +3631,16 @@ lpfc_sli_process_unsol_iocb(struct lpfc_hba *phba, struct lpfc_sli_ring *pring,
 				break;
 			}
 		}
-		if (!found)
+		if (!found) {
+			if (saveq->iocb.ulpStatus != IOSTAT_INTERMED_RSP) {
+				lpfc_sli_free_unsol_iocb_bufs(phba, pring,
+							      saveq);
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

