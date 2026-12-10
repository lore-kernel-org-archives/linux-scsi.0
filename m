Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915802;
	b=bE7fLW6LN0VdH0AwuV1f62yo0tBbG5MdeKb/gHhpl1Fz/ZzkgPAedDtWi2tg+We20gD6
	 1Bh2Cv3Ivo3yWG9TKaD3vPXiwbYFn7wbl2tdIpSl2mHmq+ZQVheETtUy4mYHKpmt9FDud
	 2/+xwufQ8nNMHqc7IlKP7L5MF676+Sv7ji6yfq5CaqeGsnhkhEERE+oXyXaYsZDVu9tkZ
	 HwJyp06OkZHKXb8NKIU0FuYNgsfrkBWZUSKyxzWGRq1smL++QwdoUDx1NedurbNeoBPbl
	 dv8FGZpBjEApPhVWIP5huI+W5k7mQXUu6+hJsAA4zhHY3ZmC/DE/9ryzwa0SlKO67wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=U9juHEzJYyaxlp9dmaBHeV8nPAzrgKxUXEFWqhpF4G0=;
	b=DwhsYnds5xAPJlndhUAZ6ioPWx5k2PkoH1UTlGaw50Pg7h3dRyQ5FsRvu6VdozEmEv/n
	 Dfndq2spiPhn8tNOBJfn4ZSiUZEkTJW8QwzAxWN33xuGNRhlIlRZy5q3xN0AhqoPltK5R
	 3mxbyhZU3PzJZHT+SlzMyU+6aD10HuSIUrfRuLYwD6anqu8dsetGazSELJbdRtyq1hWQ3
	 yD6Sm+Jwiu/9sQxXUPR2Bovg10dw5EQBRm7O83tc0XWccExhWXDspLuwso7zZFh9yg483
	 ok+Dh9VAjzixKnkvwNtJbj+JM+v0I4SJrLfsk97uNgKqJo6f+LH9Qaq98keMop3g2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=BPYVwdAm;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048E9606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 048E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=BPYVwdAm
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8jhwN3578843;
	Thu, 10 Dec 2026 07:16:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=U
	9juHEzJYyaxlp9dmaBHeV8nPAzrgKxUXEFWqhpF4G0=; b=BPYVwdAmkxOtvTmT3
	XeZtql3a6sCiJppB0D1VFbdgO1gOLXV0ZM4XTt6N4CxKTH+vkX0hMmi0hKrJ+99r
	lpx1P7tLRZitfyDljDUFtvw7B3TphCN+h7HXLceUS3SQeSUupvzshNJ0DBAxd4/u
	gg/jwtUZ6BbTEPAHaymjEeJo3sHS+fa+rHpIosn8rt7zig8OxcdNs0uXs7oKk7bl
	DnoM6R3ITDc2GUMcX17psDbfRFDY29n/EcK0trKNbAIgTul05/LwzZPoCyCkm9CD
	/NRv51MPSwqVTh5jDLHaA2/aqd8PiGJYU7HO4ph+9Q1TGWFWkVUvpPuY3ilYLQHB
	iacQw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrujhejm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:35 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:34 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:34 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 90D763F705B;
	Thu, 10 Dec 2026 07:16:31 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 01/12] scsi: qla2xxx: Refresh tvp in remaining vp_list walkers
Date: Thu, 10 Dec 2026 20:45:55 +0530
Message-ID: <20261210151606.843445-2-njavali@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXzLYIElxviTYt
 1M0Ie+U28lqEhvfg3o/MqOas08W7XvFve8Xkr4sfYbgbWALsMdNRrmdvmeqip4YWHHJGl72Djl5
 W8APq61Wi08aPmAE7tWAysdywYKzmHZUNZr6vTktdChfb9EPUX1mDoa72Q6pBQ3XH6uUMqtt4m0
 //1JJf3Y7BeVVYikHBXaebuueIsS/8bQ3ayDWRIeQotWJLccvlSMc4fAP1BMIn70mEj1yxZrzRX
 KeM3Z7cqPUPsCkNjNOerFEUHm5kzQKqFosetE9m6x7HhHxhbvf47CkRzVdpW0S7IWXXTFSCQ0qW
 szjFobb6wFTWiKZAkqR/4+rFmLFf2qI/Ne62fu8LXbgu1DJhxcxocU2NF+WQfCb3Fgbh87TFuAr
 qWn2e8u0BK/kT1RO/eSR0TCZ4DnCGZvbTXJFHjTvyMWDkwv+Atva6/ROCndLZph/hiC32GcMBSH
 KbMhwnJkZKkT4b539jQ==
X-Proofpoint-ORIG-GUID: dwQrXzgIHODpMZJj-N-EwxjMo8uXNgS2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX6uekerQ7bGQY
 u+rv5g1zJja+0T6Cu6q3FF0JD9+jyExoHvZBvkpyOw/b+T4t1q0GgjrzqHXhAWzUVOVxqoV/Npw
 cuQ7+omYAxJCgIDnFW3gDtf8O2qZA9o=
X-Authority-Analysis: v=2.4 cv=Y+RtIReN c=1 sm=1 tr=0 ts=6b1ac253 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=453XQxljXxGOHtIf310A:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: dwQrXzgIHODpMZJj-N-EwxjMo8uXNgS2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

list_del_init() leaves a removed vport's list.next pointing at itself.
list_for_each_entry_safe samples tvp before dropping vport_slock and
does not hold a reference on that successor. After the lock is taken
again the iterator follows the stale tvp, which is a use-after-free
once scsi_host_put() has run, or a hard lockup with the lock held and
interrupts disabled when the self-pointer never matches the list head.

qla2x00_do_dpc_all_vps() and qla2x00_alert_all_vps() already reload tvp
after re-locking. Do the same in qla2x00_quiesce_io(),
qla2x00_abort_isp_cleanup(), qla2x00_abort_isp(),
qla82xx_restart_isp(), and qla_pci_error_cleanup(). If the current vp
was unlinked, stop the walk.

Cc: stable@vger.kernel.org
Fixes: f285c7d1bb38 ("scsi: qla2xxx: Fix use-after-free races during vport deletion")
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_init.c | 40 +++++++++++++++++++++++++++++++++
 drivers/scsi/qla2xxx/qla_os.c   | 16 +++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index bd98de1d50a8..167e132cec4d 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -7485,6 +7485,14 @@ qla2x00_quiesce_io(scsi_qla_host_t *vha)
 
 			spin_lock_irqsave(&ha->vport_slock, flags);
 			atomic_dec(&vp->vref_count);
+			/*
+			 * list_del_init() makes a removed successor point at
+			 * itself. Reload tvp or the safe iterator spins with
+			 * vport_slock held.
+			 */
+			if (list_empty(&vp->list))
+				break;
+			tvp = list_next_entry(vp, list);
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
 	} else {
@@ -7583,6 +7591,14 @@ qla2x00_abort_isp_cleanup(scsi_qla_host_t *vha)
 				/* Reference held under vport_slock keeps vp valid. */
 				atomic_dec(&vp->vref_count);
 				wake_up(&vp->vref_waitq);
+				/*
+				 * list_del_init() makes a removed successor point
+				 * at itself. Reload tvp or the safe iterator spins
+				 * with vport_slock held.
+				 */
+				if (list_empty(&vp->list))
+					break;
+				tvp = list_next_entry(vp, list);
 			}
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -7610,6 +7626,14 @@ qla2x00_abort_isp_cleanup(scsi_qla_host_t *vha)
 			/* Reference held under vport_slock keeps vp valid. */
 			atomic_dec(&vp->vref_count);
 			wake_up(&vp->vref_waitq);
+			/*
+			 * list_del_init() makes a removed successor point
+			 * at itself. Reload tvp or the safe iterator spins
+			 * with vport_slock held.
+			 */
+			if (list_empty(&vp->list))
+				break;
+			tvp = list_next_entry(vp, list);
 		}
 	}
 	spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -7810,6 +7834,14 @@ qla2x00_abort_isp(scsi_qla_host_t *vha)
 				/* Reference held under vport_slock keeps vp valid. */
 				atomic_dec(&vp->vref_count);
 				wake_up(&vp->vref_waitq);
+				/*
+				 * list_del_init() makes a removed successor point
+				 * at itself. Reload tvp or the safe iterator spins
+				 * with vport_slock held.
+				 */
+				if (list_empty(&vp->list))
+					break;
+				tvp = list_next_entry(vp, list);
 			}
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -10390,6 +10422,14 @@ qla82xx_restart_isp(scsi_qla_host_t *vha)
 
 				spin_lock_irqsave(&ha->vport_slock, flags);
 				atomic_dec(&vp->vref_count);
+				/*
+				 * list_del_init() makes a removed successor point
+				 * at itself. Reload tvp or the safe iterator spins
+				 * with vport_slock held.
+				 */
+				if (list_empty(&vp->list))
+					break;
+				tvp = list_next_entry(vp, list);
 			}
 		}
 		spin_unlock_irqrestore(&ha->vport_slock, flags);
diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3d7bb7170f88..785190c45447 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -7949,6 +7949,14 @@ static void qla_pci_error_cleanup(scsi_qla_host_t *vha)
 			/* Reference held under vport_slock keeps vp valid. */
 			atomic_dec(&vp->vref_count);
 			wake_up(&vp->vref_waitq);
+			/*
+			 * list_del_init() makes a removed successor point
+			 * at itself. Reload tvp or the safe iterator spins
+			 * with vport_slock held.
+			 */
+			if (list_empty(&vp->list))
+				break;
+			tvp = list_next_entry(vp, list);
 		}
 	}
 	spin_unlock_irqrestore(&ha->vport_slock, flags);
@@ -7968,6 +7976,14 @@ static void qla_pci_error_cleanup(scsi_qla_host_t *vha)
 			/* Reference held under vport_slock keeps vp valid. */
 			atomic_dec(&vp->vref_count);
 			wake_up(&vp->vref_waitq);
+			/*
+			 * list_del_init() makes a removed successor point
+			 * at itself. Reload tvp or the safe iterator spins
+			 * with vport_slock held.
+			 */
+			if (list_empty(&vp->list))
+				break;
+			tvp = list_next_entry(vp, list);
 		}
 	}
 	spin_unlock_irqrestore(&ha->vport_slock, flags);
-- 
2.52.0

