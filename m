Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209443;
	b=2JjggGKXrNBysUy4/6s8AFFNvNotDhHfCKOoSl3NjOH+utdQpQueuxVwPTkeSFoz84Dw
	 gKmeSt6SJTJD4xL8MW1wjy8JoaeACSp08XjDw04ZbMyy/S6kRa4L0vw3Ub+XlzcKgZDXq
	 mA0Y2bT7RuS62aziYqHokL2wiqH9vUqGXQR9C6Vj2KrOmATTINqxdQilhUN9PN2DmC8Jw
	 luek2eWy03EL0MK9xNgRob39a/zpOb/nM9P3HrP0qzYkseWI6kd+atvWkwLZukBqcksjp
	 qhv31/RsmaeMTDh9VZzP/9j86H9n9UNsBYbvjsk4w8UppT/VFLm6FJQcuQimYJ3XQJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209443;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eUC5cUAD2UEJBBvHDj8/pRu7PqdLsQt3IpUIwX9xw5Q=;
	b=j8ECC4DR/O/xrvOvVdHOJ5va3TYW7+BK6HYsImnXHks32euC9SQnnhCs9mOBOEFvBlep
	 q6YiyJ+1xRUraAyOe7nE4BNhhlQipZ4tPSXDkS3YII7zp6Qzqb+B6Ou7XVijZVD/t9wXT
	 JNrb0q3pvIL0HXKzi67xxrgm6DX8j3XYv6uEm4f1ZEU26KO30ARxsbJRuDKp2BhykLKbx
	 GaqdaRznxzbrJq5hCrsOXb2uVvf6+CeDJ6zeshAq9A9iDgGrnMAwEcQQeWERPf+Y6ii3A
	 bfQ4UGE7+rjLgMd4MSDZpOs/astsaBj9XB9Lf22CoRqncHKFaTc65WLP5LIoTSNNXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ToLh2sAI;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C49606A339;
	Wed,  2 Dec 2026 11:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C49606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ToLh2sAI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=eU
	C5cUAD2UEJBBvHDj8/pRu7PqdLsQt3IpUIwX9xw5Q=; b=ToLh2sAII9ccqrwPPk
	YRb47lGW/PrrMoh91IU6hkRXFwMPq1fmFyQA7Lt8uFMCy2NP6Iu6JnWncNZAJ/G3
	YpuE4o5UwjsX5Yv/NJCggMAlB5Ci+HGzEKNeDqH5ltn2TNs1TglTj4Rv1kt8Tkk8
	F6FcmPg1058NGTgAZ2nwTnqP4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3nyjt+g9rXu6SLw--.30820S2;
	Wed, 02 Dec 2026 19:03:10 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Justin Tee <justin.tee@broadcom.com>,
	Paul Ely <paul.ely@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: lpfc: clear LPFC_NVME_TNOTIFY under ctxlock in release path
Date: Wed,  2 Dec 2026 19:03:09 +0800
Message-ID: <20261202110309.1641391-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3nyjt+g9rXu6SLw--.30820S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFy3GFWUWFW3Jr1xCr1kGrg_yoW5JFWkpa
	nYgFW3ursrGFWIya13AF18ur9Yvw1rtrZ0ka17t34fCF45Kay2yF4DKas0qrW5t3W0yr90
	qF17KryUGa1UZ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jMKZZUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7g6Y6GsP+u4RzgAA3-

In lpfc_nvmet_xmt_fcp_release(), when LPFC_NVME_ABORT_OP or LPFC_NVME_XBUSY
is set, lpfc_nvmet_defer_release() marks LPFC_NVME_CTX_RLS and moves ctxp
to lpfc_abts_nvmet_ctx_list before dropping ctxp->ctxlock. Once ctxlock is
released, the deferred release path can repost ctxp to the free pool for
reuse by a new NVMe-oF command (immediately in
lpfc_sli4_nvmet_xri_aborted() when LPFC_NVME_XBUSY is set and
LPFC_NVME_ABORT_OP is clear, or once the abort completion handler clears
LPFC_NVME_ABORT_OP).

Reading ctxp->oxid/ctxp->state and clearing LPFC_NVME_TNOTIFY on ctxp->flag
after spin_unlock_irqrestore(&ctxp->ctxlock, flags) therefore races with
concurrent flag updates under ctxlock and can corrupt a recycled context.

Clear LPFC_NVME_TNOTIFY and snapshot oxid and state while still holding
ctxp->ctxlock so ctxp is not touched after unlocking on the aborting path.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 79d8c4ce01b2 ("scsi: lpfc: Fix nvmet handling of received ABTS for unmapped frames")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/scsi/lpfc/lpfc_nvmet.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_nvmet.c b/drivers/scsi/lpfc/lpfc_nvmet.c
index 72f3f6f94..977b37d78 100644
--- a/drivers/scsi/lpfc/lpfc_nvmet.c
+++ b/drivers/scsi/lpfc/lpfc_nvmet.c
@@ -1195,6 +1195,7 @@ lpfc_nvmet_xmt_fcp_release(struct nvmet_fc_target_port *tgtport,
 		container_of(rsp, struct lpfc_async_xchg_ctx, hdlrctx.fcp_req);
 	struct lpfc_hba *phba = ctxp->phba;
 	unsigned long flags;
+	u16 oxid, state;
 	bool aborting = false;
 
 	spin_lock_irqsave(&ctxp->ctxlock, flags);
@@ -1215,13 +1216,15 @@ lpfc_nvmet_xmt_fcp_release(struct nvmet_fc_target_port *tgtport,
 		/* let the abort path do the real release */
 		lpfc_nvmet_defer_release(phba, ctxp);
 	}
+	ctxp->flag &= ~LPFC_NVME_TNOTIFY;
+	oxid = ctxp->oxid;
+	state = ctxp->state;
 	spin_unlock_irqrestore(&ctxp->ctxlock, flags);
 
-	lpfc_nvmeio_data(phba, "NVMET FCP FREE: xri x%x ste %d abt %d\n", ctxp->oxid,
-			 ctxp->state, aborting);
+	lpfc_nvmeio_data(phba, "NVMET FCP FREE: xri x%x ste %d abt %d\n", oxid,
+			 state, aborting);
 
 	atomic_inc(&lpfc_nvmep->xmt_fcp_release);
-	ctxp->flag &= ~LPFC_NVME_TNOTIFY;
 
 	if (aborting)
 		return;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

