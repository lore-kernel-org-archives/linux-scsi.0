Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079386;
	b=qrCJZSg+OyteGxZDyEWEHmbbh1JccxuTULMcf36N8cIUwzv4jpP+1HZVUtLfCc9GEUOF
	 5AIamwvKlYh3meFTGrsmKDzhrR6VuV6pbqTTUrrnThA0bN2g02CxBb7AFRKnjXZeg9EVH
	 9vfWRlzqadXCrRcDOYAD7h8/6aY5j6XLodX5XZ06tSWCq5NxEExwW0MHTefR0a0t9M1f9
	 IKlP7wXrpMgxKBcH+JB8cq6mmVeBzmJaW3vC2zPx5slrEDmsZl0lB4WUNP1AxbP9kOpw5
	 CjH9WBFZ3++RcJzu6bpFhC1UV7oYA8/OtTHA9THfeL3g9e5mmrXi8P6WatYYuroNGcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=mNbFLejKL5I9fJ4neHD/xyqqbtlZtEvN+x5pcAERbTk=;
	b=tMqCxabfBAhB59YVA/4KPCsO6GBQRUZ1228mA8enDG4GOyvDNCvXep2MrWolPygkdzGb
	 O/gqPlnUXt8iI8EsbULmODJZ59jjc7RZndFhhyV4Pjjul7l0X8YmvVGxsud9zmHMtXQVB
	 Y23mAHNpmpJAeXnYN9v5oBtZ15i0OaBMEWAq5NVmCdJRqrxaLSJz435KkxfsjOo94fAlp
	 h4RP5vxaLSCr4uR2vmczIJX70Fwf6JThNJzvrzhhQ6bDhbsWS/j9RjHnY9X4/xAJq4052
	 AIUmB5WiTkePj3N7nB87TvQLpBm6iMClzLMNmH4AHaNsqZ/9ztmMvA67+9piAfVMmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkspbow6;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC0C606A31D
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 12:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkspbow6
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde84cb8803so730408a12.1
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 04:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079385; x=1797684185; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNbFLejKL5I9fJ4neHD/xyqqbtlZtEvN+x5pcAERbTk=;
        b=qkspbow6N2PgXcjveWSfUGRdcKBR0ah+6XST4ifZ5SH8jRL9LRV3hNSj+OBf3CMBOk
         FjVH1AL5UiwuT98UkmUTNTiE95YtB+Qc+aroYZndxL7VMgF5J9hQe59GzAOFr4EiXLLc
         ocWFKBZTDhS7/vn6EINfl7LCnwHSNW3FioPFu5LmUGbSflcA70FT264rh0pmJPmEmY6j
         pL/fbeIc9FHOFvbwWU4UScEjb+jkipjeOLEVYSqFJJyicoekKwLro05V5cmvW8MPmeEq
         i0zoMJq8HNc6VIx3KfvdtpWW5uNGd69v5CG2tj1ZuA2cBdgrUFfldbOkK1CfK7DeTOJn
         F4gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079385; x=1797684185;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNbFLejKL5I9fJ4neHD/xyqqbtlZtEvN+x5pcAERbTk=;
        b=jt1CELH6o8SMI/g1OuLFR67eyhzp8rHPwbEgFQleZcp2Eu7qsnAf8R2yeYbgXbPpyI
         Q8Jujx//p8S7AlGb3bkY7YUogizxi1012SXpIJkm8wC96T0aRpjNB9511mytH7/gIU9t
         f1XyKfzlgMTyVNI8EuzQw3CK+jy5dYGbX8NzY1Ei7va3zbe69vtbbTrLYdQdt3ljO1cn
         +ketjKQZ8zwg1P1fRKr8karGivX9qIMVfUA9c+8UZLy5QUvYN727IR8HKBvUMDs9kYbx
         l9t6ByXl4DssJ2wx0TNEsPNx5QBv2KUtk2nN/8kS9tpiP9FX/14+ZY+LmZ5TftOa5SLp
         CGKQ==
X-Gm-Message-State: AB4q+uFOQItTKep9W/QGf2WijgeiWXAvVK2bwU55s/AZjZ3QWHB5WxYS
	kUsBcempQh1lLKNd5XTW/Fg6mP9JU0BImaM1+v0WVYUJ8KoOhZgXC4CZ
X-Gm-Gg: AZFdTZcucMPCPyKIRN4kObzLjSRfoYdapextz31CLq1uJY1Lcz3r7pRuQlr7swZ5HKo
	IEiM7OOsPprOhvQRmk455iAFcqCngSqNIigU4V1j8ODhPs5CEj/IottDnyUlLPUXwlE4C0X0N+9
	uVLRoJeMaPfV4z/mLdkcMRXaC0Ilv34/eH7a66+etXSJ4HXWv9KaXnggwTkQfmkZdPE8biTqo1i
	mpB7H8Vj/AMHhTJTxWrhKbriwO41w83O9PIPLrXnjqGwr5q83PAu+oF+y336EKWgqMEu8R8Oce0
	KLIWYIDxWgCcPjsWlFvDO/GsxzajGWxVk/zNy59I6tX7i7MKg31tkvM2AbiXCc1h0MsKQTR4k7g
	zTHQP9tlMADIITk0t4tB2s7DZAF4oa9FBde7Ex4lZ/YNE2YnA8gmRFPnrx3vg4Mv1LfwK2ubqLw
	wtuOAh8udNvPGOer/C/JPYgnQ1prr8EPOBBs0X3uddEWA5uvQX6ETLoBMYSSFwaAD79OR6/XSS/
	3uPSFucOw8dOCVDtCZjPlVyQ9Suzaur0oOv2RgBEGM1dsC3h+1qnm6T+TAP0yk03u6/oWL3U5D9
	r8JJet/LhWR/dJIas39KiCpWmcdHbGnNGmlqIqXG
X-Received: by 2002:a17:90b:58f0:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b8ea0104e6mr470818a91.54.1797079385185;
        Sat, 12 Dec 2026 04:43:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a8edsm182665b3a.46.2026.12.12.04.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:43:04 -0800 (PST)
Subject: [PATCH] scsi: aic7xxx: Free scb_data in ahc_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Hannes Reinecke <hare@suse.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:43:00 +0000
Message-ID: <179707938031.2596106.14312055280278973695@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

ahc_softc_init() allocates ahc->scb_data with kzalloc_obj().
ahc_fini_scbdata(), called from ahc_free(), releases the DMA resources
and the SCB array hanging off it, but not the scb_data structure
itself, and nothing else frees it. The pointer is lost when ahc_free()
frees the softc.

The structure is therefore leaked on every controller removal or module
unload, and on a failed attach that reaches ahc_free().

Free ahc->scb_data in ahc_free() together with the other per-softc
buffers.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    The critical_sections table leaked from the same function is handled by
    Guangshuo Li's "scsi: aic7xxx: Fix potential critical section table
    leak" (https://lore.kernel.org/r/20261104-db9e3c75b3-scsi-aic7xxx-1@mail.sdu.edu.cn),
    so this patch only covers scb_data.
    
    Evidence: ahc_softc_init() is the only place that sets ahc->scb_data
    (aic7xxx_core.c, "if (ahc->scb_data == NULL)"); ahc_fini_scbdata() ends
    with kfree(scb_data->scbarray) and never frees scb_data;
    aic7xxx_osm*.c and aic7xxx_pci.c do not touch it.

 drivers/scsi/aic7xxx/aic7xxx_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/aic7xxx/aic7xxx_core.c b/drivers/scsi/aic7xxx/aic7xxx_core.c
index af6115bfb280..266427614ae7 100644
--- a/drivers/scsi/aic7xxx/aic7xxx_core.c
+++ b/drivers/scsi/aic7xxx/aic7xxx_core.c
@@ -4514,6 +4514,7 @@ ahc_free(struct ahc_softc *ahc)
 #endif
 	kfree(ahc->name);
 	kfree(ahc->seep_config);
+	kfree(ahc->scb_data);
 	kfree(ahc);
 	return;
 }
-- 
2.43.0

