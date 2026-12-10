Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915819;
	b=Os4OV9nMeuYYtnOCfMzdiLBL4wMm2aaPTVEKaosl5+atW0Bk2Zti93giJqiStLOvb6/s
	 bgbNS0CaWF/iZGjvj860Yffj+oBCkDwxFrVn7pZF7v18O27qJnb7bUZxsLeoU8cFkmhtq
	 En0m2NXdRorjKTDWcgLFA7GibAomOhi5UO1TBpNnG2KnqCc0XfftqZ0ItaPdP3iEOuxuS
	 RqmYBYPOOMzLFe83dLgX07Cp5si2qMngyEQ2IMvsNDAdk+mVmkTQ+H7yO5npU1fWZjULt
	 Tifv4gd0wAyQbbQPu/iLEW2so8e74Rv7vG9XeTu7h16vcrxa5fewZY5CiVcFf5ul8vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=ioHkB47ayRQXS5KO1PPtXBkf4kPb5h/ccPQpHZUszAE=;
	b=C5ebXItfJoLkrK29uF+t99gjDEm6B+zASfLrP+ilEyDB0+ZkECz+Jpv/NndJFoLO5kvF
	 UBd6wLDYAJr5ArHIlFYPLVem5QNKE3paNupHpPccGpyLP9HQTEGbXewp6WLwWMkA2+Vfe
	 Cz/2KcDgNXqiSuUdg5OeD9eYaAXr7C+u+8ZIERN0L6ywXFa/gT/vyW3GjQYN83gF44mmO
	 oHQgn5SQvQvhugUQ9OGUc8/hYWnz71/FPwFomqPbWZ1SMR9lPgjwUxBvAF5sp0X15nOyS
	 Fk1T7nIp1bg15nQJswtGcOO9v2oMGe646lI9abj9JvGBN/HRLvqlzQdJpGr5cqOk8KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=F7c7NsrD;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED75606A32F
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED75606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=F7c7NsrD
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAFh8l009346;
	Thu, 10 Dec 2026 07:16:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=i
	oHkB47ayRQXS5KO1PPtXBkf4kPb5h/ccPQpHZUszAE=; b=F7c7NsrDXXwoBuhgL
	twao89Rqz32CGA61YBn9JSU/beSy25I6Yt/SHaM6uJbbN7EUl3WdzL13q4mB3bob
	+ZIDQnhGejpa7IcPu6yz1abAFkeaqB51if2gmGcuNWpDvGhH7SNj1j0eXjNUwcLm
	OyhNoRzhZsxOVAF8SHC5lxW59O+OvOiFzo5KIVFhE8agBbwkDQ0Xii4qFLx/JNQb
	tPlLjkztPixW4d2brB+eDyx43ta/84fztRxfud/QWRaQ0APoWfifKXCPsqZoxIW3
	3aqrYadAzXBkaM8F9ux1m/NaUTJBvlgdok95co/GevaalK6gOPMOj2YDr4xnSQ0O
	DDlUg==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jft5us4q2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:53 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:52 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:52 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 227383F70BB;
	Thu, 10 Dec 2026 07:16:49 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 07/12] scsi: qla2xxx: Skip vports already being deleted
Date: Thu, 10 Dec 2026 20:46:01 +0530
Message-ID: <20261210151606.843445-8-njavali@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXzcrD6VO/cN+O
 dJOX1ZitwUrSyfGEpFtJARoGm9MzdeE+/A52o4gaMXm9oJR/MlADWMYyZ6fjxfTMvaO/6v2gmG1
 3BS9Kf4+dDzdisZGJ7FGmwurB+XqrHRLOwea3iYN9ByOOpz6ENuEHZLRqBnzdC0fN8Em/KnsCb2
 skzSmveZ8Edr9Jl4R4LQRlpiJTjo86hvS9OGTsLLzmYsEViZSFhPI2ZiKW/8/H+N+4L+omdj2dL
 jWr83hPMh58nyVHEqICwLPDugqjQTE3gPLlYKQWh4hTftKsjz1zw1Sk0vVW8DrcRoA552cysoUm
 i1+6mZkk+fKHKDAK/xwUZS5BzFIUw49iYk7UvA4tAkfiG0a4gaeM5V/UAtpYNZNft4PgMTmsr8x
 Q45SWFUJyqu7Q9KLlYvEW3vNvc+kL8ZVLwruse3kUkCw7oMzQnWJCmmk6SYNGu7SKDIExr/3318
 c1Bs2QARQLhv6nfsLwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX8qdTwSqLhqbV
 ewGOa7Z39PsYr7oVOIJREhCEGly6KDIS7ShTptV5M6uGvN1exyvbL4WEjS2Uym/v7ahOXHdoiUY
 3FPCG7ICCjQNZrMFaBJ2JYOEjUeb4Bs=
X-Proofpoint-GUID: 4CVfaBDpLy8ZIbMqhuWLPWBvOPIzDMBN
X-Proofpoint-ORIG-GUID: 4CVfaBDpLy8ZIbMqhuWLPWBvOPIzDMBN
X-Authority-Analysis: v=2.4 cv=RpdQvymK c=1 sm=1 tr=0 ts=6b1ac265 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=U6jKRmj4tAWRLxO7jR8A:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

qla2x00_quiesce_io() drops vport_slock and marks every vp_list
entry lost without checking vp_idx or delete_progress.
qla82xx_restart_isp() checks vp_idx only. deallocate_vp_id() does
not clear vp_idx, and vport_delete() sets delete_progress before
freeing vp_fcports. NPIV on 8031, 82xx, and 8044 can run either
walk while a vport is deleted.

Match abort_isp_cleanup(): take the vref only when vp_idx is set
and delete_progress is clear. Keep the vref wake and tvp reload.

Fixes: b42d4888f2f6 ("scsi: qla2xxx: Fix use-after-free races during vport deletion")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_init.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index a464c398ea34..07ae45d3a9f8 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -7518,22 +7518,25 @@ qla2x00_quiesce_io(scsi_qla_host_t *vha)
 
 		spin_lock_irqsave(&ha->vport_slock, flags);
 		list_for_each_entry_safe(vp, tvp, &ha->vp_list, list) {
-			atomic_inc(&vp->vref_count);
-			spin_unlock_irqrestore(&ha->vport_slock, flags);
+			if (vp->vp_idx && !vp->flags.delete_progress) {
+				atomic_inc(&vp->vref_count);
+				spin_unlock_irqrestore(&ha->vport_slock, flags);
 
-			qla2x00_mark_all_devices_lost(vp);
+				qla2x00_mark_all_devices_lost(vp);
 
-			spin_lock_irqsave(&ha->vport_slock, flags);
-			atomic_dec(&vp->vref_count);
-			wake_up(&vp->vref_waitq);
-			/*
-			 * list_del_init() makes a removed successor point at
-			 * itself. Reload tvp or the safe iterator spins with
-			 * vport_slock held.
-			 */
-			if (list_empty(&vp->list))
-				break;
-			tvp = list_next_entry(vp, list);
+				spin_lock_irqsave(&ha->vport_slock, flags);
+				/* Reference held under vport_slock keeps vp valid. */
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
+				/*
+				 * list_del_init() makes a removed successor point
+				 * at itself. Reload tvp or the safe iterator spins
+				 * with vport_slock held.
+				 */
+				if (list_empty(&vp->list))
+					break;
+				tvp = list_next_entry(vp, list);
+			}
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
 	} else {
@@ -10465,7 +10468,7 @@ qla82xx_restart_isp(scsi_qla_host_t *vha)
 
 		spin_lock_irqsave(&ha->vport_slock, flags);
 		list_for_each_entry_safe(vp, tvp, &ha->vp_list, list) {
-			if (vp->vp_idx) {
+			if (vp->vp_idx && !vp->flags.delete_progress) {
 				atomic_inc(&vp->vref_count);
 				spin_unlock_irqrestore(&ha->vport_slock, flags);
 
-- 
2.52.0

