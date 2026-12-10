Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915844;
	b=yWZxREubZwauyjZQUW9qC9eyspgnn1Vj3tFjeHF7FbMZDbKJQ5HrW5SmTrPN3XfKhEW5
	 HlrlGB3AGjO2Aei3xhXVFPUCrct0Ug8M0DneSKJLFrp/37Mf5hQMRxYuUlMgP8xobTx5T
	 2dTVlzK9g2OaLhWReWwBUDXyyjNEwoxd6xMfmY83FKkvzr0/igZQWQkMte9GMQFA06DZh
	 uDH5He8f7RQpooQxkRtbTAekAH297Hm/mXmpnJggJgjDuZDRVQ/raCoAYfC/NRbecv6uK
	 lJDXFnK9DggTybSzrjdn0v5/itaPRD56R56beQUvM7Is/AcCHhKooc1wX0XRh4JX98Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915844;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=62zM/8ZSYRUj1xBKWtin7kW+A3vcicRhmLQXyIgS6+A=;
	b=Ha5qcLrFmaHBhYeXzJ26faFgRmWj7P0Vx3G7vc4y4Hb2c/m/iU+iyEMIRuFfhOVQb1yt
	 TqwV2RPeVBZj2xtr3X7IasSKiBN2LdMHUfTtrT+GkbrX9bt13jFMxnorhHrGLZMhB5fhM
	 M8YksahDLZAOlwZsJM6kQHvfAWWCnsFm8i7OMJXEgxWVtMMhfiZNaJ53kGgbjwK2MhWr0
	 efnJco4PDaLT2yXU1U8iQsaZ8xAkFizP6iibbrTGz1wxdoeVuyVEmRo2sqTP+etvisjGh
	 7ncbBhMEJzBXrOxd0qFtg6FvDi9XtRt1rJdXlA6TgELUTV0zRivPfeoi4vqloH09QHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=V0dp1NWz;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637B1606A336;
	Thu, 10 Dec 2026 15:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637B1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=V0dp1NWz
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079a9b2f;
	Thu, 10 Dec 2026 23:17:18 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: kashyap.desai@broadcom.com
Cc: sumit.saxena@broadcom.com,
	shivasharan.srikanteshwara@broadcom.com,
	chandrakanth.patil@broadcom.com,
	james.bottomley@hansenpartnership.com,
	mkp@kernel.org,
	thenzl@redhat.com,
	sasikumar.pc@broadcom.com,
	megaraidlinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shuwang@redhat.com
Subject: [PATCH] scsi: megaraid_sas: Fix potential double free after command allocation failure
Date: Thu, 10 Dec 2026 23:17:17 +0800
Message-ID: <20261210151717.428861-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26087bcf003a1kunmc8e1c74b9a55a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSRkdVkwYGE0aTUoZTEMdQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=V0dp1NWzGSaOYzN6oKgWjR7LkUJ0nZiNXVhvp5CDE0GHqz+7tGa2FRESQdywY2N/5V8w4MO+k5e3736+wNY351AicYfHobx0ZKIEMwxVRZbnwDfppjxnDTrrBIC2T2hNxa7Uop0ztopSiSCEOc9BqlfSeylWqjIu7N9Va7Y6JGg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=62zM/8ZSYRUj1xBKWtin7kW+A3vcicRhmLQXyIgS6+A=;
	h=date:mime-version:subject:message-id:from;

Command allocation rollback frees cmd_list but leaves the pointer set.
The caller subsequently runs megasas_free_cmds_fusion(), which walks
and frees the same array.

Clear cmd_list after the local rollback.

This issue was found by our static analysis tool under development.

Fixes: 70c54e210ee9 ("scsi: megaraid_sas: fix memleak in megasas_alloc_cmdlist_fusion")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/scsi/megaraid/megaraid_sas_fusion.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fusion.c b/drivers/scsi/megaraid/megaraid_sas_fusion.c
index 056cbe50e19e..5fc79b9c2976 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fusion.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fusion.c
@@ -611,6 +611,7 @@ megasas_alloc_cmdlist_fusion(struct megasas_instance *instance)
 			for (j = 0; j < i; j++)
 				kfree(fusion->cmd_list[j]);
 			kfree(fusion->cmd_list);
+			fusion->cmd_list = NULL;
 			dev_err(&instance->pdev->dev,
 				"Failed from %s %d\n",  __func__, __LINE__);
 			return -ENOMEM;

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.43.0

