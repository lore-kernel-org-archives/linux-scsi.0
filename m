Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203126;
	b=VG/RFU3W2gaUPqMzDsjIZUeCy1AD33N0RcvaXgjNUQR+GF1BXKErJ3FEDlmC1LiOZMI1
	 e0dqwuOnD+j4K3Uml1yRrJo/2F/JxdEoAtRUTUWMRyntjnLus1xxBtk+vla+ZjKLH6M4k
	 PfnKwJbctDIjPDA7IDWjBlh7sRI+YM3kPyyvTvtLLHvHu5kTTOUKQiWpYFjAoyZjV+r9I
	 OTJizhn73FAMc3YOwyQLF5QuCGPdPLMMezUyGQUs1omt2AgvtPi5i+/UPsXmkkWwSouNC
	 8cGRZwEDRqKVnYCTSkM3K32y/mibdVTBqlMEeFpgZjCuuS2Cae6P2d/BH0jvWmpA2Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qd3dtisUv5ONZQLXRiaFFkQtak5FXGHi4kyD2V67CY0=;
	b=ZdY8waG4djcFyp5p9R6ETNltsVeXEFjlbu57D/c6aae+P5Z642YuAsSCoJSxUizzvlKE
	 YvOabLOn+nYfV0G/MCmwf7eiW/qShvzKkiXBLEFL+1bzKaZt+MkEliOedl134KSFjy+ej
	 n4fH2OhW5+KDYTwc0JGw1EWC0f+kxAtnW4zzHuHQ65roCe6GYMU+CRFvVuwW5f/Wqmsy6
	 A0qI2cOqHk9zPzrPSfTngp45yqKqHjusc56+b3VE5ALAlLjxlSkb4Zt5xZL3CHGBX6PY6
	 ZdW2Ca2YNHZI2wEzyM5k8KXLq2SITe4bD0NyGRC6qa+nOUMTEo1KAUlKYo4h16VOt/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQu6qRAK;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFDD606A329
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFDD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQu6qRAK
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7170305eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203126; x=1797807926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qd3dtisUv5ONZQLXRiaFFkQtak5FXGHi4kyD2V67CY0=;
        b=MQu6qRAKt9O9qlvxVdBxqnaqBGxEds9HCuMh54dwwvsuy543u56xW2OFdRVRcE6HjZ
         yvxJfP0WjCc4vxPThAdF0VoFOEZ88OiisOJM/qUplqxfLYZ6r4ZkfjGKS++OqYVq+MM8
         1dVdigboqqAs3Mf3OsKIfWDQYyBcpf4UwLaDLj/5MBgnVzzMq3rbTDHNPvKMIavQSX8O
         42yEdT5nc+qAlToMxcoyI0RT9BKe5Hd8JCzxDvWT6p213AfWE3MbL19azornefHV/daK
         AnEyaHWJTWxL1BpfMZpMkU/fO2t/I6Jgp0iGHsMeQpoD5KIDLgawftquXe64EDoEx8RX
         NeEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203126; x=1797807926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qd3dtisUv5ONZQLXRiaFFkQtak5FXGHi4kyD2V67CY0=;
        b=xO9l0N5eptBImAU0ujLOApvyZe3QJBjO4ehFEp/m2xobwngS2eJ2UFdGqrDPRVfekZ
         +bAuDArm8PDssbJRDnrb3jfxDee2EPoKmlV9SgXf+dj6qsTpvUAfflj/4KvMgfoUW2qz
         wpYQlQzkLXy5olRk/xZEkosLAaxoLu0WH7xLGQgYUR6OaiZypkc8MyXApT1+unGvbP0X
         tWZDQ2EXVFjBXgHiGEz49qCW09pMZmFu9NRd0bvPgw2v312Zf6IH9DkpBMFiza5VrGRz
         pVW4vQWAZUad7jhz6vlyFduNZlle522dNCNBLxG/chtxvGbp4HXaxoz0jssr/PJ8vr+z
         tdaA==
X-Gm-Message-State: AB4q+uGqXnoOWMNPTU+hivNRGnm+dK+R0bBXtM3mrBva3O/w46YRkfFT
	JZ1m4EupZJ3CsbH74uel8hNg45DWLBjCM4kIac4rUjR9tf7owXLDEdDM9AB66A==
X-Gm-Gg: AZFdTZe9u91TxUfV3vRID6y+NLSRc37/PTEG7r7rJRPhlEjbIln9pwYSmGuxBJ6lv8L
	yXxCfmnkliUKr92vdioMyoHJjyJTl+SZee68Jczxur21QDNjheUAJifonsc9OY0o6DnUYYRMdca
	sFswQBl0p5XlDJGOANcKQDOwn2Av8xg7aZqCl5Q1/vS+A6TGU0r3HzO9JGaSanhswn3dRVKAvAJ
	ie0xJQOM7S3Rq64tKPXjVJnWKYDin/oB9Wuhc5TlvQYLzMSnFPHYODvC8a8Lx7Kv+2uoIiGZykM
	tDXE8Saqg7YS0SzK+qDF5DACNDZxhQBs5Ak10VMkDV68qG/9i3UD2yxmtRWSATI9znYsquR0AQ6
	wJSZWjxmvcqUtvTEE7D4pp0nJqtTe5LdUQ7zCLBrltYz+DbDSCkQcK6aGIkgvwrYRaWac0EMm8k
	zEexDw0L46PStup3BZaZD4ND5B0U201vyuWWlBVxppzDLFw+1KXyhBJtxQaaz1n37FVC5+qNP8r
	WTU8FBJ4F27R2nbY1p4+o1fTMl9lU1fWbgOLLSauzyUIm7nZ/rwA3y5Ut1aEfJoKyhD1ZJAWmta
	/62TinIzZNdVw1Ty7SfgYnyVLzhZwPnRI6CaFGfy+mA6Fhe0yhx3rDs788vC1F2mbNMlikEMpEA
	GOISNdZIvqqJk
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr5594521eec.25.1797203125599;
        Sun, 13 Dec 2026 15:05:25 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.24
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:25 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 13/16] lpfc: Use the fc_nodes_list_lock in nodelist lookup helpers
Date: Sun, 13 Dec 2026 15:30:19 -0800
Message-Id: <20261213233022.89178-14-nkirkland2304@gmail.com>
X-Mailer: git-send-email 2.38.0
In-Reply-To: <20261213233022.89178-1-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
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

	This patch corrects fc_nodes_list helper routines acquiring
	the wrong lock before accessing the list. It also corrects
	the watchdog routine lpfc_els_timeout_handler unnecessarily
	calling lpfc_findnode_rpi.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_els.c     | 65 +++++++++++++++++++-------------
 drivers/scsi/lpfc/lpfc_hbadisc.c | 16 ++++----
 2 files changed, 46 insertions(+), 35 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index fb4c2994d2ff..05b7e10f7454 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -9449,13 +9449,12 @@ lpfc_els_timeout_handler(struct lpfc_vport *vport)
 	struct lpfc_hba  *phba = vport->phba;
 	struct lpfc_sli_ring *pring;
 	struct lpfc_iocbq *tmp_iocb, *piocb;
-	IOCB_t *cmd = NULL;
 	struct lpfc_dmabuf *pcmd;
 	uint32_t els_command = 0;
 	uint32_t timeout;
-	uint32_t remote_ID = 0xffffffff;
 	LIST_HEAD(abort_list);
-	u32 ulp_command = 0, ulp_context = 0, did = 0, iotag = 0;
+	u32 ulp_command = 0, did = 0, iotag = 0, ndlp_did = 0;
+	struct lpfc_nodelist *ndlp;
 
 
 	timeout = (uint32_t)(phba->fc_ratov << 1);
@@ -9473,15 +9472,6 @@ lpfc_els_timeout_handler(struct lpfc_vport *vport)
 
 	list_for_each_entry_safe(piocb, tmp_iocb, &pring->txcmplq, list) {
 		ulp_command = get_job_cmnd(phba, piocb);
-		ulp_context = get_job_ulpcontext(phba, piocb);
-		did = get_job_els_rsp64_did(phba, piocb);
-
-		if (phba->sli_rev == LPFC_SLI_REV4) {
-			iotag = get_wqe_reqtag(piocb);
-		} else {
-			cmd = &piocb->iocb;
-			iotag = cmd->ulpIoTag;
-		}
 
 		if ((piocb->cmd_flag & LPFC_IO_LIBDFC) != 0 ||
 		    ulp_command == CMD_ABORT_XRI_CX ||
@@ -9492,6 +9482,7 @@ lpfc_els_timeout_handler(struct lpfc_vport *vport)
 		if (piocb->vport != vport)
 			continue;
 
+		els_command = 0;
 		pcmd = piocb->cmd_dmabuf;
 		if (pcmd)
 			els_command = *(uint32_t *) (pcmd->virt);
@@ -9509,15 +9500,6 @@ lpfc_els_timeout_handler(struct lpfc_vport *vport)
 			continue;
 		}
 
-		remote_ID = 0xffffffff;
-		if (ulp_command != CMD_GEN_REQUEST64_CR) {
-			remote_ID = did;
-		} else {
-			struct lpfc_nodelist *ndlp;
-			ndlp = __lpfc_findnode_rpi(vport, ulp_context);
-			if (ndlp)
-				remote_ID = ndlp->nlp_DID;
-		}
 		list_add_tail(&piocb->dlist, &abort_list);
 	}
 	if (phba->sli_rev == LPFC_SLI_REV4)
@@ -9525,15 +9507,46 @@ lpfc_els_timeout_handler(struct lpfc_vport *vport)
 	spin_unlock_irq(&phba->hbalock);
 
 	list_for_each_entry_safe(piocb, tmp_iocb, &abort_list, dlist) {
-		lpfc_printf_vlog(vport, KERN_ERR, LOG_TRACE_EVENT,
-			 "0127 ELS timeout Data: x%x x%x x%x "
-			 "x%x\n", els_command,
-			 remote_ID, ulp_command, iotag);
-
 		spin_lock_irq(&phba->hbalock);
+		if (phba->sli_rev == LPFC_SLI_REV4)
+			spin_lock(&pring->ring_lock);
 		list_del_init(&piocb->dlist);
+
+		/* Skip iocbs that completed after the first loop dropped
+		 * the locks.  Completion clears LPFC_IO_ON_TXCMPLQ under
+		 * ring_lock (SLI4) and the ndlp ref may already be gone.
+		 */
+		if (!(piocb->cmd_flag & LPFC_IO_ON_TXCMPLQ)) {
+			if (phba->sli_rev == LPFC_SLI_REV4)
+				spin_unlock(&pring->ring_lock);
+			spin_unlock_irq(&phba->hbalock);
+			continue;
+		}
+
+		/* Snapshot the log data while the iocb and its ndlp ref are held */
+		els_command = 0;
+		if (piocb->cmd_dmabuf)
+			els_command = *(uint32_t *)piocb->cmd_dmabuf->virt;
+		ulp_command = get_job_cmnd(phba, piocb);
+		did = 0xffffffff;
+		if (ulp_command != CMD_GEN_REQUEST64_CR)
+			did = get_job_els_rsp64_did(phba, piocb);
+		if (phba->sli_rev == LPFC_SLI_REV4)
+			iotag = get_wqe_reqtag(piocb);
+		else
+			iotag = piocb->iocb.ulpIoTag;
+		ndlp = piocb->ndlp;
+		ndlp_did = ndlp ? ndlp->nlp_DID : 0;
+
+		/* The abort takes ring_lock itself; only hbalock may be held */
+		if (phba->sli_rev == LPFC_SLI_REV4)
+			spin_unlock(&pring->ring_lock);
 		lpfc_sli_issue_abort_iotag(phba, pring, piocb, NULL);
 		spin_unlock_irq(&phba->hbalock);
+
+		lpfc_printf_vlog(vport, KERN_ERR, LOG_TRACE_EVENT,
+				 "0127 ELS timeout Data: x%x x%x x%x x%x x%x\n",
+				 els_command, did, ndlp_did, ulp_command, iotag);
 	}
 
 	/* Make sure HBA is alive */
diff --git a/drivers/scsi/lpfc/lpfc_hbadisc.c b/drivers/scsi/lpfc/lpfc_hbadisc.c
index af27b8960837..be45fa28aaad 100644
--- a/drivers/scsi/lpfc/lpfc_hbadisc.c
+++ b/drivers/scsi/lpfc/lpfc_hbadisc.c
@@ -5636,13 +5636,12 @@ __lpfc_findnode_did(struct lpfc_vport *vport, uint32_t did)
 struct lpfc_nodelist *
 lpfc_findnode_did(struct lpfc_vport *vport, uint32_t did)
 {
-	struct Scsi_Host *shost = lpfc_shost_from_vport(vport);
 	struct lpfc_nodelist *ndlp;
 	unsigned long iflags;
 
-	spin_lock_irqsave(&shost->host_lock, iflags);
+	spin_lock_irqsave(&vport->fc_nodes_list_lock, iflags);
 	ndlp = __lpfc_findnode_did(vport, did);
-	spin_unlock_irqrestore(&shost->host_lock, iflags);
+	spin_unlock_irqrestore(&vport->fc_nodes_list_lock, iflags);
 	return ndlp;
 }
 
@@ -6443,12 +6442,12 @@ __lpfc_findnode_rpi(struct lpfc_vport *vport, uint16_t rpi)
 struct lpfc_nodelist *
 lpfc_findnode_wwpn(struct lpfc_vport *vport, struct lpfc_name *wwpn)
 {
-	struct Scsi_Host *shost = lpfc_shost_from_vport(vport);
 	struct lpfc_nodelist *ndlp;
+	unsigned long iflags;
 
-	spin_lock_irq(&shost->host_lock);
+	spin_lock_irqsave(&vport->fc_nodes_list_lock, iflags);
 	ndlp = __lpfc_find_node(vport, lpfc_filter_by_wwpn, wwpn);
-	spin_unlock_irq(&shost->host_lock);
+	spin_unlock_irqrestore(&vport->fc_nodes_list_lock, iflags);
 	return ndlp;
 }
 
@@ -6460,13 +6459,12 @@ lpfc_findnode_wwpn(struct lpfc_vport *vport, struct lpfc_name *wwpn)
 struct lpfc_nodelist *
 lpfc_findnode_rpi(struct lpfc_vport *vport, uint16_t rpi)
 {
-	struct Scsi_Host *shost = lpfc_shost_from_vport(vport);
 	struct lpfc_nodelist *ndlp;
 	unsigned long flags;
 
-	spin_lock_irqsave(&shost->host_lock, flags);
+	spin_lock_irqsave(&vport->fc_nodes_list_lock, flags);
 	ndlp = __lpfc_findnode_rpi(vport, rpi);
-	spin_unlock_irqrestore(&shost->host_lock, flags);
+	spin_unlock_irqrestore(&vport->fc_nodes_list_lock, flags);
 	return ndlp;
 }
 
-- 
2.38.0

