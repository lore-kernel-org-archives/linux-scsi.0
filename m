Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203123;
	b=0HAMALws127pOJzAT5bj8PlQeCemSJJDE9vUDr8khkujbXLNYplrv/0/fQN+yibtqYbF
	 sxwZTA3Bipa1v8YS0ZGbKcYz+QkOLszZLASS39LKIv8UBzHqUeC1LR7ivi/Xd7FbG49Xa
	 i/AUCAygx6Hlxjzer7HmX1j6e+szkkoociXN7pObgQigQw6g0X7kMfaRq3sQzYzz/FL/F
	 e36I5SWSDEZ0nrz3sW3q/Fy8q2ZfaCfaq0zBsMNDgs4cKGZ3L+MkmO83igIEYJuu7LQaz
	 Ir9BbhvrVwQq+U8SFArRLgre+vf6qEEeEUoqoRCl0dR7tC4utGtCRmU27aNg4rBvOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d4aJuVm/vKRVO3l5X1Qz8Jd0MXqMWlUBlUDETaswWsA=;
	b=PjzSR4c8o4zVvqKOuNCj+wP31lEfuPx/Qxj9f3Khg1psyo95bmzI4fZ8M/K6J7DOfWIV
	 zkzPtn3VrrwAE30OJbO0sCByQGyAQU1FXFdg0QxOkmnSAFXfAq3EjJbZT84mByZp/toRp
	 7BLD5Dx/vFXi3efMAlDjYC1DWJWS6hd/hUAb51SLC7hoQrvuZKWeoM3CEHf56LgpLEFAE
	 VtMgKi5uEO0OqaRn9diY4VZDm5EZELrYLdO3BilO1MBHS1dS0cBVjyBVUT+5DJc9Vvjgv
	 NtZ7Kzoxg7gZKxE+WhTEFehKHIXrDSSiaA82wSJuRtlcdZ489PzQjd+7J6Sfy2qaDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBo40m6b;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897D8606A32D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBo40m6b
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso4065831eec.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203123; x=1797807923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4aJuVm/vKRVO3l5X1Qz8Jd0MXqMWlUBlUDETaswWsA=;
        b=sBo40m6bqHK607huyV+XCeHzYADkyZd+nCs9ftP3kewCTxwlwT1X+1DSbN+Exf8xMz
         FDNWrCwSJPeagopj6z2SsTPd3dM7bvfWV95ykgcEnTAfOCwQVtNk+qf01xacjPY1P/Kt
         AU3woQw4yYDjZyf+Sjf+V2SNcBtRz2n6cAR0Nno/p3Of0ESLQjO/RDkP9VvgchtEif2e
         uGmBDwW5Ou4jw4B0KQlJj+KlcWREJIUX89Lt7X9LyEmWNppqrs9pUoZ/1ZdqlovSmMoC
         dJrcgLrMCAc495Gig+BugkPB7pMBIHGI/Jss2Jsth9Lv0RbpRkHxQxJIIOXxLi0Dm+3h
         ahgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203123; x=1797807923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4aJuVm/vKRVO3l5X1Qz8Jd0MXqMWlUBlUDETaswWsA=;
        b=naPHM8eEvQ03hfszD0Pg3MS9uzqCL782Wq/GEBYEkVTNAa6thHVm5hHxuQb+C3DJTF
         Xk2yGSynRiJFv3q2I9cKAIQeH+BE+44+okWLZ6oHHEBFx3PdjOMQYQ3TZwNTnLT/3qgD
         IeTWZxBIs206Uk8JtVcX6lafKp9cCsnj2qh+mrV1/ymPOWS7pNRUirJqwnsKaX57EBGN
         ivS4kt0PkVoMWfwsrnTvp+QrAMtaZrWMMuABK8pd5fpNv02xjl/s/R3cY64AcvCqX8cu
         hXAdtZje6kRFOnIRoLjT0M3OOWmBPE1xocsuBd50a4NGeY7iqUArseP1Bu1b3vw5YyJE
         4joQ==
X-Gm-Message-State: AB4q+uFpUT6MWNpFUAMFW8zG0BBcYyX7G/MKtu3eN1OVOAyKpII4deHQ
	wy3um38jjrycyf/3J4yqET8bCoMFubrehAFBqg9L/04M38ctArc8rK9NWoISlg==
X-Gm-Gg: AZFdTZemB5Uk/6imtR6X38Bb0ktpzWOsvJ0PLp4n1P0QLqX+79hdOthpEGegl+q0TrR
	KVW6HId+hA4uQlNZ6w+c2syVIQSAddhiweMxxUtKW2cAKx7UWpQTDqQ6OyoBkcJLTiuaBLKqJom
	CMecrJf2CiaFFJBfIDXjJ5RyFWkDUkoY3lCvAFEmGYHR4+M/9v5gVM7DvX5aWWw/9lUmzQKGMEm
	6jEEAzt5psyEtLqYfuHrcaWOSMMnAWdAcw9uUsMWsbSwwyjSdZCmwqhMmxV15B6lJG/L3OYGxDu
	ThXjcKFcCkIjjG3bcIugEYzZEdDq6hty4sVmYmhUr+5SVvEe7aXYhSnuVr4CKTvMekhonVqaJbH
	76VgFkrvdys+ZpAApRufik+MeUX+Vkk0V8Nh/uqwaf9/8fLasJNfJS5scUXy0FgxCqqbvpRJ/IE
	ntpqQEjutkn/MM4SXdeovZBszc80BLS5Px9PLaboLlB2V3hc440xHtW3gashl7dNd7Cm2VQ1g5P
	z20OJCrwTBCmueCAeghjkmR2xgeIf/1RvqUpwAoGhy+1DuymfsENVMEG7VfVIhB1rvLLpr6N/Xm
	0Dxvf3cki58iwO2YEfEEyCC49FpEu9r6Fg8gk7LVs1GSEu6IMOuj+V6LhUyLP544wCrFfc0/912
	9gEPhUWLq0W+ikdmkjHVZ1MIaNac/UY+fNg==
X-Received: by 2002:a05:7300:7c17:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-389fc93a7f4mr5332523eec.20.1797203122624;
        Sun, 13 Dec 2026 15:05:22 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.21
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:22 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 10/16] lpfc: Remove VMID DALLAPP_ID command handling
Date: Sun, 13 Dec 2026 15:30:16 -0800
Message-Id: <20261213233022.89178-11-nkirkland2304@gmail.com>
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

        The DALLAPP_ID command for VMID is not used within the driver
        so the related dead code can be removed.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc.h      |  1 -
 drivers/scsi/lpfc/lpfc_ct.c   | 52 +++++++----------------------------
 drivers/scsi/lpfc/lpfc_hw.h   |  3 --
 drivers/scsi/lpfc/lpfc_init.c |  3 +-
 4 files changed, 11 insertions(+), 48 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc.h b/drivers/scsi/lpfc/lpfc.h
index b67ea1730dcf..433eb89f3a9a 100644
--- a/drivers/scsi/lpfc/lpfc.h
+++ b/drivers/scsi/lpfc/lpfc.h
@@ -605,7 +605,6 @@ enum lpfc_load_flag {
 	FC_UNLOADING,			/* HBA in process of unloading drvr */
 	FC_ALLOW_FDMI,			/* port is ready for FDMI requests */
 	FC_ALLOW_VMID,			/* Allow VMID I/Os */
-	FC_DEREGISTER_ALL_APP_ID	/* Deregister all VMIDs */
 };
 
 struct lpfc_vport {
diff --git a/drivers/scsi/lpfc/lpfc_ct.c b/drivers/scsi/lpfc/lpfc_ct.c
index e08645eba157..c4db8cb1e40b 100644
--- a/drivers/scsi/lpfc/lpfc_ct.c
+++ b/drivers/scsi/lpfc/lpfc_ct.c
@@ -3574,33 +3574,22 @@ lpfc_cmpl_ct_cmd_vmid(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 	__be16 rsp = ctrsp->CommandResponse.bits.CmdRsp;
 	struct app_id_object *app;
 	struct lpfc_nodelist *ndlp = cmdiocb->ndlp;
-	u32 cmd, hash, bucket;
-	struct lpfc_vmid *vmp, *cur;
+	u32 cmd, hash;
+	struct lpfc_vmid *vmp;
 	u8 *data = outp->virt;
-	int i;
 
 	cmd = be16_to_cpu(ctcmd->CommandResponse.bits.CmdRsp);
 
-	if (lpfc_els_chk_latt(vport) || get_job_ulpstatus(phba, rspiocb)) {
-		if (cmd != SLI_CTAS_DALLAPP_ID)
-			goto free_res;
-	}
+	if (lpfc_els_chk_latt(vport) || get_job_ulpstatus(phba, rspiocb))
+		goto free_res;
+
 	/* Check for a CT LS_RJT response */
 	if (be16_to_cpu(rsp) == SLI_CT_RESPONSE_FS_RJT) {
-		if (cmd != SLI_CTAS_DALLAPP_ID)
-			lpfc_printf_vlog(vport, KERN_DEBUG, LOG_DISCOVERY,
-					 "3306 VMID FS_RJT Data: x%x x%x x%x\n",
-					 cmd, ctrsp->ReasonCode,
-					 ctrsp->Explanation);
-		if ((cmd != SLI_CTAS_DALLAPP_ID) ||
-		    (ctrsp->ReasonCode != SLI_CT_UNABLE_TO_PERFORM_REQ) ||
-		    (ctrsp->Explanation != SLI_CT_APP_ID_NOT_AVAILABLE)) {
-			/* If DALLAPP_ID failed retry later */
-			if (cmd == SLI_CTAS_DALLAPP_ID)
-				set_bit(FC_DEREGISTER_ALL_APP_ID,
-					&vport->load_flag);
-			goto free_res;
-		}
+		lpfc_printf_vlog(vport, KERN_DEBUG, LOG_DISCOVERY,
+				 "3306 VMID FS_RJT Data: x%x x%x x%x\n",
+				 cmd, ctrsp->ReasonCode,
+				 ctrsp->Explanation);
+		goto free_res;
 	}
 
 	switch (cmd) {
@@ -3640,22 +3629,6 @@ lpfc_cmpl_ct_cmd_vmid(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 				 be32_to_cpu(app->app_id),
 				 be32_to_cpu(app->port_id));
 		break;
-	case SLI_CTAS_DALLAPP_ID:
-		lpfc_printf_vlog(vport, KERN_DEBUG, LOG_DISCOVERY,
-				 "8856 Deregistered all app ids\n");
-		read_lock(&vport->vmid_lock);
-		for (i = 0; i < phba->cfg_max_vmid; i++) {
-			vmp = &vport->vmid[i];
-			if (vmp->flag != LPFC_VMID_SLOT_FREE)
-				memset(vmp, 0, sizeof(struct lpfc_vmid));
-		}
-		read_unlock(&vport->vmid_lock);
-		/* for all elements in the hash table */
-		if (!hash_empty(vport->hash_table))
-			hash_for_each(vport->hash_table, bucket, cur, hnode)
-				hash_del(&cur->hnode);
-		set_bit(FC_ALLOW_VMID, &vport->load_flag);
-		break;
 	default:
 		lpfc_printf_vlog(vport, KERN_DEBUG, LOG_DISCOVERY,
 				 "8857 Invalid command code\n");
@@ -3774,11 +3747,6 @@ lpfc_vmid_cmd(struct lpfc_vport *vport,
 		retry = 1;
 		break;
 
-	case SLI_CTAS_DALLAPP_ID:
-		ctreq->un.PortID = cpu_to_be32(vport->fc_myDID);
-		size = DALLAPP_ID_SIZE;
-		break;
-
 	default:
 		lpfc_printf_vlog(vport, KERN_DEBUG, LOG_DISCOVERY,
 				 "7062 VMID cmdcode x%x not supported\n",
diff --git a/drivers/scsi/lpfc/lpfc_hw.h b/drivers/scsi/lpfc/lpfc_hw.h
index 6326f7353dd6..515c00ec0ffc 100644
--- a/drivers/scsi/lpfc/lpfc_hw.h
+++ b/drivers/scsi/lpfc/lpfc_hw.h
@@ -1447,8 +1447,6 @@ struct fc_qfpa_res {
 #define SLI_CTAS_RAPP_IDENT    0x0200	/* Register Application Identifier */
 #define SLI_CTAS_DAPP_IDENT    0x0300	/* Deregister Application */
 					/* Identifier */
-#define SLI_CTAS_DALLAPP_ID    0x0301	/* Deregister All Application */
-					/* Identifier */
 
 struct entity_id_object {
 	uint8_t entity_id_len;
@@ -1481,7 +1479,6 @@ struct lpfc_vmid_gallapp_ident_list {
 #define RAPP_IDENT_OFFSET  (offsetof(struct lpfc_sli_ct_request, un) + 4)
 #define DAPP_IDENT_OFFSET  (offsetof(struct lpfc_sli_ct_request, un) + 4)
 #define GALLAPPIA_ID_SIZE  (offsetof(struct lpfc_sli_ct_request, un) + 4)
-#define DALLAPP_ID_SIZE    (offsetof(struct lpfc_sli_ct_request, un) + 4)
 
 /******** FDMI ********/
 
diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
index 7352cb6e584b..12288443cef6 100644
--- a/drivers/scsi/lpfc/lpfc_init.c
+++ b/drivers/scsi/lpfc/lpfc_init.c
@@ -5182,8 +5182,7 @@ lpfc_vmid_poll(struct timer_list *t)
 	}
 
 	/* Is the vmid inactivity timer enabled */
-	if (phba->pport->vmid_inactivity_timeout ||
-	    test_bit(FC_DEREGISTER_ALL_APP_ID, &phba->pport->load_flag)) {
+	if (phba->pport->vmid_inactivity_timeout) {
 		wake_up = 1;
 		phba->pport->work_port_events |= WORKER_CHECK_INACTIVE_VMID;
 	}
-- 
2.38.0

