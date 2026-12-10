Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915824;
	b=Cv6mOyP+kHFzRxHg9z/IdWqeN9oi3106IK78LNQc9xgpGy54d9ltaq7jLZLe1OO7kMuZ
	 wahUE4uDTYanBVRbGQEh2T0wHNLPX/JsS6eK5xIOo7cStEZjkvnQRmL+4PMiwyv70os6p
	 ohsFe9zHTHZMO3J6pgORRONj2PIElscenQTnsmi1Mso4B8IQSt96wWf/QiJpqULLlARw9
	 4gz/Iyik2WZM/xnjrH7aIAichil6GorujWA6+9ydtKd+73qZ2g78AH8u7pDcobPvCo09k
	 qKSTaIyOVJv7Le3N4OjCeWDs8thSZN86Dt86RIAz5Xa7oHaxI+qBC1aIITfch8jVTCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=2G8bBHJkDj8AeT7iwBiqnFUlnjnn6+Kxh5MgrIrKmec=;
	b=R18Z99HIIUBS9SN/NfFAdslWJytI42KemqqC4PY4bNn80n03+ue4PIac0YZKVcM0TC3W
	 o62qI1y7M14l4rYGP+3NR27Lt/NflvtJdoIxxTmACytpN+laxzgzp1JouYIExAfLcZdaI
	 QZVbZONOwbC3jHrrKZzbfT91affzeOHL8jzUyhEAAAxLBEJ74CCBuU9/E38yPcGCl0TSM
	 FrYr0fmNgp+f2nK3fSkadkaj5mN4XcP5RdcThEh21lZ+TBRfPFEYgYE2KRyeKGp+jW4xd
	 RAaV3cf2yYwtgI5hxdMObZAWhu2gYZ6UmrQSv488edWxdAb5VppgylYH+1s0RRQbQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Uioerq1f;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530A6606A329
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530A6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Uioerq1f
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA981Xm4107542;
	Thu, 10 Dec 2026 07:16:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=2
	G8bBHJkDj8AeT7iwBiqnFUlnjnn6+Kxh5MgrIrKmec=; b=Uioerq1fCx071bKSL
	Q42Aq2T1/Gclx8scUiwYTRtAo6Nmg4Tovp/bRxuQyUch5gcvJd0QohLmou/Xozm9
	uPDPdG1VA1sCYJBoWqfCwhOpSKw2UMa7oNF8j+4FzSHjpQmxOdhIaobejvYjwaUc
	NKZa26xXXLRVQTLzClr4RTuBUax0O6lD3th69BoM+6gFU8Mcm+Q61IvMt92kSjoJ
	WO0TrewFP0doFZRg4IKLFCaefiEnCXDOjRsn72eneVw8QwvQvwGwMZgaxk5qe62l
	mcJdoJuhyvozRC41k39AcuiFb/XqWqnVoxObh8JoHMVDVPGd/j1H38kknNb+cOPq
	y0A0w==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jfs6c1f5s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:59 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:58 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:58 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 3110A3F705B;
	Thu, 10 Dec 2026 07:16:55 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 09/12] scsi: qla2xxx: Unlink GNL fcports on PCI error and update
Date: Thu, 10 Dec 2026 20:46:03 +0530
Message-ID: <20261210151606.843445-10-njavali@marvell.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX6dwSmwrtlQHN
 gQYefeJrZsHHAUDK7I0UaV5XeqPPToXEeUQ6EnCpp2ziW3ZrIB2PFzoD3DI3jmYxLCSpLk1DF4t
 FlPPcCJgw9yhMPs6QE8ivbTCA5Jhrdc=
X-Authority-Analysis: v=2.4 cv=WdOZ+EhX c=1 sm=1 tr=0 ts=6b1ac26b cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=VXKWesJoBr-vDwaRR98A:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: OXT8djAJYKcpLZ8_a5_ZKzFhJWLZW0NP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX4ERFwRfCjQZf
 ecAfvvMX2os1mmAGaaDzQTaJ37f46EX/49IvQrM3f/1jXFcBftFZ/ZXtxw+FBw+E31VyvupEdUd
 UviNXlDicoXOvEBVdjLA/7TAoA5ZfCvSu9jlxmwYvcQ11cL+2neeMo4JE86qhC/S9+iFK7Eim5U
 NXpC3ceIMGm9L4PG9dsDhkD6cyN/Pd6YuU68K5cssV79zrwVvJTVR4FdIYeh3hYjen6KuocAyUb
 B8xVsFrvc1e8HD+/GYuSFWVgNwh4M38lOdBghPLCecblJk2xiA+uSN7GqtLFi7kgnaU+ZDx1cHh
 gefZV2CilBGZCN1+2lmLa3lDEiUfNZlbRomYDMzpTn07vnJKQRpgcFCSPPJtVkwpT23mUKPKHQc
 d1XX38IsLvR1QUosDb2f8QSiqBOuX/Kuw+IRNzk9S1e/iML4HuvLBZWDEAQeSkW3QLDc51QloyE
 ZBufS+Yp4F9L/3OU0gg==
X-Proofpoint-ORIG-GUID: OXT8djAJYKcpLZ8_a5_ZKzFhJWLZW0NP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Paths that clear FCF_ASYNC_SENT without dropping gnl_entry leave
stale queue membership or FCF_ASYNC_ACTIVE after a slot reset or
rport update. qla_pci_error_cleanup() did not mirror
qla2x00_abort_isp_cleanup(). qla2x00_update_fcport() did not unlink
or clear async active.

Match abort_isp_cleanup() in qla_pci_error_cleanup(). In
qla2x00_update_fcport(), unlink gnl_entry under sess_lock and
clear FCF_ASYNC_ACTIVE.

Fixes: 81baae0c71b2 ("scsi: qla2xxx: Do not requeue a linked GNL fcport")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_init.c |  7 ++++++-
 drivers/scsi/qla2xxx/qla_os.c   | 20 +++++++++++++++++---
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index cbe0bf671966..ee7fa5ef6126 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -6348,7 +6348,12 @@ qla2x00_update_fcport(scsi_qla_host_t *vha, fc_port_t *fcport)
 
 	qla2x00_set_fcport_disc_state(fcport, DSC_UPD_FCPORT);
 	fcport->login_retry = vha->hw->login_retry_count;
-	fcport->flags &= ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
+
+	spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
+	list_del_init(&fcport->gnl_entry);
+	fcport->flags &= ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT |
+	    FCF_ASYNC_ACTIVE);
+	spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
 
 	spin_lock_irqsave(&vha->work_lock, flags);
 	fcport->deleted = 0;
diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3087f4412ce7..64a6f7f38322 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -8029,16 +8029,30 @@ static void qla_pci_error_cleanup(scsi_qla_host_t *vha)
 	spin_unlock_irqrestore(&ha->vport_slock, flags);
 
 	/* Clear all async request states across all VPs. */
-	list_for_each_entry(fcport, &vha->vp_fcports, list)
+	spin_lock_irqsave(&ha->tgt.sess_lock, flags);
+	list_for_each_entry(fcport, &vha->vp_fcports, list) {
 		fcport->flags &= ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
+		fcport->scan_state = 0;
+		list_del_init(&fcport->gnl_entry);
+	}
+	vha->gnl.sent = 0;
+	spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
 
 	spin_lock_irqsave(&ha->vport_slock, flags);
 	list_for_each_entry_safe(vp, tvp, &ha->vp_list, list) {
 		if (vp->vp_idx && !vp->flags.delete_progress) {
 			atomic_inc(&vp->vref_count);
 			spin_unlock_irqrestore(&ha->vport_slock, flags);
-			list_for_each_entry(fcport, &vp->vp_fcports, list)
-				fcport->flags &= ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
+
+			spin_lock_irqsave(&ha->tgt.sess_lock, flags);
+			list_for_each_entry(fcport, &vp->vp_fcports, list) {
+				fcport->flags &= ~(FCF_LOGIN_NEEDED |
+				    FCF_ASYNC_SENT);
+				list_del_init(&fcport->gnl_entry);
+			}
+			vp->gnl.sent = 0;
+			spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
+
 			spin_lock_irqsave(&ha->vport_slock, flags);
 			/*
 			 * Read the list while vref is still held.
-- 
2.52.0

