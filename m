Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020739;
	b=lBNZWjHmPQ0qlNKReB8NxaTDzHGwgHx5wvFecOSKWJ9PovoGi7vrAoeq685USvi/AkCg
	 sL+IeXPC1XZVX7yvvsIeTKiidDOZaOtbDu8TpMmSkR9eiYeTCI5r8vlHxqkRO6+6DnQXB
	 oj9QS2DzWamRIBP8E8UOsq6qICGKqO6OHUyPcKUH7/GZ8FxtmzXrQuATxALro1RGtcxIx
	 WaweL9Ralq1ll2qpfs80nwQq/9qQo1wIMvQ2B9ZWu9NHJYsGnPYuMj0hl14lCL5KSkMCr
	 6JUKnVULXMt0daWmFWp7Yh/YdC3zxAxtVsJWHQ5q4ShXIbbqGgW7jLNhW4dIswATr5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020739;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=9WE2UG/CnzbDoO60EjBnXsfzjMW0jJhNwViEDROil+M=;
	b=2MDZ6LaSIqdYLwf8qBUqbSwEraJQG+hi0+tKk4d1XizWBBv9DrBMEEtV27FD5S7Uq9UP
	 8KLrH3m3JgH7DUiuxE7s1Ay+p/s0LwmVuPXx6/fJPr6+tHgJPLJEDw6uF3tf+IKsxcJNO
	 idfwn578Dgun1HhhiuH4kdnpPiBOyMQqCHhBrq9RiJMrofWRQpuAnOJTdoZ6B786ExMxf
	 /wB0cW4oidiSU3lNRjKLqAlCiwwhmuYizOFHaG5jD8oO0OIRac1n20rU8M10uO3iRrGS3
	 0zdz0PAgdZwiQzL4EEglth6n9KbEL1QM05VOmnZTK+lPjgo1SLt3WPtbVMfdhi/094Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Dp+GC2ot;
	arc=none smtp.remote-ip=209.85.217.99
Received: from mail-vs1-f99.google.com (mail-vs1-f99.google.com [209.85.217.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB48606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Dp+GC2ot
Received: by mail-vs1-f99.google.com with SMTP id ada2fe7eead31-74ab99038afso1277799137.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020738; x=1798625538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9WE2UG/CnzbDoO60EjBnXsfzjMW0jJhNwViEDROil+M=;
        b=MSv0H9DZgmsV+0fJxxPAxgqCxNalDm6sXolGBCcGwlW/NUd5WcMwjVhpBQDBBS/W+U
         sRx56zkuyXfdH7s/idThi+v44KEOKD701ojHMeXONjXB71EaF6HgMQAevJn+KoX70OYZ
         dpbewlBqFZYZQBpz7xZ2kde5Qbdw1e5Ed9GLLOynJ6OhIE1mksmGbAVy5FSRQpDKKlJ0
         qgMTEyKJLQEksTBGzJBAYJO+wbnaw/3oEYr1r92htZaUpAWebULt83C9gYylQg2srn4V
         FPWK8KAM+SMFvT/ordOzbDU3r8pvOFrw/W7DOVcG3GPTYYG3f4wLHb87MJT/qtfs1yKj
         OIXg==
X-Gm-Message-State: AB4q+uFF8BPU0TQByZ7AWg4w0SZ3FE973zYqeuS06JREg6If2SIRNv+J
	KEPx/gjW1t1ZjPNyd+NYeIwg/fscy7tAXx+LzhJmS/sfumxaB9ktZNUwYOrMriQiYLL/ZJWAxJu
	GKAs/jFxx8jw/gsU9X/jZTRpK071Ih7KN+GAQxark5p0is7huwFCz6dKKDx+qE/nx8vawT6/OGm
	YcdoAEGuJ5yIV5/KZ1LPCinBS5L4TQKm/LOWFERSlD7WipwUNHBG+BIoGXPAp9woPBroMCaHJZq
	o8topKjEZRWKj2areQ=
X-Gm-Gg: AZFdTZce2A5912xVnf4P2enIxX8pY8NiSjnkJLXk5kBXsspzo+/AmFSHnNIrkHT4S6h
	BukVWllb8yH8iegSWVQHTpzyUWHas2t7L+P/biUqnL8eGkNe6f7Eq9FwT5yuyMrK7Jb1h47ouDj
	tizWU3LcoJjv/55Rfwi033R0RY2PAUPS8ZWBm7Sp3/wJ2sk/cVwj1yiLpPJyIlUZ+KYhLIkfsz9
	M2hV2GJfs+noCg6jpdkOZ5tvDpyfg2B9DuYQISF5exMk+hCX5d+elOxYS3B9aXPyX8zgFNR9vqM
	p5IALiVsonTrrfaEWR+YPbElewZeDx+aQwCGyhQrJmnjkCCqtD1Vwkd4SOzoWNER3odVGDErsv8
	R02m1HCX5CRluTgL+emFvcqUmFez2nSkcG1pCR5DsGQabZ9lWv3qaiCGC1MLgCn/FJCJ842jnC8
	TIzIC7xr8AFO4SNwodB329Fb1fP8emSUq4BhXt48K/MlXvSbOq9LU=
X-Received: by 2002:a05:6102:2b85:b0:7db:bdd9:4ad2 with SMTP id ada2fe7eead31-7ddc005aee3mr1867929137.30.1798020737927;
        Wed, 23 Dec 2026 02:12:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a374f8219csm470565241.11.2026.12.23.02.12.17
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f586c53ab6so19684695ad.2
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020737; x=1798625537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WE2UG/CnzbDoO60EjBnXsfzjMW0jJhNwViEDROil+M=;
        b=Dp+GC2ot7EOOThk+UdgDgqtuk7y3wrj+YVwDx3gdRZixbEv1o8uf8rIBySp8od72N6
         IC+RfohPmwK3GtvsCPueuR8Oct7vfMcpSryxRv2LaruaY8UM85AtAm8S2QDYvVrlR+hv
         aEg9t0NPATdrZX6hTu9/Ffq7uFoOh3dVHYqX8=
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr45107555ad.54.1798020736738;
        Wed, 23 Dec 2026 02:12:16 -0800 (PST)
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr45107305ad.54.1798020736131;
        Wed, 23 Dec 2026 02:12:16 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:15 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 02/12] scsi: megaraid_sas: validate sgl_off against frame size in megasas_mgmt_fw_ioctl
Date: Wed, 23 Dec 2026 23:52:06 +0530
Message-ID: <20261223182216.16251-3-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The user-supplied SGL offset is used to locate the SGE array inside a
fixed-size command frame without checking it against the frame size,
so a crafted offset can write past the end of the frame.

Validate the offset and SGE count against the frame size before use.
The offset is not used when there are no SGEs, so only check it when
sge_count is non-zero, to keep callers that leave it unset working.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Use dev_err_ratelimited() for the invalid sgl_off message.
 - Only validate sgl_off when sge_count is non-zero, so ioctls without
   SGEs that leave sgl_off unset keep working.

 drivers/scsi/megaraid/megaraid_sas_base.c | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 56dc3682f10a..5b4671403500 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8282,6 +8282,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 	void *sense_ptr;
 	u32 opcode = 0;
 	int ret = DCMD_SUCCESS;
+	u32 sge_sz, sge_bytes;
 
 	memset(kbuff_arr, 0, sizeof(kbuff_arr));
 
@@ -8302,6 +8303,29 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 		return -ENOTSUPP;
 	}
 
+	/*
+	 * ioc->sgl_off is user controlled and is added to cmd->frame (a
+	 * fixed instance->mfi_frame_size byte DMA pool object) to compute
+	 * kern_sge{32,64}[]. Without validating it against the frame size
+	 * and the number of SGEs that will be written, a malicious offset
+	 * lets the SGE population loop below write past cmd->frame into
+	 * an adjacent DMA pool allocation.
+	 */
+	sge_sz = instance->consistent_mask_64bit ?
+		 sizeof(struct megasas_sge64) : sizeof(struct megasas_sge32);
+	if (ioc->sge_count) {
+		/* sgl_off is unused when there are no SGEs to place. */
+		sge_bytes = ioc->sge_count * sge_sz;
+		if (ioc->sgl_off > instance->mfi_frame_size ||
+		    sge_bytes > instance->mfi_frame_size - ioc->sgl_off) {
+			dev_err_ratelimited(&instance->pdev->dev,
+					    "Invalid sgl_off %u (sge_count %u, sge_sz %u) for frame size %u\n",
+					    ioc->sgl_off, ioc->sge_count, sge_sz,
+					    instance->mfi_frame_size);
+			return -EINVAL;
+		}
+	}
+
 	cmd = megasas_get_cmd(instance);
 	if (!cmd) {
 		dev_printk(KERN_DEBUG, &instance->pdev->dev, "Failed to get a cmd packet\n");
-- 
2.52.1

