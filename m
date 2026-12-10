Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915812;
	b=1NPngee4EkyOqCQGrtJiz6NlbIg2G3zK2/0iJCzBxSea96F0V+/j4yop4AsxlC/Vo8S1
	 XmVks23NXBLibgjxkkVQDkRxfa9ngldZN/CRmP9F2bHRv+9ABXN2usw3/St8HLnlyDo2K
	 D9uD/pluvc5dXN63N7wyvpc11911qZQVQqViZxSF8QTPLlqsQFDEhh+p+h1Zwqu9luuSc
	 jlaONM3a9INp2EfCvP1GJKxf2pEOH5vOLDKuxYsccFYx5MubLuMuWzkYtqPlSZ7JyXAmv
	 cpz5D/Whr2RSY0D+I3q1kNt9DhmTAV1EGg5grD4qk2hlDWp5leE1K+4NDMpnbopVqTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=dNZcgeZR9NTVwSCLDepJCskchd7g6xnmy5SnfRCYnr0=;
	b=nYfjykLiiX/RB5U1gXOVUo/ROLDpL3dMEdtDuWzZs/cYNDRYIlTDHWMt6Xi/Xs9v+w4Y
	 haNjIZxBAuz3cbcTf9E1sF1UWbwnRzhNlosshz/PdgBJgXBxzB03oXuLSMY98/Vu7F2/7
	 N14QKmOUQWhW1cyvZiZhvRfe7UeRzP4EiCS88HkLRjmJpEqq/sYcDvBkL3RRhyszvNEeL
	 xcBs2Y3cvMjVfx1vM3FJO7kcpMBIh9RmDoeqcKmR4vVYpVJQWGC5KuebJPNU/9wmHwd18
	 y2O4vHJdqhh4Zjuqw+UN6KAJ1fmmlcuZ2jxvsZgv0bVn1XcgcYfzC49RVhQhdvtV+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=j3MPn871;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04011606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04011606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=j3MPn871
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAFr07009814;
	Thu, 10 Dec 2026 07:16:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=d
	NZcgeZR9NTVwSCLDepJCskchd7g6xnmy5SnfRCYnr0=; b=j3MPn871GgDklguM+
	wR+VQuaSxcf8Ocufj+tFwuOX6EsfV9xeH8phmGITzD1eIjALt+aJtFROIDkoL8lW
	q2+8dCGfuWy8CPAvlRip9TDfa6Id4xuyYALuqtfiX23gB9fb3xstnYxGi38kCTKO
	AUV09kfFcJLirY8ENDxgIGnwm22z9XgZSo66owe8plajOPpQq7RUMlShqAfBewtO
	ckc0gkXj6Sy4b33smQE6VzKk3oTYzu/Nq3FjQubWCR5BvrRHF4aMg9kpoR3U17+g
	2RKZOR5zTHQJ3s9MkqkavNqVc/ilIiKje/aNsXOUdPhnOxHMBIuy/nw4+SM3flq5
	tinoQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jft5us4ng-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:47 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:46 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:46 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 101753F705B;
	Thu, 10 Dec 2026 07:16:43 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 05/12] scsi: qla2xxx: Unmap scan SRBs when alloc_work refuses
Date: Thu, 10 Dec 2026 20:45:59 +0530
Message-ID: <20261210151606.843445-6-njavali@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX7SfG2gjinbHr
 VOibOgl3pLa+ALk5AYAA3Psr2KVbHhxrJtXy00sUszVkreLmx9k8346HFQyJ1IB7NDJaLsHZ3Cu
 xI+haM2S7OmHSgZznynSsIqJTITJxJrp5gQ+t6Rfi9ZwF+aT7Ayh7ksQElmHzKmLGDANJ1t1A3j
 YT0SjO6EPLWeMTl3D75Lf5qFIGcloUoJHAFl7lHdPuoMvNN5bi/muxL3bUdUqsE0xnNSeSgxQ6u
 Mw0QHQ3oRSPxc2J5Wo4RxpYrGJE6HXaLFqYk0hX3TtYQbKrIJlnGIG3TsT8MZfCvtDH743bjsKU
 ZxUqS0wZPPuDpA0wuinpPkDE8og4E1izanKo/yboKcNKAXuZqthVQB708jERsKY0IUIE6C0WFJy
 bfZHmvDnZ5fBrzZkjFpmAhFfHmbLoOieW4Cp6zczSh0bfPV5izp/UkX4uJ9URPmdsfCxUPxacvx
 0axow8rRS73dIDkOhIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX0mxgbWtI9O8+
 6255Rlc347+fr9+uCyXQBHTWD4IrGbSus5Nwn4mwKUnSoBfRfNzNujUG6k/izjhK8h7u76LimrM
 UUgn8Xx/FmJfGYKCdv8S7fIzfGYYu7c=
X-Proofpoint-GUID: 7RxepXQlB14cRlPEITa6efLHC1HMi9te
X-Proofpoint-ORIG-GUID: 7RxepXQlB14cRlPEITa6efLHC1HMi9te
X-Authority-Analysis: v=2.4 cv=RpdQvymK c=1 sm=1 tr=0 ts=6b1ac25f cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=GlgYvlZBgfcupA9apGcA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

qla2x00_post_next_scan_work() fails only when qla2x00_alloc_work()
returns NULL. Retrying that allocator for QLA_EVT_UNMAP hits the same
UNLOADING or delete_progress check, so the scan SRB, its CT DMA, the
qpair refcount, and vha->vref_count are never released.

Queue qla24xx_sp_unmap() on a workqueue that is not gated by those
flags and is not dropped by qla2x00_iocb_work_fn(). Hold vref and
scsi_host_get() while that work is queued so NPIV vport delete cannot
free the vha first. Flush the workqueue from qla24xx_vport_delete()
and from physical-HBA teardown.

Cc: stable@vger.kernel.org
Fixes: 30969c4b95bf ("scsi: qla2xxx: Fix scan state machine race and IRQ-unsafe sp_unmap")
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_attr.c |  1 +
 drivers/scsi/qla2xxx/qla_gbl.h  |  2 +
 drivers/scsi/qla2xxx/qla_gs.c   | 27 +++++------
 drivers/scsi/qla2xxx/qla_os.c   | 80 +++++++++++++++++++++++++++++++++
 4 files changed, 95 insertions(+), 15 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_attr.c b/drivers/scsi/qla2xxx/qla_attr.c
index 47716c185ac2..5d4aa1c7a9b3 100644
--- a/drivers/scsi/qla2xxx/qla_attr.c
+++ b/drivers/scsi/qla2xxx/qla_attr.c
@@ -3333,6 +3333,7 @@ qla24xx_vport_delete(struct fc_vport *fc_vport)
 	}
 
 	ql_log(ql_log_info, vha, 0x7088, "VP[%d] deleted.\n", id);
+	qla2x00_flush_deferred_sp_unmap();
 	scsi_host_put(vha->host);
 	return 0;
 }
diff --git a/drivers/scsi/qla2xxx/qla_gbl.h b/drivers/scsi/qla2xxx/qla_gbl.h
index cb48b9e15a44..0e6d512727b2 100644
--- a/drivers/scsi/qla2xxx/qla_gbl.h
+++ b/drivers/scsi/qla2xxx/qla_gbl.h
@@ -74,6 +74,8 @@ extern int qla2x00_async_adisc(struct scsi_qla_host *, fc_port_t *,
 extern int qla2x00_async_tm_cmd(fc_port_t *, uint32_t, uint64_t, uint32_t);
 struct qla_work_evt *qla2x00_alloc_work(struct scsi_qla_host *,
     enum qla_work_type);
+int qla2x00_defer_sp_unmap(struct scsi_qla_host *vha, srb_t *sp);
+void qla2x00_flush_deferred_sp_unmap(void);
 extern int qla24xx_async_gnl(struct scsi_qla_host *, fc_port_t *);
 int qla2x00_post_work(struct scsi_qla_host *vha, struct qla_work_evt *e);
 extern void *qla2x00_alloc_iocbs_ready(struct qla_qpair *, srb_t *);
diff --git a/drivers/scsi/qla2xxx/qla_gs.c b/drivers/scsi/qla2xxx/qla_gs.c
index efe98609c149..160786e4d404 100644
--- a/drivers/scsi/qla2xxx/qla_gs.c
+++ b/drivers/scsi/qla2xxx/qla_gs.c
@@ -3512,7 +3512,6 @@ static void qla2x00_find_free_fcp_nvme_slot(struct scsi_qla_host *vha,
 static void qla_async_scan_sp_done(srb_t *sp, int res)
 {
 	struct scsi_qla_host *vha = sp->vha;
-	struct qla_work_evt *e;
 	enum scan_step step;
 	unsigned long flags;
 	int rc;
@@ -3546,16 +3545,15 @@ static void qla_async_scan_sp_done(srb_t *sp, int res)
 		 */
 		rc = qla2x00_post_next_scan_work(vha, sp, QLA_EVT_SCAN_FINISH);
 		if (rc) {
-			/* Defer sp_unmap to process context -- we are in IRQ */
-			e = qla2x00_alloc_work(vha, QLA_EVT_UNMAP);
-			if (e) {
-				e->u.iosb.sp = sp;
-				qla2x00_post_work(vha, e);
-			} else {
+			/*
+			 * alloc_work() just failed for the same UNLOADING
+			 * or delete_progress check. Queue unmap on a
+			 * workqueue that still runs during teardown.
+			 */
+			if (qla2x00_defer_sp_unmap(vha, sp))
 				ql_log(ql_log_warn, vha, 0x2029,
 				       "%s: Failed to schedule sp_unmap, sp leaked\n",
 				       name);
-			}
 
 			spin_lock_irqsave(&vha->work_lock, flags);
 			vha->scan.scan_flags &= ~SF_SCANNING;
@@ -3605,16 +3603,15 @@ static void qla_async_scan_sp_done(srb_t *sp, int res)
 	}
 
 	if (rc) {
-		/* Defer sp_unmap to process context -- we are in IRQ */
-		e = qla2x00_alloc_work(vha, QLA_EVT_UNMAP);
-		if (e) {
-			e->u.iosb.sp = sp;
-			qla2x00_post_work(vha, e);
-		} else {
+		/*
+		 * alloc_work() just failed for the same UNLOADING or
+		 * delete_progress check. Queue unmap on a workqueue
+		 * that still runs during teardown.
+		 */
+		if (qla2x00_defer_sp_unmap(vha, sp))
 			ql_log(ql_log_warn, vha, 0x202a,
 			       "%s: Failed to schedule sp_unmap, sp leaked\n",
 			       __func__);
-		}
 		set_bit(LOCAL_LOOP_UPDATE, &vha->dpc_flags);
 		set_bit(LOOP_RESYNC_NEEDED, &vha->dpc_flags);
 		return;
diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 785190c45447..99f3f8debb20 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -4114,6 +4114,11 @@ qla2x00_free_device(scsi_qla_host_t *vha)
 	struct qla_hw_data *ha = vha->hw;
 
 	qla2x00_abort_all_cmds(vha, DID_NO_CONNECT << 16);
+	/*
+	 * Scan completions during unload queue SRB unmap here. Drain
+	 * it before the vha and its DMA are freed.
+	 */
+	qla2x00_flush_deferred_sp_unmap();
 
 	/* Disable timer */
 	if (vha->timer_active)
@@ -5286,6 +5291,66 @@ struct scsi_qla_host *qla2x00_create_host(const struct scsi_host_template *sht,
 	return vha;
 }
 
+/*
+ * Scan SRB unmap must run in process context, including after UNLOADING
+ * or delete_progress is set. qla2x00_alloc_work() refuses those states,
+ * and qla2x00_iocb_work_fn() returns without draining work_list.
+ */
+static struct workqueue_struct *qla_sp_unmap_wq;
+
+struct qla_sp_unmap_evt {
+	struct work_struct work;
+	scsi_qla_host_t *vha;
+	srb_t *sp;
+	bool host_got;
+};
+
+static void qla_sp_unmap_work(struct work_struct *work)
+{
+	struct qla_sp_unmap_evt *ue =
+		container_of(work, struct qla_sp_unmap_evt, work);
+
+	qla24xx_sp_unmap(ue->vha, ue->sp);
+	QLA_VHA_MARK_NOT_BUSY(ue->vha);
+	if (ue->host_got)
+		scsi_host_put(ue->vha->host);
+	kfree(ue);
+}
+
+int qla2x00_defer_sp_unmap(struct scsi_qla_host *vha, srb_t *sp)
+{
+	struct qla_sp_unmap_evt *ue;
+
+	if (!qla_sp_unmap_wq)
+		return QLA_FUNCTION_FAILED;
+
+	ue = kzalloc_obj(struct qla_sp_unmap_evt, GFP_ATOMIC);
+	if (!ue)
+		return QLA_FUNCTION_FAILED;
+
+	/*
+	 * Do not use qla_vha_mark_busy(): it drops vref when
+	 * delete_progress is set, which is when this path runs.
+	 * Unconditional vref makes deallocate_vp_id() wait.
+	 * scsi_host_get() extra-pins before SHOST_DEL; it may
+	 * fail after scsi_remove_host(), so still queue.
+	 */
+	atomic_inc(&vha->vref_count);
+	ue->vha = vha;
+	ue->sp = sp;
+	if (scsi_host_get(vha->host))
+		ue->host_got = true;
+	INIT_WORK(&ue->work, qla_sp_unmap_work);
+	queue_work(qla_sp_unmap_wq, &ue->work);
+	return QLA_SUCCESS;
+}
+
+void qla2x00_flush_deferred_sp_unmap(void)
+{
+	if (qla_sp_unmap_wq)
+		flush_workqueue(qla_sp_unmap_wq);
+}
+
 struct qla_work_evt *
 qla2x00_alloc_work(struct scsi_qla_host *vha, enum qla_work_type type)
 {
@@ -8503,12 +8568,23 @@ qla2x00_module_init(void)
 
 	qla_trace_init();
 
+	qla_sp_unmap_wq = alloc_workqueue("qla_sp_unmap",
+					  WQ_MEM_RECLAIM | WQ_UNBOUND, 0);
+	if (!qla_sp_unmap_wq) {
+		ql_log(ql_log_fatal, NULL, 0x0001,
+		       "Unable to create SRB unmap workqueue.\n");
+		qla_trace_uninit();
+		return -ENOMEM;
+	}
+
 	/* Allocate cache for SRBs. */
 	srb_cachep = kmem_cache_create("qla2xxx_srbs", sizeof(srb_t), 0,
 	    SLAB_HWCACHE_ALIGN, NULL);
 	if (srb_cachep == NULL) {
 		ql_log(ql_log_fatal, NULL, 0x0001,
 		    "Unable to allocate SRB cache...Failing load!.\n");
+		destroy_workqueue(qla_sp_unmap_wq);
+		qla_trace_uninit();
 		return -ENOMEM;
 	}
 
@@ -8582,6 +8658,7 @@ qla2x00_module_init(void)
 destroy_cache:
 	kmem_cache_destroy(srb_cachep);
 
+	destroy_workqueue(qla_sp_unmap_wq);
 	qla_trace_uninit();
 	return ret;
 }
@@ -8600,7 +8677,10 @@ qla2x00_module_exit(void)
 		unregister_chrdev(apidev_major, QLA2XXX_APIDEV);
 	fc_release_transport(qla2xxx_transport_template);
 	qlt_exit();
+	qla2x00_flush_deferred_sp_unmap();
 	kmem_cache_destroy(srb_cachep);
+	if (qla_sp_unmap_wq)
+		destroy_workqueue(qla_sp_unmap_wq);
 	qla_trace_uninit();
 }
 
-- 
2.52.0

