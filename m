Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203126;
	b=mWplwVjkqYVVPere/KGRPIPxed+nZoyMVR/1nFpzSbV+9FDa4exJpsw+0H2vMek2aMk9
	 l4fVQIV4ajJn88MLNPsGm2oO10okLjjSjOQ0vsGj5rOnfqV3tsRKCrnC7GaWnUoeBs9Fr
	 NGL1Zj/c1zFtRCWc/V53RTR4p43ztCbIyCcpb1Pohv5PXZMZBYt3CrUmExGMVxZk9Fdj1
	 L8jyUW8LE06+xToDHAotMcY88+ckLuKRqQ2eZJEbFFQzRsITs7R3YeuLWxEFZGlRJoyxw
	 UM283Ax9dq86sU38NAOBUAJiMlZslsK8sIZtsG8e1uDWnuGnnpcX+HjF6y1HgGamF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IoManN124UVS5IooaogN+Ln/U6qAs1P8yPJ/4wRLXuc=;
	b=U4/Kzb7hvqsF1uCNtmMolD9ODtpTNzQ3IDp0sQCBXwIVTUKF435WO6WfoEAcghF0BNgh
	 5YZ16ORGH2u4HpYrLBMkBgl8n2ftWvpweW8TqeEP+hP9zNbRZA4VlZSy1lf4bya01b5yn
	 s0nTEEf6IRiQhUHbhjvUaeDy1PV9g7auHWL3mK2Qb20sBrdj3egsm2ZyBV1uqSk+f1eGk
	 Ebz653Dx5VAinZcY9y0oG09C7f1cT5FzlLXClpnk6lhiwqoGtSaeAJbBj9k8PRYqWO5YR
	 EZ4i/WY2IA624tyk1fsNq5e04PHJANMJ5k9t98w/qnkkeKFc9D/WRH/ghxyPkeDD9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZGKDNss;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A10606A32E
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A10606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZGKDNss
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7170289eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203125; x=1797807925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IoManN124UVS5IooaogN+Ln/U6qAs1P8yPJ/4wRLXuc=;
        b=UZGKDNssdeVO5CrHlGxkOKEhWCNca16S8f5emcVj5cEV+JPM6QbuKFzhXnpANoDPbO
         oPheLcBpfSQf0xyroPt2bY8/eoE3DsbFwKgYExeiMS0k31AMtbpxRZCKIefZGNaev8rn
         oOL3eczOLHG6n4SucM/yjoqhkbiOkiI0U/aDao9holnaTvMAtBr1cEdL4jrpwIyCRkAZ
         8hJ/wb060PBxFWFiXydAIxw+LEJE+FepChA2zN3we7hZ0RSbLs6j3P6AV0oEQUSgHgfA
         boaHOdNgyA4Cr0nW9U8BnrsBzVOM1KMJGbXhWSYL8xH+N4Q6+B948nSZM+YN+kgPzEHH
         jJlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203125; x=1797807925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IoManN124UVS5IooaogN+Ln/U6qAs1P8yPJ/4wRLXuc=;
        b=0yKlAMmTDhji1qjM0dm/RohbPSusze1dD5jMD+Zzcv/d52N8onLf8YWnygFfEoJOY6
         IY8otK2PWex05dgeWDFP2CJyJQMAmPT5YtQRb/A6r1JsjBr+GRrKjqWPPhgSi3vBLhsI
         aaNdSCOuIuYmfcURlnVG+mPal/XDikxBr5+3Ioc0I4AnKFXRrwugmonwx10TGvrKiLNN
         x/Iei7f+AoyyIoFq1NG/hs2gQ5g7kPNWTRb5mAuJKX+T/RVzre6Q08ju6diFv9YGwboZ
         kU6vjYjL6pSEijq7/QeQI/+vHtB9EVifG1GItm8bP+E4IRxTPPGWJqgBT7taGn8FPvXR
         RejQ==
X-Gm-Message-State: AB4q+uFdwLhwe7Ka34lRFwf42Abw05VQ3DpYLheaCnGeTkNoDzsnk6ao
	U3eU73cZUeNZwOlsMpjDTZGDFH/QyRnfLstBFmN+RGww5u7mwBiEi71viW1g+g==
X-Gm-Gg: AZFdTZckUmOOxL3clHU8YfSfb9Jf7X2FhyFW6wcg87B5WAtRQBZfmQVrTqKMlw5zKjc
	J7w/JIbtWz+1M5ctXWpdaHnmWMrSppx2d85yw1ZaqPzJdL/eWhui70LPmnxZ6tqjxcULkxJXKoQ
	Utyv+d9DlJ/ksmi/86BiHOKKV1MRVMUR8qwyaNESmB3QsEg2pwLtce6ZxgpA0KFVp9IiloZaKx9
	DKEjWrz/wSSoV9+GcCv2g4sucYkwjUhqz7mEXNQytUqexqNoNEkNjvTzjfjjAADFqzoNyLPmApN
	TqFv0ph7xhs9DDH5OLEXIEgle4r/KAm+SQgpDR5jTpigJ56IWItfD7HgL5amqsxjYs0Kq3zXY90
	mxpSwxDaugfhOM8Oxux5CDesYa7aa/4KP1YVW6CHWZoJP98i6QRI/Dw8vZE4PEsqqpzFyp/jOQo
	PPJYyH+T77c2Zntmk8907l3bwlJiHKj4SA76Y4/0gVJHIFID+Wixkr+vqf7zImNjSOjANfIW5ED
	lZ0Y4wZR5xJ5G6ywkkgILqZrcR+xsSBE4n7DqPEJwDlGJd7dyBbyLmFETFA0boonRCqFkRepGeU
	GFkJNOoggUQ8ZPZhnaesQRXdGWZZXb9LWbkpEPZymYRGk5DIfQgasCWIuXThZyND3DVsa1nIs5W
	Uc2AE1xKlT/1OAfUYWgECsrsCBWkq3Releg==
X-Received: by 2002:a05:7300:8ba9:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389fc9756d3mr5503036eec.30.1797203124590;
        Sun, 13 Dec 2026 15:05:24 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.23
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:24 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 12/16] lpfc: Strengthen non-atomic checks before decrementing nodelist refcnt
Date: Sun, 13 Dec 2026 15:30:18 -0800
Message-Id: <20261213233022.89178-13-nkirkland2304@gmail.com>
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

	Add locking to strengthen non-atomic checks before nodelist
	reference count puts in lpfc_cmpl_els_flogi and
	lpfc_sli4_seq_abort_rsp.

	Add a test for NVME transport registration before dropping
	the node in lpfc_cmpl_els_rsp.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_els.c | 24 +++++++++++++++---------
 drivers/scsi/lpfc/lpfc_sli.c | 10 +++++++---
 2 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 19e1334a3fb6..fb4c2994d2ff 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -935,11 +935,14 @@ lpfc_cmpl_els_flogi(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 		 * trigger the release of the node.  Make sure the ndlp
 		 * is marked NLP_DROPPED.
 		 */
-		if (!test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
-		    !test_bit(NLP_DROPPED, &ndlp->nlp_flag) &&
-		    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD)) {
-			set_bit(NLP_DROPPED, &ndlp->nlp_flag);
+		spin_lock_irq(&ndlp->lock);
+		if (!(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
+		    !test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
+		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag)) {
+			spin_unlock_irq(&ndlp->lock);
 			lpfc_nlp_put(ndlp);
+		} else {
+			spin_unlock_irq(&ndlp->lock);
 		}
 		goto out;
 	}
@@ -1018,11 +1021,14 @@ lpfc_cmpl_els_flogi(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 		 * registered with the SCSI transport, remove the initial
 		 * reference to trigger node release.
 		 */
-		if (!test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
-		    !test_bit(NLP_DROPPED, &ndlp->nlp_flag) &&
-		    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD)) {
-			set_bit(NLP_DROPPED, &ndlp->nlp_flag);
+		spin_lock_irq(&ndlp->lock);
+		if (!(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
+		    !test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
+		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag)) {
+			spin_unlock_irq(&ndlp->lock);
 			lpfc_nlp_put(ndlp);
+		} else {
+			spin_unlock_irq(&ndlp->lock);
 		}
 
 		lpfc_printf_vlog(vport, KERN_WARNING, LOG_ELS,
@@ -5563,7 +5569,7 @@ lpfc_cmpl_els_rsp(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 	 */
 	if (phba->sli_rev == LPFC_SLI_REV4 &&
 	    vport->port_type == LPFC_NPIV_PORT &&
-	    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD)) {
+	    !(ndlp->fc4_xpt_flags & (NVME_XPT_REGD | SCSI_XPT_REGD))) {
 		if (ndlp->nlp_state != NLP_STE_PLOGI_ISSUE &&
 		    ndlp->nlp_state != NLP_STE_REG_LOGIN_ISSUE &&
 		    ndlp->nlp_state != NLP_STE_PRLI_ISSUE) {
diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
index 715b328d3d18..39231f782d46 100644
--- a/drivers/scsi/lpfc/lpfc_sli.c
+++ b/drivers/scsi/lpfc/lpfc_sli.c
@@ -19043,6 +19043,7 @@ lpfc_sli4_seq_abort_rsp(struct lpfc_vport *vport,
 	uint32_t sid, fctl;
 	union lpfc_wqe128 *icmd;
 	int rc;
+	unsigned long flags;
 
 	if (!lpfc_is_link_up(phba))
 		return;
@@ -19171,12 +19172,15 @@ lpfc_sli4_seq_abort_rsp(struct lpfc_vport *vport,
 	/* if only usage of this nodelist is BLS response, release initial ref
 	 * to free ndlp when transmit completes
 	 */
+	spin_lock_irqsave(&ndlp->lock, flags);
 	if (ndlp->nlp_state == NLP_STE_UNUSED_NODE &&
-	    !test_bit(NLP_DROPPED, &ndlp->nlp_flag) &&
-	    !(ndlp->fc4_xpt_flags & (NVME_XPT_REGD | SCSI_XPT_REGD))) {
-		set_bit(NLP_DROPPED, &ndlp->nlp_flag);
+	    !(ndlp->fc4_xpt_flags & (NVME_XPT_REGD | SCSI_XPT_REGD)) &&
+	    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag)) {
+		spin_unlock_irqrestore(&ndlp->lock, flags);
 		lpfc_nlp_put(ndlp);
+		return;
 	}
+	spin_unlock_irqrestore(&ndlp->lock, flags);
 }
 
 /**
-- 
2.38.0

