Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203118;
	b=OoqQo8RLCPGHB9/GtIP4h1oZ15mJbNOKZDVZjvEbcqd42xkKylNKAW3DlCGgAZRgRZLf
	 vu769OfO8NDsh1OzrzcedjZK5nM3UV+jtjmIyoQUEuFbFY1+I6qEx/cPov0dKgP0mphJH
	 9eIwkRdLDukqRRzWPPkQ+nTHANNsU3jd7ugXQ1V4W3QaaFWGBO7ggR6IxFPgkktHdYAJQ
	 Tc8qvZGkCo7wIMnE204i3jVeyqQ4q0FWyh0Mf/AT/jJauLLww68OI4NlH1Arx6r/dZ12c
	 3fzYr7QNSu1+tY+PtThN11Mvj2MvFSP7C/WuFeyfcJK3kZi/t4/qqoy4v3O7E9PFw8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XNi1M1+iVgNVQq/hYHPKAh1CGh4uTy8aLm83SpsdPnw=;
	b=OMFP5acpMyg2bQUUP8ah02qzIBANk+cJewMb8SSJED8xu93G09ukgu4IB+0oGYobu68m
	 446Z1p8nENAaZcF3Zd8ghsqMHHdq5S1z0UQbcjqQiScQfrCVayk2FhOrCuBM2escSAkL2
	 V9Ls4BHS6VZLFxquIRt7i4JOXzEO+Cqm02Jd2fo7w2oZ8WkC7IMzF8G8Lw4DN7SmfSt5E
	 9lxK/RblVwW2RjLVXD0eJHFbXWqqdqXAvyYtLPiH71fDtpoKsb8KO05RFODyIuljtv4Qx
	 yGB923LNkkSTnaoSyTX1uIa8XnlojDR6Xp6ISxsjy9hugDitYcPH1UBMV49w1GX7hEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WwR4VSus;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6504606A33F
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6504606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WwR4VSus
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so3857833eec.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203117; x=1797807917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNi1M1+iVgNVQq/hYHPKAh1CGh4uTy8aLm83SpsdPnw=;
        b=WwR4VSustGthZJC8GZXKboE1GdFHuzVe6A8mEfOAjk78nq5rbZqoJKYErD8kTR0Rar
         g/z6aRhxLK98WaWswS9EBXhuR9uB5anGylfHHgYtIJT6oU3DdL+MtrlKRMb6o5Jvbmbf
         cmnzTMMZTd1qIuXiEMQrSJGoKMYkEJ0hot+QwlX9WIPTUqPFFgLyNMeeVcOmevjsDToL
         NOEdL6g7aYssNX6aa3scrzHPgxxS5GBvX5MBB7BKo11QQDdFuhusNNe4W9TyntDKL7rw
         uLTPc5Cbao6G+WUQX5sLTV/WJ1gh9zaGr66j8Sc9VrZk/ziPzMTpPPNSKgwREmAtdo+K
         7hxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203117; x=1797807917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XNi1M1+iVgNVQq/hYHPKAh1CGh4uTy8aLm83SpsdPnw=;
        b=M+3W7NHRs5MPj7tH4yrxai+mlZQl9JS79k6CyfohzR+bH/ycnGsBg9IlvzinQ7v/Og
         JTqjBmmkujLbSOAsU8kUQ6PUJ6SGZqVebxyIFi/uj/SGhZTN4XsbMJy+oZXCyCNycd1m
         rKHje3PDG4IUlY7ncpoPLPgD1hdz5BuwTmS6ROgQzCrS2yhPkusdKFc1MwI+6dtaFh87
         IvzgBIJdzvNRjf78c/1Zh+hKmI7tUM+vl1BzVq5R+OhSt5V4RVgRpojd0I1rgR6CmLbj
         0IiszA0BuDZcUlqaYotNyYEQlhW09WkkfeXrUpoocbzs9zM6VKMMHirXvow4Zfrjz7uJ
         DLcQ==
X-Gm-Message-State: AB4q+uE+0+C1n8Gg1sXLtEVm8X+0PJUiK6kmT2hBkV5FSeIlDZmRMSdT
	LEvP4i0tdEz4OxuuINx8RtxM9rIu/mDUEmfCaOrm4LN24d95r4YQ4Mwm653Q+w==
X-Gm-Gg: AZFdTZdDrpxikgjtTFDayEJrn6upluKoHjaOHZwF6AI7eBRyUENsP7sIKvzlyRd514U
	99KkgHA542rEKko0OLZcLGBVRqD8qloze+pyPu0NxUGVTemrnhIna1eSZj3R786DugQiDM/aSHX
	rbzYqIXwoU6KtpLkbh2m1/vjXBatKvTVm5wzmPQbYsLxOocM8Xg7HeJE1SAGrhQkwM154XfiFg/
	qpv8shmS36N+bU1oVKlxX9vfM36jvW/ySG9doXDOW3ugwGFs5v8gs4TpNxqaCwkpclmKQbPXY7u
	8s6sz+RyD+2e5hJAs+m91bP9m1WWm0clC6OMSM+D/3w17tAkh0zZH3C3u0Wn8fOMTgQaZcMEKwD
	RFvJVi6jELhjcs1qkH8W4zV1BU4stJW1B654AxnjY1cLGrUIrZucXF9tsReVJT+kldRQ4oBDfsf
	dhLYlTGEhVesJI3vuW72Yj/mo0yEzkrE1e26p8YWykVgZHhqDnsNH6OJJgXNBmie+J2rd63VU+0
	H0zQnIo08mRmUX981iSlnwedPe4If5eAsoL2brsEilqbf56YwRsFptODfwEjMhWrJ7b3cnbOtKC
	Zgo2QDkjinOGNPIshVR3JCthEh2uw2rPYzP4LY/dJHvN5K50Yj3qPN+VauI9HjDR2JM9DXuRfMA
	NOZIIRZ6+iAjPFFN/++EIVY9YUin6KrVRzg==
X-Received: by 2002:a05:7300:a284:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-389f6370562mr5826037eec.13.1797203116785;
        Sun, 13 Dec 2026 15:05:16 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.15
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:16 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 04/16] lpfc: Remove RPL ELS handling
Date: Sun, 13 Dec 2026 15:30:10 -0800
Message-Id: <20261213233022.89178-5-nkirkland2304@gmail.com>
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

	A potential malicious sender of an RPL frame that sets the
	maximum size field such that a later memcpy using that same
	maximum size field may cause a buffer overrun in
	lpfc_els_rsp_rpl_acc.

	Remove support for the obsolete Read Port List (RPL) ELS.
	Respond with LS_RJT if RPL RPL is received.

	Update Log message 0115 with "unsupported" in place of
	"unknown", and change printk severity level to KERN_NOTICE
	instead of KERN_ERR.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_els.c | 169 +----------------------------------
 1 file changed, 4 insertions(+), 165 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index e2385ccbd9d2..fe65e7322e26 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -9096,156 +9096,6 @@ lpfc_send_rrq(struct lpfc_hba *phba, struct lpfc_node_rrq *rrq)
 		return 1;
 }
 
-/**
- * lpfc_els_rsp_rpl_acc - Issue an accept rpl els command
- * @vport: pointer to a host virtual N_Port data structure.
- * @cmdsize: size of the ELS command.
- * @oldiocb: pointer to the original lpfc command iocb data structure.
- * @ndlp: pointer to a node-list data structure.
- *
- * This routine issuees an Accept (ACC) Read Port List (RPL) ELS command.
- * It is to be called by the lpfc_els_rcv_rpl() routine to accept the RPL.
- *
- * Note that the ndlp reference count will be incremented by 1 for holding the
- * ndlp and the reference to ndlp will be stored into the ndlp field of
- * the IOCB for the completion callback function to the RPL Accept Response
- * ELS command.
- *
- * Return code
- *   0 - Successfully issued ACC RPL ELS command
- *   1 - Failed to issue ACC RPL ELS command
- **/
-static int
-lpfc_els_rsp_rpl_acc(struct lpfc_vport *vport, uint16_t cmdsize,
-		     struct lpfc_iocbq *oldiocb, struct lpfc_nodelist *ndlp)
-{
-	int rc = 0;
-	struct lpfc_hba *phba = vport->phba;
-	IOCB_t *icmd;
-	union lpfc_wqe128 *wqe;
-	RPL_RSP rpl_rsp;
-	struct lpfc_iocbq *elsiocb;
-	uint8_t *pcmd;
-	u32 ulp_context;
-
-	elsiocb = lpfc_prep_els_iocb(vport, 0, cmdsize, oldiocb->retry, ndlp,
-				     ndlp->nlp_DID, ELS_CMD_ACC);
-
-	if (!elsiocb)
-		return 1;
-
-	ulp_context = get_job_ulpcontext(phba, elsiocb);
-	if (phba->sli_rev == LPFC_SLI_REV4) {
-		wqe = &elsiocb->wqe;
-		/* Xri / rx_id */
-		bf_set(wqe_ctxt_tag, &wqe->generic.wqe_com,
-		       get_job_ulpcontext(phba, oldiocb));
-		bf_set(wqe_rcvoxid, &wqe->xmit_els_rsp.wqe_com,
-		       get_job_rcvoxid(phba, oldiocb));
-	} else {
-		icmd = &elsiocb->iocb;
-		icmd->ulpContext = get_job_ulpcontext(phba, oldiocb);
-		icmd->unsli3.rcvsli3.ox_id = get_job_rcvoxid(phba, oldiocb);
-	}
-
-	pcmd = elsiocb->cmd_dmabuf->virt;
-	*((uint32_t *) (pcmd)) = ELS_CMD_ACC;
-	pcmd += sizeof(uint16_t);
-	*((uint16_t *)(pcmd)) = be16_to_cpu(cmdsize);
-	pcmd += sizeof(uint16_t);
-
-	/* Setup the RPL ACC payload */
-	rpl_rsp.listLen = be32_to_cpu(1);
-	rpl_rsp.index = 0;
-	rpl_rsp.port_num_blk.portNum = 0;
-	rpl_rsp.port_num_blk.portID = be32_to_cpu(vport->fc_myDID);
-	memcpy(&rpl_rsp.port_num_blk.portName, &vport->fc_portname,
-	    sizeof(struct lpfc_name));
-	memcpy(pcmd, &rpl_rsp, cmdsize - sizeof(uint32_t));
-	/* Xmit ELS RPL ACC response tag <ulpIoTag> */
-	lpfc_printf_vlog(vport, KERN_INFO, LOG_ELS,
-			 "0120 Xmit ELS RPL ACC response tag x%x "
-			 "xri x%x, did x%x, nlp_flag x%lx, nlp_state x%x, "
-			 "rpi x%x\n",
-			 elsiocb->iotag, ulp_context,
-			 ndlp->nlp_DID, ndlp->nlp_flag, ndlp->nlp_state,
-			 ndlp->nlp_rpi);
-	elsiocb->cmd_cmpl = lpfc_cmpl_els_rsp;
-	phba->fc_stat.elsXmitACC++;
-	elsiocb->ndlp = lpfc_nlp_get(ndlp);
-	if (!elsiocb->ndlp) {
-		lpfc_els_free_iocb(phba, elsiocb);
-		return 1;
-	}
-
-	rc = lpfc_sli_issue_iocb(phba, LPFC_ELS_RING, elsiocb, 0);
-	if (rc == IOCB_ERROR) {
-		lpfc_els_free_iocb(phba, elsiocb);
-		lpfc_nlp_put(ndlp);
-		return 1;
-	}
-
-	return 0;
-}
-
-/**
- * lpfc_els_rcv_rpl - Process an unsolicited rpl iocb
- * @vport: pointer to a host virtual N_Port data structure.
- * @cmdiocb: pointer to lpfc command iocb data structure.
- * @ndlp: pointer to a node-list data structure.
- *
- * This routine processes Read Port List (RPL) IOCB received as an ELS
- * unsolicited event. It first checks the remote port state. If the remote
- * port is not in NLP_STE_UNMAPPED_NODE and NLP_STE_MAPPED_NODE states, it
- * invokes the lpfc_els_rsp_reject() routine to send reject response.
- * Otherwise, this routine then invokes the lpfc_els_rsp_rpl_acc() routine
- * to accept the RPL.
- *
- * Return code
- *   0 - Successfully processed rpl iocb (currently always return 0)
- **/
-static int
-lpfc_els_rcv_rpl(struct lpfc_vport *vport, struct lpfc_iocbq *cmdiocb,
-		 struct lpfc_nodelist *ndlp)
-{
-	struct lpfc_dmabuf *pcmd;
-	uint32_t *lp;
-	uint32_t maxsize;
-	uint16_t cmdsize;
-	RPL *rpl;
-	struct ls_rjt stat;
-
-	if ((ndlp->nlp_state != NLP_STE_UNMAPPED_NODE) &&
-	    (ndlp->nlp_state != NLP_STE_MAPPED_NODE)) {
-		/* issue rejection response */
-		stat.un.b.lsRjtRsvd0 = 0;
-		stat.un.b.lsRjtRsnCode = LSRJT_UNABLE_TPC;
-		stat.un.b.lsRjtRsnCodeExp = LSEXP_CANT_GIVE_DATA;
-		stat.un.b.vendorUnique = 0;
-		lpfc_els_rsp_reject(vport, stat.un.lsRjtError, cmdiocb, ndlp,
-			NULL);
-		/* rejected the unsolicited RPL request and done with it */
-		return 0;
-	}
-
-	pcmd = cmdiocb->cmd_dmabuf;
-	lp = (uint32_t *) pcmd->virt;
-	rpl = (RPL *) (lp + 1);
-	maxsize = be32_to_cpu(rpl->maxsize);
-
-	/* We support only one port */
-	if ((rpl->index == 0) &&
-	    ((maxsize == 0) ||
-	     ((maxsize * sizeof(uint32_t)) >= sizeof(RPL_RSP)))) {
-		cmdsize = sizeof(uint32_t) + sizeof(RPL_RSP);
-	} else {
-		cmdsize = sizeof(uint32_t) + maxsize * sizeof(uint32_t);
-	}
-	lpfc_els_rsp_rpl_acc(vport, cmdsize, cmdiocb, ndlp);
-
-	return 0;
-}
-
 /**
  * lpfc_els_rcv_farp - Process an unsolicited farp request els command
  * @vport: pointer to a virtual N_Port data structure.
@@ -10756,17 +10606,6 @@ lpfc_els_unsol_buffer(struct lpfc_hba *phba, struct lpfc_sli_ring *pring,
 			lpfc_disc_state_machine(vport, ndlp, NULL,
 					NLP_EVT_DEVICE_RM);
 		break;
-	case ELS_CMD_RPL:
-		lpfc_debugfs_disc_trc(vport, LPFC_DISC_TRC_ELS_UNSOL,
-			"RCV RPL:         did:x%x/ste:x%x flg:x%lx",
-			did, vport->port_state, ndlp->nlp_flag);
-
-		phba->fc_stat.elsRcvRPL++;
-		lpfc_els_rcv_rpl(vport, elsiocb, ndlp);
-		if (newnode)
-			lpfc_disc_state_machine(vport, ndlp, NULL,
-					NLP_EVT_DEVICE_RM);
-		break;
 	case ELS_CMD_RNID:
 		lpfc_debugfs_disc_trc(vport, LPFC_DISC_TRC_ELS_UNSOL,
 			"RCV RNID:        did:x%x/ste:x%x flg:x%lx",
@@ -10852,10 +10691,10 @@ lpfc_els_unsol_buffer(struct lpfc_hba *phba, struct lpfc_sli_ring *pring,
 		rjt_err = LSRJT_CMD_UNSUPPORTED;
 		rjt_exp = LSEXP_NOTHING_MORE;
 
-		/* Unknown ELS command <elsCmd> received from NPORT <did> */
-		lpfc_printf_vlog(vport, KERN_ERR, LOG_ELS,
-				 "0115 Unknown ELS command x%x "
-				 "received from NPORT x%x\n", cmd, did);
+		/* Unsupported ELS command <elsCmd> received from NPORT <did> */
+		lpfc_vlog_msg(vport, KERN_NOTICE, LOG_ELS,
+			      "0115 Unsupported ELS command x%x received from "
+			      "NPORT x%x\n", cmd, did);
 		if (newnode)
 			lpfc_disc_state_machine(vport, ndlp, NULL,
 					NLP_EVT_DEVICE_RM);
-- 
2.38.0

