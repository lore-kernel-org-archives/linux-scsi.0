Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915848;
	b=Drc03D0GZrc7j9RIJvk54l9OTmgo7v04wSqCHuh297yrDj03qNXXx9iBD0gOzNXVF7W5
	 UkpywwzwhSrs/ERPSPDsIIGwhipzQTr8KPNowrma2f7/nb43kwvNLSTxbsY9XtfB82YYz
	 LFzwUPcefwgHknBk32GLHoJr20jLwrw1jjTNlQcNjdSEp7joei9mHyAjgT9QGVMjKTiWq
	 vq1zj0rQDaJo0cglTVoy/48XMrZo64UQl8zW8W7/Oj7MHhpVON5Ie5/WRiEM9/PmFy6uV
	 FdJJqHgwXSfBTj3/Rzbk1FxdIg7Y/455pCW8MlsBv1WPVWNngo1tYmoiFV80oroQUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915848;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=LyyHS94oSi+iKAEE4EG3DXgpnjMcXWcn8Pf+Yx5g948=;
	b=rCXI4KkWbJBtCzhYLZ4nlLJ8NMHqzJ2zRYkNm2ftqJAjYy6AYC5WU2tFUC3Mqg0Qd1VL
	 u3FWNhcndVS1AJxeFHxtCC8bs2cDBvBpMD7+r05EYh6wbSsWUixzWr7EfSczQJJDVs8P8
	 AekofRtbwn3VK2EJXaa51oIJsTPZEodO/OTV5YmWiLEtRsI7vWA9L7rrCu7MQJzfr2BCB
	 8sEFuXshYF6YsDzcYw0pVNycFuEna/1e9DuDbVWkWqg9fhbjAnZoU+m9ca6BykhbfqLVZ
	 ZTm1V5LETi4EVaGOQEnFjc+pLNs0K44iQNFGRLhPPtSYQJcKGuRHz16ew35m58zWfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=B1q8wWZj;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB004606A32D;
	Thu, 10 Dec 2026 15:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB004606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=B1q8wWZj
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079acbbd;
	Thu, 10 Dec 2026 23:17:23 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: skashyap@marvell.com
Cc: jhasan@marvell.com,
	gr-qlogic-storage-upstream@marvell.com,
	james.bottomley@hansenpartnership.com,
	mkp@kernel.org,
	arun.easi@cavium.com,
	chad.dupuis@cavium.com,
	manish.rangankar@cavium.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: qedf: Fix potential queue array leak on allocation failure
Date: Thu, 10 Dec 2026 23:17:22 +0800
Message-ID: <20261210151723.429074-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26087d32703a1kunm21691c979a56b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSkMdVhkYS0xPQ0tDGUpCQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=B1q8wWZj9Ic0ndcVmOMKPznUDN5IfY0rAGQkKz+edXJAE3z+3m3vkcRG2vyYHxniUgY1wQWdZfbeld2wS8qFyenJN0zXBUaoMlFJ/Sqk3XbuhMRBAQ3iEKxxmljt+/JXfZqF+WjKs0m/Gn3wPj6gray1E8Tm2Ze65oxD9tIqXg0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=LyyHS94oSi+iKAEE4EG3DXgpnjMcXWcn8Pf+Yx5g948=;
	h=date:mime-version:subject:message-id:from;

qedf_free_global_queues() releases queue contents but leaves the
outer pointer array to its caller. Allocation rollback calls this
helper without freeing that array, and probe skips queue teardown
after allocation fails.

Free and clear the array after rolling back its contents.

This issue was found by our static analysis tool under development.

Fixes: 61d8658b4a43 ("scsi: qedf: Add QLogic FastLinQ offload FCoE driver framework.")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/scsi/qedf/qedf_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/qedf/qedf_main.c b/drivers/scsi/qedf/qedf_main.c
index da429b3a4283..e8319922b122 100644
--- a/drivers/scsi/qedf/qedf_main.c
+++ b/drivers/scsi/qedf/qedf_main.c
@@ -3165,6 +3165,8 @@ static int qedf_alloc_global_queues(struct qedf_ctx *qedf)
 
 mem_alloc_failure:
 	qedf_free_global_queues(qedf);
+	kfree(qedf->global_queues);
+	qedf->global_queues = NULL;
 	return status;
 }
 

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
