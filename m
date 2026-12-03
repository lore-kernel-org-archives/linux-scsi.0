Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306134;
	b=kmPOSfNscF8sKv21zlnwvx6Tb2cuw3jiWLxcoaMNeq7X4TEtRkNKknucW8v8c8ttnfNd
	 YSKR+zClZPjIkkAW9DLI9/0F2tuE2fuk7rsWBMizMSfrp132YQucx818yq2NU7xhZdBnB
	 7A9qC1pf+DRmXZ/BJSlDYUJeAO1g2OB5JrhGXJHEFUI9NkyAyAU7fMnegAX7KCBwpr9ne
	 Sd5ybAD7xK09kYu7Vh/wrlapvUmJLKXk0xI3mh/cEhJUASKyc0GuwzCFSfZ8dkQ5UiEg6
	 40Y+mbMlXr4aOAjz3PkZ7HG/Or1j+7Iiq04l3duASfKzlWPWkpQRliGzoXoOZ7aE0Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QuoDaokpp6BPlWF32mB+PJXXU8fHU45tavz53FVGv2w=;
	b=co5f5tO0vaGSO5AB3qoOO5NfD0PHFv8IRGalkzUSEluifVV9EnUHtaxb2yqlRRRJxj+f
	 UxB9+dlFtNw5pAxMAqg3t9YyyXLbCoinv9Y59ixs7Z4rZQrG6msLNdTUWuu1ifwDRgyVd
	 VVQWG2c7gJqeWeajZvll/cFfO2vkXphNChd0eGhptGX+DSmzLUGFJfv6pSTqs6WfXDg8q
	 940mn38x1zeMYdIP566LX7807Xp850rMLgzwbj1OzzfXqTvKKZvlTAGe/j/RtbAD7+6RI
	 F0o9CQ6/8YrtS5a4rPJUVpMTeCZ0KacRBya0sGOZvrdH656e4zIuF78zEQ6ZRZqGgPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTnVH3Nr;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A253606A683
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 13:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A253606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTnVH3Nr
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2382bf051so7523635b3a.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 05:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306133; x=1796910933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QuoDaokpp6BPlWF32mB+PJXXU8fHU45tavz53FVGv2w=;
        b=mTnVH3Nrn9h7CpF+U2igtrbAcxT9D1RQldwRywytebOj1YhEMQx2g1CYHVoR+LzYLp
         m5cIsCrkjYDezbYDYLgO2SGAo1hhNg6HEr79Zac2BPvdm5Y1yKR5p3Z30V6WNaoVCcTA
         U/U8kwCptt+6G28HDst2Q0UNA5bruhwr7XOWpbxPAt85PgxRgXOGqM44F5uF27QHvw+y
         4cuSUGA76KOK4DiKFXnd/YGFj7D5ZeAN0CiqwUz7RJN3hKsE+7yzM8Re+hiO8D6Nw1yB
         IYLfM9VLRyKJOyrAjF5nQOVhiwBOwu06hFp5r66PPRtgws4tszDxxvGJJwang3wctlVI
         S+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306133; x=1796910933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QuoDaokpp6BPlWF32mB+PJXXU8fHU45tavz53FVGv2w=;
        b=XpXPybGzYB9fFUR+JFinG+RFIm5Q0IgHxuj6R8B/NK9f8/lsdbG+2iCs0NkLFa79Dd
         /IGSQWDbnTOypU7lH95opBN/ivsH+iWtNfYe9AZ83tvYixkwLfx+1yUuYjZuBua3pEK4
         UvPnylkMU1eil6Cov2dr1XUVZeqdzefseu1hMprDbVMAqVlloW0ciIKUjDP+KFdwOlmu
         f+O8kqDrLu9lqIO9VjBrW2ihbKMomxx19bN+k5zpPk+r/O4697cFveqzCMJ8Iue6gOcS
         SW9oCcyirv1GhM+1hiiP5WWBN2SldBl+NL/SX5/7LJM50sSkMP8n576A/uigSAUryD9o
         /9EQ==
X-Forwarded-Encrypted: i=1; AL+hErFLRNaEIHdN9zGPq/gH5A4vV6iiLmFteoSOk/4wDJJDGNoxe8QBGCbzolrn080sqhMgU6D01efar6Jr@vger.kernel.org
X-Gm-Message-State: APuU4Z8tt77Fc85TazfyNwsMwOYYrbCVQt75g9JRKwiVBwxiK/FlwyTw
	gTDrWIiiG6phDjhXHPBR6x9xhxMHNIuU3q3QrQMlgeBRHYoA+ntRSXfe
X-Gm-Gg: AZFdTZdaLhp6EG55BgWAhitETZaZJXj32zuW+qHp3bKHIgLTe8SGy7BlJ7GHy/oxk+q
	yDVvyqogdWozpWgUvzAJSiO+ck6x4yDhNl7VVimwpbRL2RebIMmciroA2OwMJYtZpf91Fuxnghd
	ttULd5smYmQOpaKdfV+tvGTO0b/ozfxaff6Fvo6RaLOd1sBIBk7N6k26/XzgvfhOc7UNBoH6Bvt
	IYDHN7amNzNjxQ9TIMOzI9hNV2a5oVUQgjzl8dLCjsmHPoveR9PsmgbgnFYZe9iDB7jRkBqSCqd
	qkrBSs/k2YeM6O2CXs1xHoMyayhbXfdQ5oJUnsFumx5t5/d3UyyA5oDWjPZgbPIfcxk3itLc2uv
	fjxe7O/ZD3IcmAz1t9RSi5Wck5J37Oly+0pPUaO31lrJj/djM8C8/BxhGGga9YA9dxsLoC7wKcD
	RUiEePNOBofACaa/hiyIYoWUtc4ZMrUA8Zz7yU05lv82DepMASgrOVKI8LaE4psWicHDunWtj9J
	tq5CEfMdrMD/lxejazEgGHmnYLDVuEwZR+kNCXbkM8dmZMV3dhl/HoLdY26CEGXBkjpDjraCFv7
	4Kr4nsQVuZ+3aLJ7ANNZZBiwbpAzRF5zkaSXKFBxLdAHzasEUA==
X-Received: by 2002:a05:6a21:e086:b0:3e2:1787:da07 with SMTP id adf61e73a8af0-4014c94ca52mr48180960637.56.1796306133441;
        Thu, 03 Dec 2026 05:55:33 -0800 (PST)
Received: from localhost.localdomain ([112.170.44.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b27900sm24044794b3a.47.2026.12.03.05.55.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:55:32 -0800 (PST)
From: Junyoung Jang <graypanda.inzag@gmail.com>
To: Bradley Grove <linuxdrivers@attotech.com>
Cc: Junyoung Jang <graypanda.inzag@gmail.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] scsi: esas2r: bound default_nvram reads to the requested count
Date: Thu,  3 Dec 2026 22:55:23 +0900
Message-ID: <20261203135526.1026638-2-graypanda.inzag@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203135526.1026638-1-graypanda.inzag@gmail.com>
References: <20261203135526.1026638-1-graypanda.inzag@gmail.com>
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

The default_nvram sysfs binary attribute is readable by all users.
For a one-byte read, kernfs requests a one-byte heap allocation and
passes count=1 to read_default_nvram(). The callback ignores count
and off. esas2r_nvram_get_defaults() writes the entire 256-byte NVRAM
structure into that buffer, corrupting memory beyond the allocation.

Reproduced in QEMU without physical ATTO hardware by registering
bin_attr_default_nvram on a dummy SCSI host. A 1-byte read as UID 1000
triggered a 256-byte KASAN slab-out-of-bounds write in
esas2r_nvram_get_defaults().

Build the defaults in a zero-initialized local structure and use
memory_read_from_buffer() to return only the requested bytes at the
requested offset.

An in-house LLM-based agent assisted with discovery and patch
preparation.

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Cc: stable@vger.kernel.org
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
---
 drivers/scsi/esas2r/esas2r_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/esas2r/esas2r_main.c b/drivers/scsi/esas2r/esas2r_main.c
index ada278c24c51..ad5de07d1e14 100644
--- a/drivers/scsi/esas2r/esas2r_main.c
+++ b/drivers/scsi/esas2r/esas2r_main.c
@@ -41,6 +41,8 @@
  * USA.
  */
 
+#include <linux/string.h>
+
 #include "esas2r.h"
 
 MODULE_DESCRIPTION(ESAS2R_DRVR_NAME ": " ESAS2R_LONGNAME " driver");
@@ -162,10 +164,11 @@ static ssize_t read_default_nvram(struct file *file, struct kobject *kobj,
 				  char *buf, loff_t off, size_t count)
 {
 	struct esas2r_adapter *a = esas2r_adapter_from_kobj(kobj);
+	struct esas2r_sas_nvram nvram = {};
 
-	esas2r_nvram_get_defaults(a, (struct esas2r_sas_nvram *)buf);
+	esas2r_nvram_get_defaults(a, &nvram);
 
-	return sizeof(struct esas2r_sas_nvram);
+	return memory_read_from_buffer(buf, count, &off, &nvram, sizeof(nvram));
 }
 
 static ssize_t read_hw(struct file *file, struct kobject *kobj,
-- 
2.43.0

