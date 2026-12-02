Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189666;
	b=HBT/WbJnx7x4vMtDnLk0pX/TgKMbdC47DOdnU6j9r8ErVblvkC/FtMlpDalZ2VsCVKd1
	 9u9hbmov+A2QBAyI8p4IgxpVwp5hSBC9KhIs5Q44jl7MAaru9VvyQAnFPcIdDqjCUJ/aT
	 3FNgrqO1ALLxIOGdo77TD37lloTXpPKcS2tat0J1KlMUxetwNaXYGDnMUq3wuYBOEwG+n
	 pSWYiBNc7IfD9zxcaksaU0htywofpZfX2k90hzMeOe+jGj3+Sp9EkaXk81mp7ux0h62vW
	 ejG9Ew9tAwQK9cIH+wUvMYr8hDvZXTGUDH1nvWfOAzDpZPlBzhHq1PqL+39nBzOZnQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189666;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=VFqz0boNSb/qLOIlKdjIenYZWkh51UUWG0kL5dQLaaI=;
	b=qjyF0SnF5XKXt0HZYAxfSP6x2xz86TYsXY4NHtNjnTLmGDKnfnUUy/dnV5BCnA7e8JKI
	 b75U56ehAX4HF6f7bbMav6ZF+7FP3WbN38q9DJ5A+MeNWsMze14ApSwmjnlHNo0mo+89N
	 6xgOahzwN83hhxWN+arpkcL+868SRYuTA1ZRtA1P8MWDqA63Sy0oddXY4TH7TyDhLVPfh
	 UgHcZB1ZwAjs17S3rSEO9W/NdTkjl1CsH7vGlrs6Pig1EmDMBI9UsrD+SvWZ6uR7/ZcgD
	 tt8n6+PxMlMFFhLKyG8Yu4OV6v91CVC4vnsR4Ciu42vQPcsqUKYV32eoibINmZb/TKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ldFBdq0C;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C885606A325
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 05:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C885606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ldFBdq0C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=VF
	qz0boNSb/qLOIlKdjIenYZWkh51UUWG0kL5dQLaaI=; b=ldFBdq0CFGv+DGdKJP
	U9PoYAPpiftomGhfFnUNsct0mMI274/3JShpIYKxIMbPFaPgPHQwkwJhGmKvlkxI
	qyDwEyj49UdA5xo05WrNOECM7R6dMwjPyuYAfEO1ecKvYmxJVSsFOUmiTTwR9Zid
	YP4sM5zZS3vavTmmjvbi0vZqU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBX3uXLrQ9rDSO6IQ--.5158S2;
	Wed, 02 Dec 2026 13:34:04 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] scsi: qlogicpti: Unmap QLogic registers if status mapping fails
Date: Wed,  2 Dec 2026 13:34:02 +0800
Message-Id: <20261202053402.4055950-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PCgvCgBX3uXLrQ9rDSO6IQ--.5158S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr45KF43Jr4kGrW3Ary5Arb_yoWfXFgEgF
	409Fy7Aa98CrnYk3W2vry8A39xZwsFgFnxXw1YvF93uw1UurnFqryxZFWrWFy0gw48JFWD
	Jryv9rWfuF4fXjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_D73DUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gw9q2sPrcw+vgAA3x

qpti_map_regs() maps the QLogic registers before mapping the PTI
status register. If the second mapping fails, qpti_sbus_probe()
leaves the first mapping unreleased.

Call of_iounmap() to release the QLogic registers before returning
the error.

Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/scsi/qlogicpti.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/qlogicpti.c b/drivers/scsi/qlogicpti.c
index 098916061835..5d79e52fdb47 100644
--- a/drivers/scsi/qlogicpti.c
+++ b/drivers/scsi/qlogicpti.c
@@ -729,6 +729,8 @@ static int qpti_map_regs(struct qlogicpti *qpti)
 					"PTI Qlogic/ISP statreg");
 		if (!qpti->sreg) {
 			printk("PTI: Qlogic/ISP status register is unmappable\n");
+			of_iounmap(&op->resource[0], qpti->qregs,
+				   resource_size(&op->resource[0]));
 			return -ENODEV;
 		}
 	}
-- 
2.25.1

