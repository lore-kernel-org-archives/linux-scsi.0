Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915809;
	b=v5AKibiPwXIVoKDRwg4SGKxlzh+13reCD4KOuguI2Lx0QMHHHMZdozp3B4bSKTvkKioO
	 M9Uv5s0AlU5idHofQzxt4O5dfKl7aePpkxqjvBQsjGmbWdjguoeeM6uYjUVGCKZ/a1p5u
	 z4wGSOCea7PGaF6c6tXQ5dAZJngMpOLSkb0BdgOoLMsGfHQ5Sw6wLn0KJjuNoWg7alxjc
	 QrakJoHZm7HFjZV2V59DZWpMYMjUZwUjCtKtce4OOHYFtAFIC71K1Wm0vZ3AKh13z0PiJ
	 n2SyzfspY68AHQADmW4yUCmqQQB+cJIqXF2QhZEuuB8fea9IZWVDbO/0Bao6XOEzbvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=FWRGJodgv0thmK6/i3U0F3t0nD1wpSSL8Di9twuJhFI=;
	b=23WvPMRdj4vwxN98vLNn1tdZERm8hTgH6YxbMuLHllspSLbWPEI0LOcVqEcNwc7yPtZn
	 n8vH2S3SzH/CQ6rafqI4/LC+nA0BiDfxorZogIm5SceCMt6h5LOAKMwMKGAhJhFizx9zH
	 1+A/23PG9HlfOvpNLXws4DdulBZDF4Pe/zASKVrmQFDmriOurOjn/8UOQCx1ggTZ6JAo8
	 39dVwNYgOPVCpD646aWXVQSBoB4ggsqvOVNADG16tfdnWi9skdrLUQTe/Ut0yU6AeJPrB
	 WLWNfY1VBSTpkDkwiVCzt+TEBFSGGwVUXQfUw0D0HJnDWNvr/yGqaJpnPGawZd9Er9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=NiTat8XH;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C89606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=NiTat8XH
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8ewT42743382;
	Thu, 10 Dec 2026 07:16:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=F
	WRGJodgv0thmK6/i3U0F3t0nD1wpSSL8Di9twuJhFI=; b=NiTat8XHmF1gcBt/x
	Xjck/i0lQ8vh/YLeXUofxfsZaW10fcpDSBap+lQZf0tQPmiYWHNJdcbn43Edzvny
	GLwYcY4JFUvb9QM6fHE1hrOm31urPf/GjOJTiflOv0I1UR2TYV0no5ADxeOQI6xo
	5eE4xD3yVjQLc2LXUQTUzum/TRONf/ziC74av8KDADGtOoLfPBcWHTfjkdMlbPVD
	d1qcYd7BvEsgDgf4Ws0KrbqIbqaSkJXiVuNviFC7iAy+Uowfa/nbNjUIpTJ7iRoo
	OaKHvEphjvN1JSLT2jeRnaPq3pIIKYTynrJINkOn8jPkFpB1cQ281OH9QKttOaAL
	iuOJw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc1fkv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:43 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:43 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:43 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 08AB73F705B;
	Thu, 10 Dec 2026 07:16:40 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 04/12] scsi: qla2xxx: Do not requeue a linked GNL fcport
Date: Thu, 10 Dec 2026 20:45:58 +0530
Message-ID: <20261210151606.843445-5-njavali@marvell.com>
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
X-Proofpoint-ORIG-GUID: _fj9BHUvqNxPSz6MmIbn-Dvy-kCAXj2h
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1ac25c cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=kuMjtPLJxLfY7t9iPWUA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: _fj9BHUvqNxPSz6MmIbn-Dvy-kCAXj2h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX2ohTZdJ40m9J
 foeqwd9gPxQgYGjSyvqrJ7F1ZnpXQAeqyOLsByHuX0CVWroMr1gii9MC1Ctf38wyY6oUjtR8CBS
 e1pu29FpJh1gZlclap5AMANYg4G5KtXQmfhQUv1RmSq+iV1MLcxTI7ekStfkEPx/aKnqhLt0VzB
 RqyZDaxL7/Gg6kcwkEIJ1ofClooxaCraIIzZPKvCvb+3V7JjNDP1X6En/kGx/rIWABrMkdbDTwT
 w5DpBEGJPsUpBfmBJvZAw1v+E4I6meINh2A7KCt5nDDpmJ7nBShu+eYjHXIrohiAYxOezgzvof9
 4rU2//NmPuqsMWIdVXnbjpELKjQkfuKkqTqr69jrrQq2sQXzp9TNeitiFhmgJUPSk0uFVid4UQD
 Ujn/Q/u+kH9mjDDF3SDVPvDQ6I9qo60S1vqJK2smnd1yZXsWJLh/BEJPjRoAD1Ye64SH7fYCqhJ
 +9WJnq8WS1An4oyLqIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX5e2YT+4wzFiY
 I74Bjaq3k86JFZ9lJhOHHBCcTsySf4rwvXChZzgnFqC7MLSCUP+C9/U1Nie0d58IerKZGdk29+/
 9OLbWZCYkZeS+sMAIY23Ga+GFwvycRM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

FCF_ASYNC_SENT is shared with login and PRLI. Completion, ISP abort,
and session teardown clear it without unlinking fcport->gnl_entry, so
a later qla24xx_async_gnl() can list_add_tail() a node that is still
queued.

Under sess_lock, skip the add when gnl_entry is already linked. That
skip must not share goto done with the FCF_ASYNC_SENT path: done
clears FCF_ASYNC_ACTIVE and would let login race GNL completion.
Keep ACTIVE and return QLA_SUCCESS when the port is already queued.
The SENT skip still drops ACTIVE.

If qla2x00_get_sp() fails, unlink the port, clear gnl.sent, and
repost one waiter. Unlink on session free and during ISP abort
cleanup so a destroyed or reset port is not left on vha->gnl.fcports.

Cc: stable@vger.kernel.org
Fixes: aef96223c40f ("scsi: qla2xxx: Fix double addition of fcport to gnl.fcport list")
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_init.c   | 56 +++++++++++++++++++++++++++++--
 drivers/scsi/qla2xxx/qla_target.c |  2 ++
 2 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index 6bc4f415947b..a464c398ea34 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -1165,10 +1165,27 @@ int qla24xx_async_gnl(struct scsi_qla_host *vha, fc_port_t *fcport)
 	    "Async-gnlist WWPN %8phC \n", fcport->port_name);
 
 	spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
+	/*
+	 * FCF_ASYNC_SENT is shared with login and PRLI. Skipping
+	 * because SENT is set means we did not queue; drop ACTIVE.
+	 * gnl_entry already linked means the port is still on the
+	 * GNL list (SENT may have been cleared by abort/completion).
+	 * Keep ACTIVE and succeed so login cannot race GNL done.
+	 */
 	if (fcport->flags & FCF_ASYNC_SENT) {
 		spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
+		ql_dbg(ql_dbg_disc, vha, 0xffff,
+		       "Async-gnlist SENT skip WWPN %8phC flags %x\n",
+		       fcport->port_name, fcport->flags);
 		goto done;
 	}
+	if (!list_empty(&fcport->gnl_entry)) {
+		spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
+		ql_dbg(ql_dbg_disc, vha, 0xffff,
+		       "Async-gnlist already queued WWPN %8phC\n",
+		       fcport->port_name);
+		return QLA_SUCCESS;
+	}
 	fcport->flags |= FCF_ASYNC_SENT;
 	qla2x00_set_fcport_disc_state(fcport, DSC_GNL);
 	fcport->last_rscn_gen = fcport->rscn_gen;
@@ -1185,7 +1202,7 @@ int qla24xx_async_gnl(struct scsi_qla_host *vha, fc_port_t *fcport)
 	/* ref: INIT */
 	sp = qla2x00_get_sp(vha, fcport, GFP_KERNEL);
 	if (!sp)
-		goto done;
+		goto done_unlink_gnl;
 
 	sp->type = SRB_MB_IOCB;
 	sp->name = "gnlist";
@@ -1222,6 +1239,29 @@ int qla24xx_async_gnl(struct scsi_qla_host *vha, fc_port_t *fcport)
 	sp->u.iocb_cmd.u.mbx.in_mb[0] = MBS_COMMAND_ERROR;
 	qla24xx_async_gnl_sp_done(sp, QLA_COMMAND_ERROR);
 	fcport->flags &= ~(FCF_ASYNC_SENT);
+	goto done;
+
+done_unlink_gnl:
+	/*
+	 * No SRB was started, so gnl_sp_done will not drain the list.
+	 * Unlink this port, drop gnl.sent, and repost one waiter.
+	 */
+	spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
+	list_del_init(&fcport->gnl_entry);
+	fcport->flags &= ~FCF_ASYNC_SENT;
+	vha->gnl.sent = 0;
+	if (!list_empty(&vha->gnl.fcports)) {
+		fc_port_t *next, *tf;
+
+		list_for_each_entry_safe(next, tf, &vha->gnl.fcports,
+					 gnl_entry) {
+			list_del_init(&next->gnl_entry);
+			next->flags &= ~(FCF_ASYNC_SENT | FCF_ASYNC_ACTIVE);
+			if (qla24xx_post_gnl_work(vha, next) == QLA_SUCCESS)
+				break;
+		}
+	}
+	spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
 done:
 	fcport->flags &= ~(FCF_ASYNC_ACTIVE);
 	return rval;
@@ -7610,18 +7650,28 @@ qla2x00_abort_isp_cleanup(scsi_qla_host_t *vha)
 	}
 
 	/* Clear all async request states across all VPs. */
+	spin_lock_irqsave(&ha->tgt.sess_lock, flags);
 	list_for_each_entry(fcport, &vha->vp_fcports, list) {
 		fcport->flags &= ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
 		fcport->scan_state = 0;
+		list_del_init(&fcport->gnl_entry);
 	}
+	vha->gnl.sent = 0;
+	spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
 	spin_lock_irqsave(&ha->vport_slock, flags);
 	list_for_each_entry_safe(vp, tvp, &ha->vp_list, list) {
 		if (vp->vp_idx && !vp->flags.delete_progress) {
 			atomic_inc(&vp->vref_count);
 			spin_unlock_irqrestore(&ha->vport_slock, flags);
 
-			list_for_each_entry(fcport, &vp->vp_fcports, list)
-				fcport->flags &= ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
+			spin_lock_irqsave(&ha->tgt.sess_lock, flags);
+			list_for_each_entry(fcport, &vp->vp_fcports, list) {
+				fcport->flags &= ~(FCF_LOGIN_NEEDED |
+				    FCF_ASYNC_SENT);
+				list_del_init(&fcport->gnl_entry);
+			}
+			vp->gnl.sent = 0;
+			spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
 
 			spin_lock_irqsave(&ha->vport_slock, flags);
 			/* Reference held under vport_slock keeps vp valid. */
diff --git a/drivers/scsi/qla2xxx/qla_target.c b/drivers/scsi/qla2xxx/qla_target.c
index 4bdf625c3dc0..cef50d1063d2 100644
--- a/drivers/scsi/qla2xxx/qla_target.c
+++ b/drivers/scsi/qla2xxx/qla_target.c
@@ -1133,6 +1133,8 @@ void qlt_free_session_done(struct work_struct *work)
 	}
 
 	sess->explicit_logout = 0;
+	/* Drop GNL membership before the session can be freed. */
+	list_del_init(&sess->gnl_entry);
 	spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
 
 	qla2x00_dfs_remove_rport(vha, sess);
-- 
2.52.0

