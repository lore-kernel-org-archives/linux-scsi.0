Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236990;
	b=XRHqLdmBS0lYlDA0tJ4YKEIhysmTtlCjW+vyt8T4vAwK0YDZpckGbkpRxGeRyHqhcZRd
	 OeNxgmP3Ap2CDq9izVd8HMmoSIuYsMZg957JPKzCMYZKY2H4e3/adrUs0YUvWOrXzCTjE
	 tQNVRxjFYPoSbTbuKbgsBxgcU4YKF9Fae2rAF2FRePGMYYgQrOGHsnBxBKx0d1krvAwUd
	 vRWgWvveFSoCDdaE/4pEera/kQJ/VMOfIJ8WC6jbzsgNM96xUKvxvNjjUtD+97ve9ES6G
	 DBEIGmqro1tzZuQy1IsjtjYHGo46810/GYdUr6to9D14c12w/qVSkT+OQp/MTRKPq8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236990;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=PsBW5XUaYv/mCixI0zBjwYJEQdiKtPwrpXi7oQmFYlY=;
	b=2sHZmipEaMZSVMjANapGBnyJRwimmN6eSKY406YViM+y9CmgO7lXujZyWigGyZH2it5b
	 3Ny0oGvi8NW2ffYhjS0VoIQvcqpPqtgVwl1E037M6EyNmE7zyBoJYwEbdLa6nYTX0jfWP
	 yHChGGHARuB1YuNgiRUqpVOCVnKiaqg2CbTx/bpwkxCFGQkve5tA6JbjiAXchY6plXp9W
	 iIrjO+x8X2rMX3pCU/ySIvEe5fR8YwIe14dQj/scvfS87+9S/ml7tDDvYBbBd1rDyF3io
	 CyRWAuLqkUfFEyboZEXyIaHw9Ygc9uo7KPdBoKzVTjoH7qzh8ZUhgSAU112frCNfBZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h9tZlUDx;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4540360A2621;
	Mon, 14 Dec 2026 08:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4540360A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h9tZlUDx
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d38b425;
	Mon, 14 Dec 2026 16:29:46 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tyrel Datwyler <tyreld@linux.ibm.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: ibmvscsi: init event pool before registering the CRQ
Date: Mon, 14 Dec 2026 16:29:45 +0800
Message-ID: <20261214082945.2497672-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa273ac110a03a1kunmbe0364b7190307
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUlIVk0aQk8fT0xITU4eTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=h9tZlUDxALUXWPF1J0FlhAZv/PDmqBI/ohsbo6em45vXyfHqnXJbq9X/xrte4jrLwgmpwdXWFb439DhgGqpgdTuKc7QCIDNpxN+OttFndFG5+ch6s05gTrTMDduU2yy+d1R0ZV7LJeJPNp3tbH8UTHXoltH69lNPV0l5iHaWNEs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PsBW5XUaYv/mCixI0zBjwYJEQdiKtPwrpXi7oQmFYlY=;
	h=date:mime-version:subject:message-id:from;

ibmvscsi_probe() registers the CRQ and enables its interrupt in
ibmvscsi_init_crq_queue() before initialize_event_pool() allocates the
event pool.  The VIOS partner may send VIOSRP_CRQ_INIT as soon as the
interrupt is enabled; the tasklet then runs init_adapter() and
send_mad_adapter_info(), which find the zeroed pool and hit
BUG_ON(!evt_struct) or dereference pool->events before it is allocated.
Allocate the event pool before the CRQ is registered, and release it on
the later failure paths.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Cross-compile-tested for ppc64le on v7.3 (c03c1a14507d) with the
default and W=1 configurations: no new warnings.  The patch applies
cleanly to v7.4-rc6 (292ac9b693fa).  Not runtime-tested: triggering
needs a PowerVM/VIOS partner that sends VIOSRP_CRQ_INIT right after
the CRQ is registered.

 drivers/scsi/ibmvscsi/ibmvscsi.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvscsi.c b/drivers/scsi/ibmvscsi/ibmvscsi.c
index 609bda730b3a..43d19be3d728 100644
--- a/drivers/scsi/ibmvscsi/ibmvscsi.c
+++ b/drivers/scsi/ibmvscsi/ibmvscsi.c
@@ -2265,15 +2265,18 @@ static int ibmvscsi_probe(struct vio_dev *vdev, const struct vio_device_id *id)
 		goto init_crq_failed;
 	}
 
+	rc = initialize_event_pool(&hostdata->pool, max_events, hostdata);
+	if (rc != 0) {
+		dev_err(&vdev->dev, "couldn't initialize event pool\n");
+		goto kill_kthread;
+	}
+
 	rc = ibmvscsi_init_crq_queue(&hostdata->queue, hostdata, max_events);
 	if (rc != 0 && rc != H_RESOURCE) {
 		dev_err(&vdev->dev, "couldn't initialize crq. rc=%d\n", rc);
+		release_event_pool(&hostdata->pool, hostdata);
 		goto kill_kthread;
 	}
-	if (initialize_event_pool(&hostdata->pool, max_events, hostdata) != 0) {
-		dev_err(&vdev->dev, "couldn't initialize event pool\n");
-		goto init_pool_failed;
-	}
 
 	host->max_lun = IBMVSCSI_MAX_LUN;
 	host->max_id = max_id;
@@ -2329,7 +2332,6 @@ static int ibmvscsi_probe(struct vio_dev *vdev, const struct vio_device_id *id)
 	scsi_remove_host(hostdata->host);
       add_host_failed:
 	release_event_pool(&hostdata->pool, hostdata);
-      init_pool_failed:
 	ibmvscsi_release_crq_queue(&hostdata->queue, hostdata, max_events);
       kill_kthread:
       kthread_stop(hostdata->work_thread);
-- 
2.43.0

