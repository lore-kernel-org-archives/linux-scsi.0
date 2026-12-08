Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727041;
	b=FTJ2F9vd42TDOkdym2rMWkifIrbJc6vInOh7ejw16tK4fDIkVTMyK9UxET2Ebl7IWcy0
	 5nBVfgO7P2Hs8PDApZYDdR17Bh3PJtIBVRVbCKVnnLcrQTK9Z8Q4gef/qs4WqlE/r3GJ6
	 QWxvrINMyFPJcvjhQnzaT5GhtMp8qfkesmq9PxHvka3xWDVWE0KOg+nil2srtF8fTI39m
	 ob+Z5ycesLdboBPr4+3/+dlDRdTAgNllYfPGrO2QZWT1ln/WeA8A660gcZ1JgVLaAxidX
	 l7VqJxOBzDkqpuRIvTE2QX+kYe0cuLaO/+CsRrgfmcfeFEMkTjxXmQMOaNUsg6+LEqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727041;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=H9Tp/wHWll43o1sp75n24Z4I9OZu9KtaBy1DErgY+RM=;
	b=cUxznOPx3ypAGuagLaGGQvBc+mBAnlf2wHypwrMOEKeyIeY3MEAhsbHNp0NvkYsH19Ak
	 Mw6bN6Gw7peG3W5yIo+98Hkq/9BGsKEkVkEtEAGpdxn2DM8rMY5vIsHd/pFdZl/LgqLJL
	 KNGurugsCoauwFJ16AafHkEEnf38WRdoaPkb7b/seKPrmIeNJEdUj/vS2SmLaddfBsXdZ
	 jB3Bh8DZDYhnvRhypwhO5/+dRSWFrin2vavnVhGHlBSkKzuxFEPs5u5RhTnSF5Zmvs0uC
	 LuqRilBQkEs2GXzi1MQcoaL8/bIy6o6/7r/7MfoekBvrFglqu36naTgxREIoWoZSX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="GU/SFmeK";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8413A606A32D;
	Tue,  8 Dec 2026 10:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8413A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GU/SFmeK
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7027bb976;
	Tue, 8 Dec 2026 18:50:36 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linux-scsi@vger.kernel.org,
	sathya.prakash@broadcom.com,
	sreekanth.reddy@broadcom.com,
	suganath-prabu.subramani@broadcom.com,
	ranjan.kumar@broadcom.com
Cc: mkp@kernel.org,
	James.Bottomley@HansenPartnership.com,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] scsi: mptsas: Fix potential SAS port leak on registration failure
Date: Tue,  8 Dec 2026 18:50:32 +0800
Message-ID: <20261208105033.2810359-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208105033.2810359-1-liguangshuo@mail.sdu.edu.cn>
References: <20261208105033.2810359-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25546d8b803a1kunmfd553d0815f6e4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSh9KVkhJT0xOQ04YSR5NGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GU/SFmeKXXDT0+LrLIN1wxg5gVmBU/uLVWZyjMClhVfzxGSi6nV1qwOtVsrI9++rKTO1FjjJAqMHaZ+Pjw6sZfUozboJ9QtbWXDhP7fEBXg4yNWmFSHYhKaU17LNDVg8eZ+5JffmESqLH41B0BY6OHScOC7FcYarRptmH6q2F1s=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=H9Tp/wHWll43o1sp75n24Z4I9OZu9KtaBy1DErgY+RM=;
	h=date:mime-version:subject:message-id:from;

sas_port_add() leaves the port allocated on failure. Free it before
leaving mptsas_probe_one_phy() to release the transport device and
its reference to the parent.

This issue was found by our static analysis tool under development.

Fixes: 547f9a218436 ("[SCSI] mptsas: wide port support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/message/fusion/mptsas.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/message/fusion/mptsas.c b/drivers/message/fusion/mptsas.c
index c362f09a8c55..fc54089b41df 100644
--- a/drivers/message/fusion/mptsas.c
+++ b/drivers/message/fusion/mptsas.c
@@ -3191,6 +3191,7 @@ static int mptsas_probe_one_phy(struct device *dev,
 			}
 			error = sas_port_add(port);
 			if (error) {
+				sas_port_free(port);
 				dfailprintk(ioc, printk(MYIOC_s_ERR_FMT
 					"%s: exit at line=%d\n", ioc->name,
 					__func__, __LINE__));
