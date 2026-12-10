Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915817;
	b=xcFdle0b9uKumC9KVuWw7cW3DUuWqCWutJQe2JPjKMmaJ9KSKwMKTnRGS4r4362hlv6Y
	 clw9r0bCEwlaSPoVJ522gGR0KLMi3DlcZQuc8SsxDuXeejvSvKWx0dvJz69rwBPuBbloa
	 6pQxmXJrUW8AnaWXqePICuaEmDP5kqI9uGpxZhBbzbq+TRJqXSuYiMD1fHtTjv1+35Eif
	 XNl1fDSOHHPXvwqMyrV4Sch7DCr+4YaVu065oIgnyqlL7A0WQgynyJIcpp9jzNAWn8oWW
	 Z4Uc1s+My1knDF84gQetjIyOi6qeXV0qvWBPdhb/29eucYYHJHqWrQd36wtfhFUD5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=4s42gb6S/AYD4IACZPEv7nIn4Y/C2E21p46+HO3RB9o=;
	b=EBbCAVfs51EDcdUvMDxrT4rTaF/Zk4/CJ+uWuKJQM32QYVNMWFvfZBFlP5txPv4bN+iy
	 2x+KHsBrvLYcIEvTWbdItk4V97Pl33P1Be5FN8Rix1VQvhbwq0fPdTtyP4uVaLm08g/7y
	 EPdbQ368QA5VuaC4bah0cf/WD0uY0CYPWh5QMRtUumvZwhQZDac5REhJOM4YhnoCLK4ce
	 SBXhI4MvkoyWexxzgj+w8Nb1NbEGJWmxWFMMk1nNa48aMN+LPoCByq493SPGOgvARJOcM
	 ekEXXYu9Zli5IzpTAXEngl0pACbS7MLH6p7dtfakXlQzxxPYRFyeleJMOcjtbD+8wKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b="Umq/aYFv";
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEEE606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Umq/aYFv
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8jw0P3579661;
	Thu, 10 Dec 2026 07:16:50 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=4
	s42gb6S/AYD4IACZPEv7nIn4Y/C2E21p46+HO3RB9o=; b=Umq/aYFvmq3kR8JCd
	GybSAU0N+PMFt7+neGAvvxm+czubrzjbt5LWqVUI54lJTgd8iLiFkvNDHFnaLjYR
	t9TA5hnnYkK0RnSCzMje2dBlDGDdYCFNcRmhojkW9FNQ/D2yvk+OWG0EpeQrsjjk
	2CYVIFzn4TtDhZ1AGyImRgu/4sbuBwaCzsZiZ+9scPf6OkXx9HbskkVmIzfeW6oK
	Ed8/GmfswdWAr4URMV5wv3LCjkVvfFrsXpSnSHwOVLQLgWSDk7Kuw8wS2c+XseE2
	TpqizYZuPYKEJhlbXNPfDElIuNisFhwcb9hLSokGAJdX0NzafiyCF4EyDg0K02H2
	fIR9A==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrujhepg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:50 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:49 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:49 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 1B6423F705B;
	Thu, 10 Dec 2026 07:16:46 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 06/12] scsi: qla2xxx: Hold SF_SCANNING until fabric scan ends
Date: Thu, 10 Dec 2026 20:46:00 +0530
Message-ID: <20261210151606.843445-7-njavali@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX7L0E5nSacy0l
 oPScLjAK8m7vfKVpgNVfW20lj3Q9our1A9SLOtCXxmSIYpVjRJ4ogmuOSiUhK1KDTPH64U/+oz9
 xAy+zxR52tydhsGlbi0HCR5kPNIqUK5mDI3vGD13QyKREW5XHY9CkS9yltrCmWRwZ6wKGtZEaWL
 Es+sxhjCuApa9t3jOwvdyl1mSAOxMZzpz6An7GRfCEJ8/JYCQSbjxN6Ewaa5awSLn4JvKwr8qNn
 zs/HhISmoc9DmvWIfNOzWwvCgQGQGgWo2LTWHtr7vXmK8Ms9ARcmlPUSGJtZrO6pbC1wx9kS1z7
 eCoEG3ImjEJYGWzapqhmCTkdLt0qfnFBSWyMirhX+Al2+ba3A/JSG0LOwA+D9yYCyjZIpF6qq5H
 MscU1qjVcH3a+FeUaemoIDe9PSp6FUZGOLCQ1UTZiOECemz4glFOUp7D+meVXJ+Fv6C5RNniM4F
 yM2WmHaeg0QqcSO3PeA==
X-Proofpoint-ORIG-GUID: rowf-qkV0Hye0XvE8TKhCMgX6ZBqyjfX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX/DYvqOvoiJW1
 SjT+Cj7vkOI736O7mTPiaiSFH5HXtrGWdYctQ9y3BkQ5X/1YC8tfZHX6yqe3uPrrow1fLyCvt7w
 NjKLAyh/MtCOiKCSXjMDOJ8la8TdYqc=
X-Authority-Analysis: v=2.4 cv=Y+RtIReN c=1 sm=1 tr=0 ts=6b1ac262 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=PN_8ZSSl9WIBq2QhowsA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: rowf-qkV0Hye0XvE8TKhCMgX6ZBqyjfX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

qla_async_scan_sp_done() cleared SF_SCANNING before posting the next
scan step. A new qla_fab_scan_start() could then reset vha->scan and
zero scan.l while the first scan still posted SCAN_CMD or
SCAN_FINISH. done_free_sp also cleared the flag when a second start
was rejected, dropping the in-flight scan's claim.

Keep SF_SCANNING set from the initial claim until
qla_fab_scan_finish() or this scan's own abort. A start that finds a
scan already active returns without touching the flag. A continuation
whose scan is gone frees its SRB without clearing a flag another scan
may have claimed.

Cc: stable@vger.kernel.org
Fixes: 30969c4b95bf ("scsi: qla2xxx: Fix scan state machine race and IRQ-unsafe sp_unmap")
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_gs.c | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_gs.c b/drivers/scsi/qla2xxx/qla_gs.c
index 160786e4d404..4616d84d849d 100644
--- a/drivers/scsi/qla2xxx/qla_gs.c
+++ b/drivers/scsi/qla2xxx/qla_gs.c
@@ -3577,7 +3577,6 @@ static void qla_async_scan_sp_done(srb_t *sp, int res)
 
 	spin_lock_irqsave(&vha->work_lock, flags);
 	step = vha->scan.step;
-	vha->scan.scan_flags &= ~SF_SCANNING;
 	spin_unlock_irqrestore(&vha->work_lock, flags);
 
 	switch (step) {
@@ -3612,6 +3611,9 @@ static void qla_async_scan_sp_done(srb_t *sp, int res)
 			ql_log(ql_log_warn, vha, 0x202a,
 			       "%s: Failed to schedule sp_unmap, sp leaked\n",
 			       __func__);
+		spin_lock_irqsave(&vha->work_lock, flags);
+		vha->scan.scan_flags &= ~SF_SCANNING;
+		spin_unlock_irqrestore(&vha->work_lock, flags);
 		set_bit(LOCAL_LOOP_UPDATE, &vha->dpc_flags);
 		set_bit(LOOP_RESYNC_NEEDED, &vha->dpc_flags);
 		return;
@@ -3626,6 +3628,7 @@ int qla_fab_async_scan(scsi_qla_host_t *vha, srb_t *sp)
 	struct ct_sns_pkt *ct_sns;
 	u32 rspsz = 0;
 	unsigned long flags;
+	bool release_scan = true;
 
 	ql_dbg(ql_dbg_disc + ql_dbg_verbose, vha, 0x200c,
 	    "%s enter\n", __func__);
@@ -3635,15 +3638,25 @@ int qla_fab_async_scan(scsi_qla_host_t *vha, srb_t *sp)
 
 	spin_lock_irqsave(&vha->work_lock, flags);
 	if (vha->scan.scan_flags & SF_SCANNING) {
+		if (!sp) {
+			spin_unlock_irqrestore(&vha->work_lock, flags);
+			ql_dbg(ql_dbg_disc + ql_dbg_verbose, vha, 0x2012,
+			       "%s: scan active for sp:%p\n", __func__, sp);
+			return rval;
+		}
+	} else if (!sp) {
+		vha->scan.scan_flags |= SF_SCANNING;
+		vha->scan.step = FAB_SCAN_START;
+	} else {
+		/*
+		 * Continuation of a scan that no longer owns
+		 * SF_SCANNING. Free the SRB without clearing a
+		 * flag another scan may have claimed.
+		 */
+		release_scan = false;
 		spin_unlock_irqrestore(&vha->work_lock, flags);
-		ql_dbg(ql_dbg_disc + ql_dbg_verbose, vha, 0x2012,
-		    "%s: scan active for sp:%p\n", __func__, sp);
 		goto done_free_sp;
 	}
-	vha->scan.scan_flags |= SF_SCANNING;
-	if (!sp)
-		vha->scan.step = FAB_SCAN_START;
-
 	spin_unlock_irqrestore(&vha->work_lock, flags);
 
 	switch (vha->scan.step) {
@@ -3823,6 +3836,9 @@ int qla_fab_async_scan(scsi_qla_host_t *vha, srb_t *sp)
 		kref_put(&sp->cmd_kref, qla2x00_sp_release);
 	}
 
+	if (!release_scan)
+		return rval;
+
 	spin_lock_irqsave(&vha->work_lock, flags);
 	vha->scan.scan_flags &= ~SF_SCANNING;
 	if (vha->scan.scan_flags == 0) {
-- 
2.52.0

