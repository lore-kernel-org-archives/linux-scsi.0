Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915828;
	b=XxeoLMFyl//TgEdjre2ag6p4tdwTLRnEVfrFM32pteW9mZaCTjq8BBsPZsz+w3uYXFqF
	 FqzNCr6aOM1YfZztqkchoy88iEqLLA4UeOGXrn5PXrJS0wo7Um1Erkj0/iD1UConWwVIl
	 ntUU2X8h4ILkXxG8WBqPsf2EWcXQ4o4iSUCpIniVq787W0Qk0ichz0g3JMhsa6e6WcTed
	 CpGNjDMSsoKt+ZDsST9oF1vGAPNZn9YnHJFCNgDDlIMDUFMYPQB0zbnWnMv1o9UOVlBIK
	 r0txv3wSz1Ms4ScaJ4aq+tvgZHIobzK4TJYTMC2DszsGnfiG7qMm7VmqEwvpYT9Sh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=G4yMg5TNlLM65979wL4FM8Ew1driVaEsTV0L8S0Z5sA=;
	b=Wr2yvJQiP+ZH3DooRZR9eCfqD02dIqwoIw+Hf4NL7zcIkF6QUIACxnOkfiTtM/GXG/Rs
	 sdtbVuTNgRnuLC+At1NolMr3ok3hVRTJinxO7P4ii3VJUXHfrSMldJGKCfDmH5I3aLRv1
	 Krkmfj2jHYZwTKLdYpllxwpOBCx4qvJixSgAvyjjtJSOZu5zs4Iodo8NF3RJXwiTv8GgY
	 mN/V0NPmI3GzAb/Gghn0FHJzo169TFOlmY6T9Uo684P6T68bLyEgtV5bq3BleeedkRMWG
	 2KtIWebZKScANZVFWkARXBaZns6i74E+Unpf0YhtouaU+nrWEzszdxdsPDXIIR1eotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=cHXyGgjD;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24500606A327
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24500606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=cHXyGgjD
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8kRYK3580165;
	Thu, 10 Dec 2026 07:17:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=G
	4yMg5TNlLM65979wL4FM8Ew1driVaEsTV0L8S0Z5sA=; b=cHXyGgjD9d50XF9Me
	vLRqgrMDZJr1fFM16cmVuEOWhfmjqWPzeW3AlDyM0IZEgotDif5OQj3XNBpAmgF5
	TdQScj4TLntJBJiOaBLKfOJATCKXfckl7QJvPVHKvfmp96i7nDlFcq3LHlZaZgsQ
	T7C3srrlOQtrdKr7W6Ty4V3b3bPIQJt8I2FdYrClGCufnEDNn+c86RwLt0gILFCj
	MEGtzRZl6QEmBKbJR0B5sRcCA0Qw3DnyotN37UXQjYHp8fy6D97AAxZ+Rii2xZ0P
	m6BCN2Kc0ra76U7lMoUNFVCvFt/1Gqi09UmxuPMeZUGLuG1fjN8zYHy7CRKjapb9
	cZpAQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrujhess-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:17:02 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:17:01 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:17:01 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 385D83F705B;
	Thu, 10 Dec 2026 07:16:58 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 10/12] scsi: qla2xxx: Free fabric scan SRB if defer unmap fails
Date: Thu, 10 Dec 2026 20:46:04 +0530
Message-ID: <20261210151606.843445-11-njavali@marvell.com>
X-Mailer: git-send-email 2.23.1
In-Reply-To: <20261210151606.843445-1-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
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
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX0i3OGen4ViGg
 iH3YMceBTeaCHt/XDCSdg78WcNP6sYcQneTAHnE7KMpgqwvijwpNmQ3GJ+sE0lpduFgqYMZGtGB
 iEpqvalqzt+hdQoSrTYnIzg8ZBbURCDCBz5MWup4npb8XRWE/T4HldCYQWJuP0eR2WKLwBgviAc
 jDQ/tdz95kDSeT/KNsWhARXzQw51ibyRF5N+qRl15caPNA7Swl4wbFQI0jumDBnnojYEHUUHTCf
 WftZhDGJvp8Cao7MoUuOieMNXKzV7sw5Dp9IRy/d2bNq+z9cx1KpJRDBFcd7c2O2/dDcOg71Wpq
 aLr+1nLs1PTJ1Ns3CBTbHV1PNanq2Nyev7DCQ52qpbsvklJf6k0hfoc2xJAiCPHo0S5OBlgdp5c
 aaXimc1zbnsTodZDQeCt1oz84OSduPGrHt0PY1jBnyd6SAnMXG1yBgh0QeXU8ns/qv1d7c5bEE2
 +TUW2NgxwkCJ4CGBg+g==
X-Proofpoint-ORIG-GUID: ruFE6PpcFKUBoyG8qKYhGPOoGvmQNWDS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX5GIWyW/7a4i5
 K8pua3kgunzzu6Lat5NpK92hVBeuS7LIqVO4tyJ4U8bSpKnAezw7ezDBvb/xBVy7hyiMzg3tRxS
 4W+kmZMOzGflJXbefHxwwq2WFhYJ8SM=
X-Authority-Analysis: v=2.4 cv=Y+RtIReN c=1 sm=1 tr=0 ts=6b1ac26e cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=9WYwW_T9vs4QStdhaTsA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: ruFE6PpcFKUBoyG8qKYhGPOoGvmQNWDS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

qla2x00_defer_sp_unmap() can still fail when the unmap work event
cannot be allocated in hard IRQ. Mirror qla2x00_async_sns_sp_done()
and drop CT DMA plus the SRB kref in that fallback. dma_free_coherent()
is not IRQ-safe on all platforms; log when this last-resort path
runs so a leak-avoiding free is not silent.

Cc: stable@vger.kernel.org
Fixes: 3867c4e39203 ("scsi: qla2xxx: Unmap scan SRBs when alloc_work refuses")
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_gs.c | 59 ++++++++++++++++++++---------------
 1 file changed, 34 insertions(+), 25 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_gs.c b/drivers/scsi/qla2xxx/qla_gs.c
index 4616d84d849d..e9f3aeb9a23e 100644
--- a/drivers/scsi/qla2xxx/qla_gs.c
+++ b/drivers/scsi/qla2xxx/qla_gs.c
@@ -535,6 +535,37 @@ qla2x00_gnn_id(scsi_qla_host_t *vha, sw_info_t *list)
 	return (rval);
 }
 
+/* IRQ context: last resort when defer/alloc_work cannot run */
+static void qla2x00_irq_free_ct_sp(scsi_qla_host_t *vha, srb_t *sp)
+{
+	/*
+	 * Last resort from scan/SNS completion IRQ after
+	 * qla2x00_defer_sp_unmap() could not queue process-context
+	 * unmap. dma_free_coherent() is not IRQ-safe on all
+	 * platforms; prefer the unmap workqueue.
+	 */
+	ql_log(ql_log_warn, vha, 0xffff,
+	       "%s: IRQ CT DMA free for %s\n", __func__, sp->name);
+	if (sp->u.iocb_cmd.u.ctarg.req) {
+		dma_free_coherent(&vha->hw->pdev->dev,
+		    sp->u.iocb_cmd.u.ctarg.req_allocated_size,
+		    sp->u.iocb_cmd.u.ctarg.req,
+		    sp->u.iocb_cmd.u.ctarg.req_dma);
+		sp->u.iocb_cmd.u.ctarg.req = NULL;
+	}
+
+	if (sp->u.iocb_cmd.u.ctarg.rsp) {
+		dma_free_coherent(&vha->hw->pdev->dev,
+		    sp->u.iocb_cmd.u.ctarg.rsp_allocated_size,
+		    sp->u.iocb_cmd.u.ctarg.rsp,
+		    sp->u.iocb_cmd.u.ctarg.rsp_dma);
+		sp->u.iocb_cmd.u.ctarg.rsp = NULL;
+	}
+
+	/* ref: INIT */
+	kref_put(&sp->cmd_kref, qla2x00_sp_release);
+}
+
 static void qla2x00_async_sns_sp_done(srb_t *sp, int rc)
 {
 	struct scsi_qla_host *vha = sp->vha;
@@ -573,25 +604,7 @@ static void qla2x00_async_sns_sp_done(srb_t *sp, int rc)
 	e = qla2x00_alloc_work(vha, QLA_EVT_UNMAP);
 err2:
 	if (!e) {
-		/* please ignore kernel warning. otherwise, we have mem leak. */
-		if (sp->u.iocb_cmd.u.ctarg.req) {
-			dma_free_coherent(&vha->hw->pdev->dev,
-			    sp->u.iocb_cmd.u.ctarg.req_allocated_size,
-			    sp->u.iocb_cmd.u.ctarg.req,
-			    sp->u.iocb_cmd.u.ctarg.req_dma);
-			sp->u.iocb_cmd.u.ctarg.req = NULL;
-		}
-
-		if (sp->u.iocb_cmd.u.ctarg.rsp) {
-			dma_free_coherent(&vha->hw->pdev->dev,
-			    sp->u.iocb_cmd.u.ctarg.rsp_allocated_size,
-			    sp->u.iocb_cmd.u.ctarg.rsp,
-			    sp->u.iocb_cmd.u.ctarg.rsp_dma);
-			sp->u.iocb_cmd.u.ctarg.rsp = NULL;
-		}
-
-		/* ref: INIT */
-		kref_put(&sp->cmd_kref, qla2x00_sp_release);
+		qla2x00_irq_free_ct_sp(vha, sp);
 		return;
 	}
 
@@ -3551,9 +3564,7 @@ static void qla_async_scan_sp_done(srb_t *sp, int res)
 			 * workqueue that still runs during teardown.
 			 */
 			if (qla2x00_defer_sp_unmap(vha, sp))
-				ql_log(ql_log_warn, vha, 0x2029,
-				       "%s: Failed to schedule sp_unmap, sp leaked\n",
-				       name);
+				qla2x00_irq_free_ct_sp(vha, sp);
 
 			spin_lock_irqsave(&vha->work_lock, flags);
 			vha->scan.scan_flags &= ~SF_SCANNING;
@@ -3608,9 +3619,7 @@ static void qla_async_scan_sp_done(srb_t *sp, int res)
 		 * that still runs during teardown.
 		 */
 		if (qla2x00_defer_sp_unmap(vha, sp))
-			ql_log(ql_log_warn, vha, 0x202a,
-			       "%s: Failed to schedule sp_unmap, sp leaked\n",
-			       __func__);
+			qla2x00_irq_free_ct_sp(vha, sp);
 		spin_lock_irqsave(&vha->work_lock, flags);
 		vha->scan.scan_flags &= ~SF_SCANNING;
 		spin_unlock_irqrestore(&vha->work_lock, flags);
-- 
2.52.0

