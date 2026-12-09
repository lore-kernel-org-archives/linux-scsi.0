Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816041;
	b=0Y3uGUDOHX1fQ9S0bG1rGI7+LPuNEXm7GT7sIkeYtJiTEkGZ7kxkyDqcO+mwUZ6oYu12
	 5MdBsgh2HDGnxWmTyYdqojif9GiEGPdY+XwOKeIsfqzq+NsyPJeG3iVtn7B9Ksq9g7s/f
	 7GzYmLBeOCxzenOUjTeXLFY7r2UL29XYHTqIdSd5Zpvzb73zb5MC+mCaWIFNXd8J7QQAY
	 PiDzJKVjw9Y0AtbmzCkm7amxFYrAjWIwNEInKoc3orqefUcE4KkUe0mPu2UVwwpJht82e
	 yUbP8tC6zd06jrHPy7/DiY5PhVxyi6LNayiuxAzru/GvaKCbtI5bye+wWodrLM2bFtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816041;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=HAfEce5Br6zxMrOPEmC3A49vXnc9Rwlwn/j1MTSbvec=;
	b=NQOzkbVHrKZcH2YvpInSbDNnKAv1QFFqb82XChzezKL1PZFs1kt+QlRGcucY4bRijftI
	 k5BEqNWRqHNPkhQMVrnYDJCPc5D4zVKN1ReDEO2M/EesYZYDCRYmoPd0ebYQyj909ED5T
	 5is4guh+2utnGaAtle6LXoBr1ZWzQnEeX+2o4nG198eLFYO8EN7dEXgrlJOaKsHkcJN36
	 dvWeiBWy9tKfwG41bAsfRXb/OmT8ptacbDxlknM/3aik/1kJ0ya2nG9UQtA9G/b2wioT/
	 oVUOl+AQ4UBEZuH4xD7vHmfhJx+r5G2pVDuBblGlzBVGWtVwUHkhBvmrwuRylplO8oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SLgFmSWi;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4032D606A684;
	Wed,  9 Dec 2026 11:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4032D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SLgFmSWi
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=HAfEce5Br6zxMrOPEmC3A49vXnc9Rwlwn/j1MTSbvec=;
	b=SLgFmSWigCi3ZY+m1EVUUO68Av7xirnjaIuiJl/YJ8+6yLjgTIl/5sbI6Y2zn6YdfJdQhwbOr
	CqGsha2Znj5pmxe7gbIIDvG+uJv5WYzpb3o0bS+uQuykVS4TyBQAsmou50tgW8GGH7mDWzLh43m
	znrJpailV0LrkYi6WZhfunw=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jktwY5GClz1cyQm;
	Wed,  9 Dec 2026 19:32:13 +0800 (CST)
Received: from kwepemr200010.china.huawei.com (unknown [7.202.195.78])
	by mail.maildlp.com (Postfix) with ESMTPS id 3578540572;
	Wed,  9 Dec 2026 19:33:48 +0800 (CST)
Received: from huawei.com (10.50.85.155) by kwepemr200010.china.huawei.com
 (7.202.195.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 19:33:47 +0800
From: Guo Shuai <guoshuai64@huawei.com>
To: <mkp@kernel.org>, <hare@suse.de>, <michael.christie@oracle.com>
CC: <linux-scsi@vger.kernel.org>, <target-devel@vger.kernel.org>,
	<chengzhihao1@huawei.com>, <yangerkun@huawei.com>, <yi.zhang@huawei.com>
Subject: [PATCH] scsi: target: Free per-CPU stats in the dynamic->explicit conversion path
Date: Wed, 9 Dec 2026 19:23:34 +0800
Message-ID: <20261209112334.526791-1-guoshuai64@huawei.com>
X-Mailer: git-send-email 2.52.0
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
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemr200010.china.huawei.com (7.202.195.78)

Commit 9cf2317b795d ("scsi: target: Move I/O path stats to per CPU") moved
the I/O path statistics out of struct se_dev_entry into a separately
allocated per-CPU block, and introduced the target_free_dev_entry() RCU
callback to release both the per-CPU stats and the entry itself. The
regular teardown path, core_disable_device_list_for_node(), was converted
to use this callback.

However the dynamic -> explicit conversion branch inside
core_enable_device_list_for_node() still frees the old entry with
kfree_rcu(orig, rcu_head), which only releases the struct se_dev_entry
itself:

        target_fabric_mappedlun_link()
          core_enable_device_list_for_node()   /* conversion branch */
            ...
            kfree_rcu(orig, rcu_head);

The replaced entry is always created by the same function (during
demo-mode login via core_tpg_add_node_to_devs()), which allocates
orig->stats with alloc_percpu(). Every conversion therefore leaks one
per-CPU stats block, and the leak accumulates with repeated
admin-driven conversions.

Free the replaced entry the same way the disable path does, through
target_free_dev_entry(), so that the per-CPU stats block is freed before
the entry itself. Move the callback above its first caller at the same
time.

Fixes: 9cf2317b795d ("scsi: target: Move I/O path stats to per CPU")
Signed-off-by: Guo Shuai <guoshuai64@huawei.com>
Cc: stable@vger.kernel.org
---
 drivers/target/target_core_device.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/target/target_core_device.c b/drivers/target/target_core_device.c
index c5d5d6a91fee..bfad623f4ce3 100644
--- a/drivers/target/target_core_device.c
+++ b/drivers/target/target_core_device.c
@@ -313,6 +313,14 @@ target_luns_data_has_changed(struct se_node_acl *nacl, struct se_dev_entry *new,
 	rcu_read_unlock();
 }
 
+static void target_free_dev_entry(struct rcu_head *head)
+{
+	struct se_dev_entry *deve = container_of(head, struct se_dev_entry,
+						 rcu_head);
+	free_percpu(deve->stats);
+	kfree(deve);
+}
+
 int core_enable_device_list_for_node(
 	struct se_lun *lun,
 	struct se_lun_acl *lun_acl,
@@ -399,7 +407,7 @@ int core_enable_device_list_for_node(
 		wait_for_completion(&orig->pr_comp);
 
 		target_luns_data_has_changed(nacl, new, true);
-		kfree_rcu(orig, rcu_head);
+		call_rcu(&orig->rcu_head, target_free_dev_entry);
 		return 0;
 	}
 
@@ -421,14 +429,6 @@ int core_enable_device_list_for_node(
 	return ret;
 }
 
-static void target_free_dev_entry(struct rcu_head *head)
-{
-	struct se_dev_entry *deve = container_of(head, struct se_dev_entry,
-						 rcu_head);
-	free_percpu(deve->stats);
-	kfree(deve);
-}
-
 void core_disable_device_list_for_node(
 	struct se_lun *lun,
 	struct se_dev_entry *orig,
-- 
2.52.0

