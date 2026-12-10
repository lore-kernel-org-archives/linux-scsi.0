Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915823;
	b=Kpjrv2L/vGNuartvjWlchkceB9FkgA/pUvOwzrnBvEgkwOknGjDTgI0JtLSwpDfvnafb
	 pppl+f98DrvUsOLFwD504R/vPXN0BF9/ZpjevPyOUg8cPvs0WmGakLp+W/WTTPyd4Xya8
	 3TMNGz8ydSeLY/bNH9Ayk7S6sjalCYJS0x5nxbnRsahdVDUud0OihseVwa0QsHUqq4zX6
	 LNtxGN+TewPEy/y1VCiQr6gqkH0Fw3qxnlojj5AKiT7Vw7a94hUbOSMPkX4BihTJjlDbT
	 cYDAUUl/yCSvURG/eUm1khQe02mAN73Y/54zjFbepp5eJCaSaupz1A6+HKF/fbd+5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=vMtStSQQLsCvkQBcMTPNMlGeFSaoe5NSnfNYhmnpdOM=;
	b=sRuf79VFA0d4rj7H1TiWzGqBt2KK4H3krTGLUPgwFWDn+P0W3uWwK+L0fT+9chyW0ZbK
	 1THMqsg3PZjAHAKL7r1XiyXJf/32qpft8WDaLzsygWNSqL/w71msOV67ERCHUR8Uj0xxI
	 Oa1GDz0KKm7YOoDbhfUBFB0ZnMGcI+nZe7bUQ/lIIHuFdcMi19Zs7zGmi017VJ2URZ3E7
	 hXizD5JSMhXmD3Ks9xICldivrq2AmFmCGAOPQUWktw3Q4TkjtXgPufr/YNq/E0Kf39pNi
	 y4S0cGDFCXigqwZp8QOjV5n3xMJk5tAwlbH/bPeJCq9ohE6loFg/C0lujyG3U4sHvmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=UCix35AH;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC8F606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=UCix35AH
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8ewNE2743398;
	Thu, 10 Dec 2026 07:16:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=v
	MtStSQQLsCvkQBcMTPNMlGeFSaoe5NSnfNYhmnpdOM=; b=UCix35AHET98TD0h5
	dAaFqnkWG2kwxccJQ91FkCWveEsMryfSFl6vDVvfv6Pj1zl6bNpZRnOuKKQlQfiI
	VUzXlyJuNe0j2Zm86C50aWly7L8sI4q732fWAn/23BzYEHaeFlWQc2u4c1846Zg3
	0Kz4rs1zaZuGgeFfRI58u38eufZyuiBARBIJPou2qsNytaxNpYIyO6GsPvgBXTlR
	7RCK4CEvmwjmiMNrLOyLOdAI9Deh2oTsplXj12r3YFGJiZCpR+gd2KYV9pacGpRC
	cF6w5AdERkQfNXmBgbKU6DhJ5T4QLm+hRyLhxmuzo4o4smrIznuFQ7yVlOh9ve9L
	tPh2g==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc1fpr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:56 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:55 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:55 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 29D7D3F705B;
	Thu, 10 Dec 2026 07:16:52 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 08/12] scsi: qla2xxx: Drop vport vref after reloading tvp
Date: Thu, 10 Dec 2026 20:46:02 +0530
Message-ID: <20261210151606.843445-9-njavali@marvell.com>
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
X-Proofpoint-ORIG-GUID: kDra5WNVKOwL_FRtlP0z-Fyy-oU9Sz44
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1ac268 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=YDGtd2SHP7mBUv0ZupQA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: kDra5WNVKOwL_FRtlP0z-Fyy-oU9Sz44
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXxNVHXnE154/G
 6hNG+GmIuMl1QCXJPGIanYBmPkn9EU9aftRKrQXI+vmvEPhs4t/XBCfQoRUmfhAB8O1IvotS1ZI
 I6bTyHP1EkoqxTaRoVPOVHAoZpY9A4C7xO2nFnLW2J/u+0MOuSlmTbqWOhCs4tkgRwm3mGlEoly
 u/LKdYwaAgY85q14XyTEIwzCEcxWhtQaq+4fquNwgFi03DNXNDpQw509ZLOEA9ky/eA7crXK7iC
 kH3ty4v7nkPs2z5QGVqp51AJuSN1blFd2QdvNHn3kqAj0lkUyO/D/+nGw4N1hI/HX8t7Me+/MgL
 ua2hdiZKVZbz1hsvc/i5v7aJIrI+pDSdmdP79WbtLxa2WjCOTOyzszSYMq1cGGa8+33i/qwKY2G
 A+PxU3XTFtijkaUzl282u56JV13z2MRr1twFa0g43SdWkhFxiAjv3kjuNu/UQmE111eku6u72b9
 nthn6Wvqyz45HUECXWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXxoS3i8Oa6JlV
 ju+9K4yu0PFVugYbE07Z5MLosQTZUt4f9Qy1nfXbuPyglbx7ricfIulCo4NR6sXhO/T1TQGc3PL
 ePrgxE30lkkit37kC1ZaJe84xQOM7pg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

qla24xx_deallocate_vp_id() unlinks a vport on timeout and waits
until vref_count is zero before qla24xx_vport_delete() reaches
scsi_host_put(). The vp_list walks wake that waiter and then read
vp->list. The delete path can free the vport before list_empty()
or list_next_entry() runs.

Reload tvp while the reference is still held. Decrement and wake
afterwards, including when the current vport was already unlinked.

Fixes: fb6fecddd605 ("scsi: qla2xxx: Wait out vref_count after deallocate timeout")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_init.c | 79 +++++++++++++++++++--------------
 drivers/scsi/qla2xxx/qla_mid.c  | 38 ++++++++--------
 drivers/scsi/qla2xxx/qla_os.c   | 32 +++++++------
 3 files changed, 83 insertions(+), 66 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index 07ae45d3a9f8..cbe0bf671966 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -7525,17 +7525,19 @@ qla2x00_quiesce_io(scsi_qla_host_t *vha)
 				qla2x00_mark_all_devices_lost(vp);
 
 				spin_lock_irqsave(&ha->vport_slock, flags);
-				/* Reference held under vport_slock keeps vp valid. */
-				atomic_dec(&vp->vref_count);
-				wake_up(&vp->vref_waitq);
 				/*
-				 * list_del_init() makes a removed successor point
-				 * at itself. Reload tvp or the safe iterator spins
-				 * with vport_slock held.
+				 * Read the list while vref is still held.
+				 * deallocate waits for vref_count == 0, then
+				 * delete can free this vport.
 				 */
-				if (list_empty(&vp->list))
+				if (list_empty(&vp->list)) {
+					atomic_dec(&vp->vref_count);
+					wake_up(&vp->vref_waitq);
 					break;
+				}
 				tvp = list_next_entry(vp, list);
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 			}
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -7632,17 +7634,19 @@ qla2x00_abort_isp_cleanup(scsi_qla_host_t *vha)
 				qla2x00_mark_all_devices_lost(vp);
 
 				spin_lock_irqsave(&ha->vport_slock, flags);
-				/* Reference held under vport_slock keeps vp valid. */
-				atomic_dec(&vp->vref_count);
-				wake_up(&vp->vref_waitq);
 				/*
-				 * list_del_init() makes a removed successor point
-				 * at itself. Reload tvp or the safe iterator spins
-				 * with vport_slock held.
+				 * Read the list while vref is still held.
+				 * deallocate waits for vref_count == 0, then
+				 * delete can free this vport.
 				 */
-				if (list_empty(&vp->list))
+				if (list_empty(&vp->list)) {
+					atomic_dec(&vp->vref_count);
+					wake_up(&vp->vref_waitq);
 					break;
+				}
 				tvp = list_next_entry(vp, list);
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 			}
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -7677,17 +7681,19 @@ qla2x00_abort_isp_cleanup(scsi_qla_host_t *vha)
 			spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
 
 			spin_lock_irqsave(&ha->vport_slock, flags);
-			/* Reference held under vport_slock keeps vp valid. */
-			atomic_dec(&vp->vref_count);
-			wake_up(&vp->vref_waitq);
 			/*
-			 * list_del_init() makes a removed successor point
-			 * at itself. Reload tvp or the safe iterator spins
-			 * with vport_slock held.
+			 * Read the list while vref is still held.
+			 * deallocate waits for vref_count == 0, then
+			 * delete can free this vport.
 			 */
-			if (list_empty(&vp->list))
+			if (list_empty(&vp->list)) {
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 				break;
+			}
 			tvp = list_next_entry(vp, list);
+			atomic_dec(&vp->vref_count);
+			wake_up(&vp->vref_waitq);
 		}
 	}
 	spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -7885,17 +7891,19 @@ qla2x00_abort_isp(scsi_qla_host_t *vha)
 				qla2x00_vp_abort_isp(vp);
 
 				spin_lock_irqsave(&ha->vport_slock, flags);
-				/* Reference held under vport_slock keeps vp valid. */
-				atomic_dec(&vp->vref_count);
-				wake_up(&vp->vref_waitq);
 				/*
-				 * list_del_init() makes a removed successor point
-				 * at itself. Reload tvp or the safe iterator spins
-				 * with vport_slock held.
+				 * Read the list while vref is still held.
+				 * deallocate waits for vref_count == 0, then
+				 * delete can free this vport.
 				 */
-				if (list_empty(&vp->list))
+				if (list_empty(&vp->list)) {
+					atomic_dec(&vp->vref_count);
+					wake_up(&vp->vref_waitq);
 					break;
+				}
 				tvp = list_next_entry(vp, list);
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 			}
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -10475,16 +10483,19 @@ qla82xx_restart_isp(scsi_qla_host_t *vha)
 				qla2x00_vp_abort_isp(vp);
 
 				spin_lock_irqsave(&ha->vport_slock, flags);
-				atomic_dec(&vp->vref_count);
-				wake_up(&vp->vref_waitq);
 				/*
-				 * list_del_init() makes a removed successor point
-				 * at itself. Reload tvp or the safe iterator spins
-				 * with vport_slock held.
+				 * Read the list while vref is still held.
+				 * deallocate waits for vref_count == 0, then
+				 * delete can free this vport.
 				 */
-				if (list_empty(&vp->list))
+				if (list_empty(&vp->list)) {
+					atomic_dec(&vp->vref_count);
+					wake_up(&vp->vref_waitq);
 					break;
+				}
 				tvp = list_next_entry(vp, list);
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 			}
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
diff --git a/drivers/scsi/qla2xxx/qla_mid.c b/drivers/scsi/qla2xxx/qla_mid.c
index 3c8b43aac31f..36eb085d5d3d 100644
--- a/drivers/scsi/qla2xxx/qla_mid.c
+++ b/drivers/scsi/qla2xxx/qla_mid.c
@@ -333,13 +333,19 @@ qla2x00_alert_all_vps(struct rsp_que *rsp, uint16_t *mb)
 			}
 
 			spin_lock_irqsave(&ha->vport_slock, flags);
-			/* Reference held under vport_slock keeps vha valid. */
-			atomic_dec(&vha->vref_count);
-			wake_up(&vha->vref_waitq);
-			/* refresh tvp from the current list state */
-			if (list_empty(&vha->list))
+			/*
+			 * Read the list while vref is still held.
+			 * deallocate waits for vref_count == 0, then
+			 * delete can free this vport.
+			 */
+			if (list_empty(&vha->list)) {
+				atomic_dec(&vha->vref_count);
+				wake_up(&vha->vref_waitq);
 				break;
+			}
 			tvp = list_next_entry(vha, list);
+			atomic_dec(&vha->vref_count);
+			wake_up(&vha->vref_waitq);
 		}
 		i++;
 	}
@@ -477,23 +483,19 @@ qla2x00_do_dpc_all_vps(scsi_qla_host_t *vha)
 			/* Re-acquire lock with yield to avoid hard lockup if holder is delayed */
 			while (!spin_trylock_irqsave(&ha->vport_slock, flags))
 				cond_resched();
-			/* Reference held under vport_slock keeps vp valid. */
-			atomic_dec(&vp->vref_count);
-			wake_up(&vp->vref_waitq);
 			/*
-			 * While the lock was dropped, the next entry (tvp) may
-			 * have been removed via list_del_init(), making its
-			 * list.next point to itself. list_for_each_entry_safe
-			 * would then loop infinitely since the self-referencing
-			 * pointer never matches the list head.
-			 *
-			 * If vp itself was removed (deallocate timeout), we
-			 * cannot continue iterating from it, break out.
-			 * Otherwise refresh tvp from the current list state.
+			 * Read the list while vref is still held.
+			 * deallocate waits for vref_count == 0, then
+			 * delete can free this vport.
 			 */
-			if (list_empty(&vp->list))
+			if (list_empty(&vp->list)) {
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 				break;
+			}
 			tvp = list_next_entry(vp, list);
+			atomic_dec(&vp->vref_count);
+			wake_up(&vp->vref_waitq);
 		}
 	}
 	spin_unlock_irqrestore(&ha->vport_slock, flags);
diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 99f3f8debb20..3087f4412ce7 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -8011,17 +8011,19 @@ static void qla_pci_error_cleanup(scsi_qla_host_t *vha)
 			spin_unlock_irqrestore(&ha->vport_slock, flags);
 			qla2x00_mark_all_devices_lost(vp);
 			spin_lock_irqsave(&ha->vport_slock, flags);
-			/* Reference held under vport_slock keeps vp valid. */
-			atomic_dec(&vp->vref_count);
-			wake_up(&vp->vref_waitq);
 			/*
-			 * list_del_init() makes a removed successor point
-			 * at itself. Reload tvp or the safe iterator spins
-			 * with vport_slock held.
+			 * Read the list while vref is still held.
+			 * deallocate waits for vref_count == 0, then
+			 * delete can free this vport.
 			 */
-			if (list_empty(&vp->list))
+			if (list_empty(&vp->list)) {
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 				break;
+			}
 			tvp = list_next_entry(vp, list);
+			atomic_dec(&vp->vref_count);
+			wake_up(&vp->vref_waitq);
 		}
 	}
 	spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -8038,17 +8040,19 @@ static void qla_pci_error_cleanup(scsi_qla_host_t *vha)
 			list_for_each_entry(fcport, &vp->vp_fcports, list)
 				fcport->flags &= ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
 			spin_lock_irqsave(&ha->vport_slock, flags);
-			/* Reference held under vport_slock keeps vp valid. */
-			atomic_dec(&vp->vref_count);
-			wake_up(&vp->vref_waitq);
 			/*
-			 * list_del_init() makes a removed successor point
-			 * at itself. Reload tvp or the safe iterator spins
-			 * with vport_slock held.
+			 * Read the list while vref is still held.
+			 * deallocate waits for vref_count == 0, then
+			 * delete can free this vport.
 			 */
-			if (list_empty(&vp->list))
+			if (list_empty(&vp->list)) {
+				atomic_dec(&vp->vref_count);
+				wake_up(&vp->vref_waitq);
 				break;
+			}
 			tvp = list_next_entry(vp, list);
+			atomic_dec(&vp->vref_count);
+			wake_up(&vp->vref_waitq);
 		}
 	}
 	spin_unlock_irqrestore(&ha->vport_slock, flags);
-- 
2.52.0

