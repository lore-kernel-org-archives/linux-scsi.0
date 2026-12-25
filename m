Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187450;
	b=JA0/XubXVAfzphBZBs9h63FMkUYjtEg8Zt3UnkVST+zcP9gha9bMR5OuLHvuJy9nYQwE
	 6XI0wOuavPOOhaR/MYtFZbQ16SDMFpxKj0wePnNUToS5eJrR6gcaufonzKaLRx7JsJGm8
	 pwHGSbujRrmRj9e6cgWb1KIenCTUjREgESPdPsj8nVwdwxszP5Q6M1bhaANhmJKjnQP1z
	 WX5IZKohyYZZe4H6NHDA34Mqaxu4W9Nk2d8C5YGEHf3KXg11yHfo56wyUGua+rg+S6TNL
	 zb5WU/oB43iFsmM3SDyTxz7YLpbR+OLnzIFddd37jNFDWRcmTNke8Xqx+EVgZmJCBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+M11hpv4D/4ValJPSPR8rTas9vY8KSjqWm5nj9Zqqec=;
	b=uSuTEAje470AYptvKC0bbnBe5+WZV8O+aXcPzy9PtmGl50B0MLRsxcb/bOg4jqrdMrrM
	 MmrDjETdQrYLbhtRN+h3IPOAaD0YeqWXdTnQD17jj3v2UHpS7ZJRDF3NuzTlhJDpvzvcQ
	 L5BuCb75B0s5pipC337WtzVjt2y4E54AQFHjVjnpGsUOi+fgF2VI1rtGlE2T2+7taAmuk
	 eQBsFLinhReany8eZHDoVLyrsbXBvRRT906BRsFVw/EP01Uc7yTQS+FOQaCd1aPzu0A9b
	 hmuxSQf9gIM4CoOJts0mn5+/Nlv6EbUFxMusRlYsQ68iEIWU21FtwrV3ArkeBQQ4hAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOtSJMzB;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45A5606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 08:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOtSJMzB
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f76bb5e893so26214835ad.2
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 00:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798187449; x=1798792249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+M11hpv4D/4ValJPSPR8rTas9vY8KSjqWm5nj9Zqqec=;
        b=KOtSJMzBPxNPXqALpUFmjQq9GJc8Ap739HQaDRqP8KRA+OyxwUzOloj0ln7FVfkvZd
         gKNAejdLqYRXum5QDb4XS+E/eebSN0eo9xf2dTZW9ztnYaya+ZXgaDGOsThoXKRq6fw0
         UONAzJ0V3gCNwgiOe8yxeYvtjhxYUJhACzDazvGIvtggRSWM/CKreljBIXUzuAckFhZr
         0Id+AtPXhwH8mser8RKQpl4G/95SHcND+J8WptkP6yJj+XFsQw38Sm+8DYJNMpIM1sGZ
         8LAQUQ1mIW+ly4aM5VPUMVb86DDqHYdvvk1dtBfujLGWXPvb3fYBQ25cGJLEqp8uqfbp
         MGJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798187449; x=1798792249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+M11hpv4D/4ValJPSPR8rTas9vY8KSjqWm5nj9Zqqec=;
        b=ISu2GZZcOl8dcqAlE/6y2dDHp0ToKduWXbJOH5vKpfhGlRQQLejpEOuOh2v+oaHok9
         eVgtenpk7tXWKbuta9yg+i5eyd0UN0zF2TvCH3Obedy7ou8HJYGaQM2H5wI9fknySjAl
         30ORENJv043jtquB4MLTj+paGvEcY1lK88U0ZfdYL/xR9EnHrFMPkZ2r2JRY5uKcZxci
         v76Q90NBuckG2JoN9hhGtnPF7+2f0a/WQcB5fWk0RYdalgJrTzLzaduh79r+vZ/gZopY
         yVmcr3Cub7RoSyAr5Vr7XNCotxXkkF6NM6zcdCjrI/nthU37r7zxo4x1os9/LtkEsOYS
         pIYw==
X-Gm-Message-State: AB4q+uHrIqLXP6gDkvvHvKEKGWyd+ya+PjYPlC9yYaV4ZaQoWmVhEVTS
	EQFVFm1sjrAm+c84iG9hi7Pe7or/bHakQTHHB7mrLY0l5wNzP34+MMr6OJ5nJro8yNU=
X-Gm-Gg: AZFdTZdlcSu7vY82ZII3eU2OeVq/4zq51oDQVZE393ngIuJ510YWDntT00FPAjg6+S9
	eX12ZX9euHa+QN7lchaf+Js7zimwwEIa9ZflTd+TvY3ypO+gGIDWCOwoTZbDfdJsYrqOmNX+gUE
	XaMnJMbn+NqVs6SLjFNSrTq+mSniuocBaK/D7+++sRBnOR5PMgTpFD5pftZakEVM1oggpXQeTqV
	x9s5JZiq70K/05/kn1Wpy59nLaZlZu5nt7t5nN6JCwDFic2IdHz1sY2c6kHasfRnqfHCvrabRf2
	vvfNsp5ONIyxkWUWOBoSGndZv/QuPr6vtm0B+8J0Lg5aw/V2gnWyJj5JD+qY1qosaNXczgBtGnu
	0iZvqjZbmRCmUtyJRprXXhh0uFynGk/p97c0GkCZsH2Nam+8FhQB5jyw2V9PJYzqIUDXaRjU9Jr
	HoC1yfZXWXNvxiFxlYxM8suA3P1CzKnxoC7y0crzDMgNdPvvrsJ6AJvYmaPGnSAQe4K6Oj+lRjf
	yAuG4tIGGYcZpP4NTuKxnPC7syTv3xxyAXAtAcL7ypZF5TWUzfZuuWMWYBWFa/HL9SAZ5yQTa0I
	CttL6+nilLauwTykK3ThPgo9rc9HGnDRUQyV0pVXsWXKKczq2YNNBgp2yBTfie90+se1hTwAxWE
	US5ItOFE=
X-Received: by 2002:a17:903:1a4e:b0:2f7:349f:a75c with SMTP id d9443c01a7336-2f77210b78cmr94670945ad.7.1798187448995;
        Fri, 25 Dec 2026 00:30:48 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm108476245ad.29.2026.12.25.00.30.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 00:30:48 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: brking@us.ibm.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH v2] scsi: ipr: Fix host_lock and ipr_driver_lock ordering
Date: Fri, 25 Dec 2026 16:30:46 +0800
Message-ID: <20261225083046.36563-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <sashiko-outbox-288052@kernel.org>
References: <sashiko-outbox-288052@kernel.org>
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

ipr_halt() takes ipr_driver_lock and then each adapter's host_lock, while
__ipr_remove() takes host_lock and then ipr_driver_lock to unlink the
adapter. A reboot racing with adapter removal deadlocks with interrupts
disabled on both CPUs.

ipr_probe_ioa() adds adapters to the list under ipr_driver_lock alone.
Unlink an adapter the same way, before taking host_lock for the sdt_state
update.

This potential bug was found by an experimental static analyzer 
for concurrency bugs.

Fixes: e83b47309f73 ("scsi: core: Drop Scsi_Host.default_lock")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
v2:
 - Update Fixes tag to cite e83b47309f73 instead of 1da177e4c3f4 
   as suggested by Sashiko AI.
---
 drivers/scsi/ipr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/ipr.c b/drivers/scsi/ipr.c
--- a/drivers/scsi/ipr.c
+++ b/drivers/scsi/ipr.c
@@ -9711,12 +9711,12 @@
 	if (ioa_cfg->reset_work_q)
 		flush_workqueue(ioa_cfg->reset_work_q);
 	INIT_LIST_HEAD(&ioa_cfg->used_res_q);
-	spin_lock_irqsave(&ioa_cfg->host->host_lock, host_lock_flags);
 
 	spin_lock_irqsave(&ipr_driver_lock, driver_lock_flags);
 	list_del(&ioa_cfg->queue);
 	spin_unlock_irqrestore(&ipr_driver_lock, driver_lock_flags);
 
+	spin_lock_irqsave(&ioa_cfg->host->host_lock, host_lock_flags);
 	if (ioa_cfg->sdt_state == ABORT_DUMP)
 		ioa_cfg->sdt_state = WAIT_FOR_DUMP;
 	spin_unlock_irqrestore(&ioa_cfg->host->host_lock, host_lock_flags);
-- 
2.46.0

