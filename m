Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519482;
	b=beuVn0ofgu1pBk9np1eg0JkpZ2rH/UsgrYU5/jKj0r4AO084cXJSvgO2vCekkXyIKcVX
	 OrzVJDzA8kqsfTLRlJ3z0FR3GBzj0CIvdulo30IeC6e/fmjOGsZXQ8q6fJnYEqrB05RGv
	 ghcySTvG3kt5Kr/1q0a79NX1nGSw91BqUGTW1lpyyv0wyRQBlf0qge8ESvpykfYFLB13k
	 CdUOYFd+Qf7G6cQAEwy80niCRyrcVqIblLmn6PGN71wOhcZLFxpHrWiaMO975UMo+SxyD
	 Oy/MSqnZqklGUVCk69lVE/g/pB+JpOw3Y5hQjmV+MjhDR8KQrbeST8scueX1FhGE1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
	b=a0qZ/hnqJujDSax5TBLS8mHZ5tfEwQbvrWCgLaK1wQ1rzkX0CNuVgftzvPtYSTpD1DTK
	 ElcOCONonNs56vc8YSC4tk/gflwVegFWjuNA1Un3Y8QLzmhKm3YTGem5DdH8BrJlHythN
	 SNVOOow5uiIZftAHWHhasff8IlDW/SIcNbd5rohkRC+1w959ELqs9hXH5JjwSdclfwp2W
	 1f+h+uyvt34rX3S5BBWeDsvfs+QkxzaKFZBaMYO1tvlxHw2cLZDwJQIJLqE/HIgN6YrKn
	 xDGLXkUOxCovHQBOJ32F7BYkoI3wQE0jxEaPsCD+TT8m9KUBlACvFx8AYw2Xj3YwluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4mVRG;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E394B606A335
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 04:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E394B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4mVRG
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso3875501b3a.2
        for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 20:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519481; x=1799124281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
        b=0dE4mVRG7UFH/RNABN+l0ZX2XByb/rW6LMsWzXbCRqIBS4XNkmOEl++GYRILNy6Pz1
         7et9Ide2MSPXDKx9NdOwa+Pxb/eVu6jagK63wZv3pZmViB4gBYxcIcgHJJnAkaTUzLT9
         LZTpCe5tgVuCL2JhG/nklCcHpSFzBRELXXqfh+K56wBp7QcpC8CfktI8L4qVBp8DCR/2
         RD6Q8hVC1ghr4p2MEOm0d9c2iqA2/Wr333sXMQ+tA+/5ThYnhlvntCiev1odmlBkMymH
         +QGdsjNY0BDu3Np/eofRllT2I8i0xesFnU18L9KA290PqiRWWD747k1gZvRkBfZ+4BBh
         l4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519481; x=1799124281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
        b=drMIYzcsvxLJoQwUTNmCJ2lwGHxbVgUppH6EgYCJGzvayVg1fQ9RLP6bQIcvGj0q3/
         S/6XU3eYXMLn1iuTtp7mRWr+p6TpS/2rq+e3nfr6Ey2OZ/7/eoUyUG8EK8c3Z2D6+3jB
         F3j+eeD8Sjn7zDrad4jwMtCfj7/WKghsoF60QbDlAjH8sc2ZqGk2yBBFzQJqw9RRD4pZ
         1jAMXaR+K4zoAadAxVaYn0wGRh8rLR3ozqH5/Tbr8B7FpN3ECfKGWkSVIOK8BMVgluTM
         Ih/CDXvzYD/dZJqopcjOBd6CDtiD5cKjwwAvMVVkdNXIJXWV1+ZFtJRlomCwcxbOA6es
         fUIQ==
X-Gm-Message-State: AB4q+uFI1vBbWqcGg7BYkwHMAsy0NluxIh65/yCWLe4ULXlQ9IPH3ze1
	E2vLT1fJpr5fZUHOwUIwC2ej4vO1sB30SqU+mS8oyyUR9F8QjRhZr52W
X-Gm-Gg: AZFdTZfXMGSEy/vq2EksqrnOJQSi7a4zx2EfT8puumU1qq4//aNsy3+XhjI6ITeCb9q
	yyIzee+brB+xPcw/1PMdBLXoStd7xPGODN87003baSlfv0ePx8jm36fOotivrd1r8+jsEhufwhX
	WJzgj7goS+ihJdQhOdZzzQMw6bCHBwaDEKJhkwHwPLXbYpj59NnG8r+eRwnfJug/51zC+7Ru8Fp
	a4vxxdpGlp3WGmody1wgX7gdljyfOkEcopkgTLmdrCRfjrUbtBYu4i64vGpZ0LvSLqX/HJgqPHX
	jKV28PHXpQYpxAtayToTWWIuS6dA9Z4aPukiokPflU+xlaoaBc6Z/YtTEACcKSehWogiSeOSsuw
	SoD1uXHlqgd8abx+k1iSMnXgIu2OY06bpWtBzCGvXdeqc4oN7hpHwlLjLwhSmsc039Dn5sXHAgh
	4Q48CwdYOoXr30qWP64CtMsJqcwZcdqyYSik2hbMk7lGkkZmxsOICegRlgpQJtqk0VqWYuGe3wk
	TDcwoE0O1ksVdOYsD0Fwgb3uKHQ946LApoHrfyVWgltJ43P+WHSo0dfSPk8BCubN4mEK4DaRuDK
	GP10gfCq0CFa4sOUikbd6QvHCauHIzS7LWROFMH9SEaCyh47UNGQ2sBjEm4=
X-Received: by 2002:a17:90b:3f8f:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3bbbaeb8431mr18318386a91.1.1798519480789;
        Mon, 28 Dec 2026 20:44:40 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm33934425a91.11.2026.12.28.20.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:44:40 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: pscsi: Avoid use-after-free in pscsi_detach_hba()
Date: Tue, 29 Dec 2026 12:44:35 +0800
Message-Id: <20261229044435.197331-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In pscsi_detach_hba(), scsi_host_put(scsi_host) is called before
pr_debug() dereferences scsi_host->hostt->name. If the underlying
Scsi_Host was already removed while the passthrough HBA held the last
reference, scsi_host_put() frees scsi_host and the subsequent pr_debug()
triggers a slab-use-after-free when debug logging is enabled:

  BUG: KASAN: slab-use-after-free in pscsi_detach_hba+0x73/0x100 [target_core_pscsi]
  Read of size 8 at addr ffff88800a35c178 by task rmdir/99
  Call Trace:
   pscsi_detach_hba+0x73/0x100 [target_core_pscsi]
   core_delete_hba+0x62/0x160 [target_core_mod]
   config_item_cleanup+0x8f/0xf0
   configfs_rmdir+0x35f/0x580

Moreover, scsi_host_lookup() only holds a device reference on the
Scsi_Host and does not pin the low-level driver module, so dereferencing
scsi_host->hostt->name is unsafe if the driver module was unloaded.

Log scsi_host->host_no before calling scsi_host_put(scsi_host) instead
of dereferencing scsi_host->hostt->name.

Reproduced under KASAN by detaching a pSCSI passthrough HBA after
removing the underlying Scsi_Host, and verified clean with this fix
applied.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/target/target_core_pscsi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_pscsi.c b/drivers/target/target_core_pscsi.c
index 399dedd..ecae1fc 100644
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -76,12 +76,10 @@ static void pscsi_detach_hba(struct se_hba *hba)
 	struct Scsi_Host *scsi_host = phv->phv_lld_host;
 
 	if (scsi_host) {
-		scsi_host_put(scsi_host);
+		pr_debug("CORE_HBA[%d] - Detached SCSI HBA %u from Generic Target Core\n",
+			 hba->hba_id, scsi_host->host_no);
 
-		pr_debug("CORE_HBA[%d] - Detached SCSI HBA: %s from"
-			" Generic Target Core\n", hba->hba_id,
-			(scsi_host->hostt->name) ? (scsi_host->hostt->name) :
-			"Unknown");
+		scsi_host_put(scsi_host);
 	} else
 		pr_debug("CORE_HBA[%d] - Detached Virtual SCSI HBA"
 			" from Generic Target Core\n", hba->hba_id);
-- 
2.34.1


