Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915803;
	b=R8Hdb55b/xTXaJQqVbrsXGXLb4oIh/jwdwsHLl3ElM6E3TOvo/5zWFLvfUOEtnNsliBX
	 7lxSVYR0ylVxXUMVYepal0G5Xj8AHLuesjC/htWM9GpQTOp4EUGGDlDM+XJH4RrAkuge+
	 HkZ26eqCz2K77mDWpc9iSFfzlg0Z07Qui5UPt1vHkJZ8bTMAxIWkCwVtBm9vpc+5zonxH
	 6pLYkbejcfIk5WyVJ8itbEB2EnRptYlUbsaoCND3nXZhH56pGcAUfKcxv3FKUyWW1XW5m
	 Fl8B+ahz+ZNWHUtsl7vOFAH9nLM2vci2PYS3s2vdYAy1e4XCovg1Uf90kDE0P8mJYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=uT+YYh6gLoYRwgNLMaiuVSE7fA/Tol4KGa3PoTCd0oI=;
	b=poUuC8XbC+al088aDt15zQS5olfHMm0TmEY7j63La4UL8K5h2iial4Rf4Xj762YXbZEU
	 7JYhohCO4vLK99jhx6+rBZ+BKNXgbKTRpeV5naIeLYOIfKrCwXZ1AUHyF3ZNG8kMb4pSE
	 PfaWleu8xrADJkyoGzrkZ+dl1SsuwvuT8bJsGin2kmUYt89HKFm0zJ7I2wCHgJqYQHhSx
	 2UDoz2E7z8MXLGe+yfz3gqfKWBurID5zmgYYCktgSfKMThWtAkfBFuU7YVchiI3cwToSK
	 p3mv/0nF91tvRT3TAEqaX12XRlfW0rmqL/zl7iIr35bP36Tny5Joxijwr+MEho3DqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=MYQb37rq;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01E0606A32D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B01E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=MYQb37rq
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8ewT22743382;
	Thu, 10 Dec 2026 07:16:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=u
	T+YYh6gLoYRwgNLMaiuVSE7fA/Tol4KGa3PoTCd0oI=; b=MYQb37rqLBTi6dSW8
	WelnLJqr852/XqPEdyALJ4nsXAZsSqz+Ndb/3Pzr5YVurY1Lsr+iwS+lTEn7GJ+F
	NLMDQwlpdR+Tysls+CLD7B1oikCnhuojvl1Oz3O/fOFIoL6yY5RbiRe3wBFsdXqK
	f+UO/S4/cbXkr2/khxbV/nWrz1BVcME6kTib8HZeEx/57tFNDcf1RPP20YHnTecd
	w87BUxS2eYf5W6U21Z0SBs2bjZQ3xHlD5jO7+K7Jf80etclgAfKMYqAmlmzZ+mh3
	eT2h8Vi63MbhlEAIOm0T+qMqEpwoMag5zkHwhTMCJjRf2Kw/uZmNDTFkcwYoiSv5
	b/grw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc1fj7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:37 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:37 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:37 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 97E983F705B;
	Thu, 10 Dec 2026 07:16:34 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 02/12] scsi: qla2xxx: Wait out vref_count after deallocate timeout
Date: Thu, 10 Dec 2026 20:45:56 +0530
Message-ID: <20261210151606.843445-3-njavali@marvell.com>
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
X-Proofpoint-ORIG-GUID: 1nL1-0DMwjljwvlbe5xcUGt5Ultm_qkg
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1ac255 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=s6XX1gjVeKIDdF3GW2gA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: 1nL1-0DMwjljwvlbe5xcUGt5Ultm_qkg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX/Znr7Rjk2p+X
 ZqTLG/xuiwq9gH4njKiPJfFVhQlkHc6X1OO/KDLVcu0s2WjipjDNgLjaDuqOZTrOLwBWb2H+NV/
 376MoOOFzxkGmy0sQx6LqClB4Wl4DxsEWWqQOYchbg+WVevhEtKHQL6x4Z0BYkxenOLGE/wnmdP
 Tn5bF45A9oUBBpgBeFIn+Xcdh+NVanNumVbxPjpc4rnnRAODKFjfPFrY6eQjpKSJpc+h2k95QAR
 Dp17qxFNvHM/g5ionVVGg+aRHke6Ijq6j4MFuMp6vXAAPoSeUhukYeYCJLnIIL3jRpiVY/bAxMg
 VEaZwOySx2N/4tbwcSjI4DkatY7oxLnXOQkBkQwx5ykJ/mJOe32mrsS5D8VmRNHVLH2+L8qj6NM
 u3JpYwZzqe8GVBzB4x5VE82zNEy5wXt1fhhZfqOTBXt0CfBEzrE0d8GDG2JUAQn/nfXAg3QSuRf
 JMusKIuaMzGYIU6XvoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX+ERqPqn12/vw
 7CKvhXm/TMPIo6wGK5viO0GShS3hPbNXTO/wpu5ezg+Q+P8Uqk2u8mWzZXZFQG9pEX8SVLVtpT2
 mkRkIl8xvggn6IxCTPhTB+eGZ7tHPPc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

qla24xx_deallocate_vp_id() unlinks a vport after 10 seconds even
when vref_count is still non-zero. That counter does not hold a
Scsi_Host reference, and qla24xx_vport_delete() then calls
scsi_host_put(). A walker in qla2x00_do_dpc_all_vps() or
qla2x00_alert_all_vps() can still be inside qla2x00_do_dpc_vp() or
qla2x00_async_event() and will atomic_dec(), wake_up(), and
list_empty() the freed vha.

After the timeout unlink, drop vport_lock (walkers take vport_slock)
and wait until vref_count reaches zero before returning. Bound the
wait at 10s, log if the count is still held, then wait until it
drops so scsi_host_put() does not run against a live walker. Wake
vref_waitq from the decrement paths that did not already.

Cc: stable@vger.kernel.org
Fixes: c4a9b538ab2a ("qla2xxx: Allow vref count to timeout on vport delete.")
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_init.c |  2 ++
 drivers/scsi/qla2xxx/qla_mbx.c  |  1 +
 drivers/scsi/qla2xxx/qla_mid.c  | 21 +++++++++++++++++++++
 3 files changed, 24 insertions(+)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index 167e132cec4d..d714753b7690 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -7485,6 +7485,7 @@ qla2x00_quiesce_io(scsi_qla_host_t *vha)
 
 			spin_lock_irqsave(&ha->vport_slock, flags);
 			atomic_dec(&vp->vref_count);
+			wake_up(&vp->vref_waitq);
 			/*
 			 * list_del_init() makes a removed successor point at
 			 * itself. Reload tvp or the safe iterator spins with
@@ -10422,6 +10423,7 @@ qla82xx_restart_isp(scsi_qla_host_t *vha)
 
 				spin_lock_irqsave(&ha->vport_slock, flags);
 				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 				/*
 				 * list_del_init() makes a removed successor point
 				 * at itself. Reload tvp or the safe iterator spins
diff --git a/drivers/scsi/qla2xxx/qla_mbx.c b/drivers/scsi/qla2xxx/qla_mbx.c
index 59ec5605930b..f671ceb77c74 100644
--- a/drivers/scsi/qla2xxx/qla_mbx.c
+++ b/drivers/scsi/qla2xxx/qla_mbx.c
@@ -4294,6 +4294,7 @@ qla24xx_report_id_acquisition(scsi_qla_host_t *vha, void *pkt)
 
 			spin_lock_irqsave(&ha->vport_slock, flags);
 			atomic_dec(&vp->vref_count);
+			wake_up(&vp->vref_waitq);
 			spin_unlock_irqrestore(&ha->vport_slock, flags);
 		}
 		set_bit(VP_DPC_NEEDED, &vha->dpc_flags);
diff --git a/drivers/scsi/qla2xxx/qla_mid.c b/drivers/scsi/qla2xxx/qla_mid.c
index 65dcfc1b04ef..3c8b43aac31f 100644
--- a/drivers/scsi/qla2xxx/qla_mid.c
+++ b/drivers/scsi/qla2xxx/qla_mid.c
@@ -97,6 +97,27 @@ qla24xx_deallocate_vp_id(scsi_qla_host_t *vha)
 		list_del_init(&vha->list);
 		qla_update_vp_map(vha, RESET_VP_IDX);
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
+		/*
+		 * vref_count does not pin the Scsi_Host. An in-flight
+		 * walker may still be in qla2x00_do_dpc_vp() or
+		 * qla2x00_async_event() and will touch vha after it
+		 * re-locks. Those paths take vport_slock and already
+		 * drop it around the work window, so dropping
+		 * vport_lock here only avoids sleep-under-mutex.
+		 * scsi_host_put() is only safe once every holder has
+		 * dropped the count.
+		 */
+		mutex_unlock(&ha->vport_lock);
+		if (!wait_event_timeout(vha->vref_waitq,
+					atomic_read(&vha->vref_count) == 0,
+					10 * HZ)) {
+			ql_log(ql_log_warn, vha, 0xfffa,
+			       "vref_count=%u still held after extra wait\n",
+			       atomic_read(&vha->vref_count));
+			wait_event(vha->vref_waitq,
+				   atomic_read(&vha->vref_count) == 0);
+		}
+		mutex_lock(&ha->vport_lock);
 	}
 
 	vp_id = vha->vp_idx;
-- 
2.52.0

