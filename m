Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721043;
	b=woyOI2AMLuOGXCdtGdjFAmLmA4YJNaX3eTemr2CKZI8Hf+ZdRXGgknkOzOcrA3myXSzX
	 fqCJsLRg64KDLYC1vtR6hyKlzYKLl1srPDzdZhiLXqev0jENehCSemEOeljQmLKcm+sbh
	 joFiqo7FbNbrcGpQH7PdsVWLSk7z5H3qPQuW0FzvQGRsa98Cva8JRbVpykCSTbB8sxZ7L
	 aOXfRyq2wYJI0xOAii6QZGH3TCocFY0gtDzBpOFFiQ7e4PFTFs180fIHCdqPbFJQUhMI0
	 bdPzRq3sClGzRn/bTfBkz+GxHhUKBioSoveTC9D8SELp2ZrsiaqHVgKuLRM3qFtm49w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IhannBKQajXh5g0y7VcGzP1JfpkDv3kW6Q5s2Agpo2s=;
	b=MEF5rvr9BphO0UvvrHIN9+9nRnqMqUBJbMWLA2+HFG+1qefc/cUFfcP0MrorKqrGA9ht
	 QWEQ2Mqc/mPDvFQoiazV5NF29gVhJy4vzfbDrOX0xViOtqiVZriWIn+Lmzn9/P4tEE+iP
	 e/+Nzu82Jq2KvJ3tXwlZM1+rGhswJXj1SbFFQifrSRBMJpWZht8fVfqIdj8EDr0cIttfq
	 aXzGVyeX5AKQO1LRI1H0fHWkZrHowKvMAz4H6L4qKY0+V6i1DcmDtBzCH/6bAX7OstP9E
	 WxKafL2pKtXGbXj5ixvOLB+BfniyY0jv+5S3f/dxItsfHeu46kjBtoG+dynMoxcsF/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGdTSKjD;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56190606A337
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 22:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56190606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGdTSKjD
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so516473e0c.0
        for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 14:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721041; x=1798325841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhannBKQajXh5g0y7VcGzP1JfpkDv3kW6Q5s2Agpo2s=;
        b=QGdTSKjDbi6iZpErStiyKMEA//pt5EEm/bi4TyF3sLnbqfrUov+bz6ykqxdXaINlZ4
         l4fyWsWd8yxeqibM64I4ZCOrtzFB7ALlPW00NjbpsnnuhBrCvLy1zVK6fdW+7AUuF90f
         Kd35voKu1EbwViDYM6nYhATiftUyeZGAqINad+3ROC0M1aTe88PlyzQrRznLJ3zHfjld
         v2PvpoRBlpr1OZ+XUxOha+XtaHKlC93v8lBjXAkMkAAWgn5eAQT/EhFTmyrUU8X0slek
         hB6y3BJ0IOYWN2hjKd4wSqWE7+7z3ZkBAUaCCO+zkDFrR99kyThjx3leyWVyNt7x2xTe
         P0cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721041; x=1798325841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhannBKQajXh5g0y7VcGzP1JfpkDv3kW6Q5s2Agpo2s=;
        b=WcEfD5wLv0nsyYq1jSsG1l+5qLpOzkpdVVCDrCIWLiJJk5/sATHODAKjq0mLPZJvJM
         aEffwxF6eIcMDtCz/cMGX8FB86OrgIB54Bcy9r/Rno/YY8/PpRuJo0SmcZOuk3lqsr8F
         w62EIej2WaPSeDjXjeDzqbn5Qhl5FQUYwIVr63QskL2y+ZDX44FzyufqbP+DosCY+EvR
         3+cwy3ebnbCCsoW2SEX1/a9RSCU2OTKMjCtJ6YK3b63fuq2R9p89j/q9qkYCohFY42tJ
         xn7k/WGIPkEC/Anzzn3QMAhL+lQIwqfCk1q6AfxAr3cQRk7bS7e+6w+6byNfDwbpwXz+
         fVug==
X-Gm-Message-State: AB4q+uGrqKlh7daN9B46TztYuBU3fH2LQm/n7Bku/l8VLLL4FMXJ558Z
	Mu/39lCnbPyTU4ppgRHVty/1jf3I1SQ35O7oj7rLoce4tOX8ibb702G6
X-Gm-Gg: AZFdTZdUDoiXCNVs+JpDwJkHJmE0qz1Qi23vVn+WW8wvqxUtIJke6haTaeExMBnIlLf
	2sRt6uGDdFnQyUWNq1p70to4Llk6TDSDmsw9NfyV+ZAyec0ehSPR91K/oyUStbwbs/KnSJNtuW+
	Z+zErFf3CgYuZUfIIWwvlUu2QYNJMM47b217L0BZ91a2mlHlaspQMaPE9OKTBnQhLGG69KQhu/2
	YGJM7ciW+xzKDDqojpB+Ygd3L0Y8lQHY16IE3/Cfgz3+a1P0QmCrPOFxihOq+Qqm4V6SzvmuSoM
	rFENpaNSWsUF89OsMtXLLbEmCsT0BJaAfGHZBr212Ozl4vrznvxTkcrR+Lb8wzpAFpRXH4AWgee
	HjGJO5hsbc8N8een6CD10pdxMgfxkRfJhcPKi7N3zmnIimO8tiwO04QBxB4P7siacqg4iTCsCKA
	dXc7YrglokIYvublSY1d3e/RcORFZN6ojs/ZkUeaad+ObYPRaTnOtSzOIvL0R3FeLoGxE6Co8l7
	AYmXMQLzQ6ezb/sqN8yWuu+K7Y0PfWyFvQln3WIhEPX0d+q6wvKyivjxLRdJzbdgF9lyN2tDfI+
	1wf+C6OWoGvlyP9Cx7TWQFmPjSwMnWqD5NVuoTu9+QHjkCbtQ8oo9Oahe7UFeasYR8cP1S/t6tD
	3NR6hQv1wj5GwW+1CDpT/rlSC1EMBYmd6ZrtXdyCZ0ZPJgIdOPTmdjCdj0Sp8fw8jcPtzm6ndKm
	wfbgek8CTm6nkIhWh+fOdBITs=
X-Received: by 2002:a05:6122:e189:b0:5f0:cb3:8a20 with SMTP id 71dfb90a1353d-5f1d89c91c5mr836243e0c.19.1797721041202;
        Sat, 19 Dec 2026 14:57:21 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm654191e0c.2.2026.12.19.14.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:20 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Adaptec OEM Raid Solutions <aacraid@microsemi.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] scsi: ips: unmap ioremap_ptr on allocation failure in ips_init_phase1()
Date: Sat, 19 Dec 2026 22:57:16 +0000
Message-ID: <20261219225716.31528-1-davemadmaxxx@gmail.com>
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

In ips_init_phase1(), if mem_addr is non-zero, ioremap_ptr is mapped via
ioremap(). If the subsequent kzalloc_obj(ips_ha_t) allocation fails, the
function returns -1 without calling iounmap(ioremap_ptr), leaking the I/O
mapping.

Unmap ioremap_ptr before returning on allocation failure.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/scsi/ips.c | 2 ++
 1 file changed, 2 insertions(+), 0 deletions(-)

diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
--- a/drivers/scsi/ips.c
+++ b/drivers/scsi/ips.c
@@ -6879,6 +6879,8 @@
 	if (ha == NULL) {
 		IPS_PRINTK(KERN_WARNING, pci_dev,
 			   "Unable to allocate temporary ha struct\n");
+		if (ioremap_ptr)
+			iounmap(ioremap_ptr);
 		return -1;
 	}
 
-- 
2.43.0
