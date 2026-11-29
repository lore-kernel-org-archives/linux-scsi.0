Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980329;
	b=yJIJBOgf2j/9tgMLHlU3ecdxWhMQoLAPaLRrSOe+RqFFdERaGtjkzqH463oRbH75y4SR
	 zf4XxuOlM2qQamXSv+bF5HiXNFr6IU3LC4S261NvGxiNc+if0PLyWtSPje1zfb4mJoJ07
	 T5ETDpCrdwlAHs8LwbsdEgPhLI/jEE0OG4sZZpcbzt65g8UxzKzejZjle8fSyGmcc+y+K
	 xQszxhkMAxQNU0dR19G7nZ2mh5iDZENWLzwIGsIA3EGYDMLIuGRICUgSKsGXeJ/zbyZc9
	 MbebjYWG2a9InWLPdPL7S44h6IPHSMcaz9P2DWJMWfPajibCphQd+CVJ0VmHuoKmdCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=AdWpTK+3rhiNCzB6LHL9oW5j2wP4I+gZnut/GSskcXU=;
	b=PmCN4qHGZiQGO4l1V92KwS1WLvGI8u2jF30hf+I2/fg5BIHhy2x6eRgoL0AmFjSTaVVF
	 tPmfePjsrO+585lfZZ6Ta0F6lwI1YHnuwOwnSioHgLvek/5vy0Dn90YZUN9G9nbVfC0ii
	 3KADXprN3+feh4mbnrXAfozXoML2ggnMNfdm8dOjBTQytmQRmRGe2gm13xtj2SX8W0Bn9
	 7B9ZLjs/6tmSzaBCuDGTODUvLKtopxX6X7bqDoS7+h1N3pspDZM23S092KxyKi02pZTzG
	 G1u7ANw2dZifRrNBVRk1qW4UroNH4rcYDAMfzP1Cv9aauFVnPJY2iY2y4kqmLoWBt+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aK5m3G+Q;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEF3606A32A
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 19:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BEF3606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aK5m3G+Q
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db5e13b0cso8594180d50.3
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 11:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980328; x=1796585128; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AdWpTK+3rhiNCzB6LHL9oW5j2wP4I+gZnut/GSskcXU=;
        b=aK5m3G+QRBgRoHlTI0ALzG0m5+ac8GEnjjl3jZUmLOJ4NtcMe3rd/SeHnmD1eGNJDJ
         4HQae02XSLjdAEY6Y1J5DXQfNZwxhUopl55U/SVois6hcKHv1vUu/wRU0/meU71I09Qo
         BMOHs5KBCZZhEyej1Z8cxpwnctxjA8G2U71Mo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980328; x=1796585128;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdWpTK+3rhiNCzB6LHL9oW5j2wP4I+gZnut/GSskcXU=;
        b=HU25nPUHkS4RE7OVqjG8uz49/lUGl0H4l7EcwQz7yaiBczLpuLQ1vm6VdtA8oYmGPH
         G6/bU0oPSq7gC/z+8sunCdhPFrFZepu0Vb1g8kmsIUcNuketXLvJW6fOvQxZ6zW0dEKJ
         okkw3tIPO3BcySXc8vuMk5+AS9+507CdUwq85g5YJFdSzHZBuLJ6LkVXCTh/Q9uxRXAM
         qCD84GYfP/OKlBPr73d3QgcYyDrbEH4DLxuNgDY8U+rKh1GN/0gxK7bCVdGD9Pb+g5xI
         QhzNvK8DlCHO7/A0OOAS27/5dboVxW+JBReLhvxQpVuxoSln/+fWGb7ayUNBevE00LIX
         KK0A==
X-Forwarded-Encrypted: i=1; AL+hErHjYHHaNoBQQDOoCFiGCjHXuUPUqB90UZ5Kzwp/RZ6YqgzPyFiwwRM53wKLxrdC8snarAy9SL5Z8a8s@vger.kernel.org
X-Gm-Message-State: APuU4Z9zPHA0WdY8h+EJG8wnl4zbkiuGi8B5xPGzmWBcXgTs1CxLDtDh
	VVEzvikxMhbJNLKdHAuM7rauBd+tRaYD9ZtVBIxBy6dYalMxzOCCz/hzTuzEFfnOPqQ=
X-Gm-Gg: AZFdTZfHQ+z+d2xotUyuYYjemALMIYek+avgyufKDQrtUFmsA8hwMAwL4CllcGbjrmR
	9Iu3rBuymoV7H0hmIoriTWdbKKCMw00LSb4u6cP+z/Dtp2k1iQKL0fVq6j9WAX7zUjsH/Dqr3ZN
	jz4I6b2UOJTL4llUfuHi7ekiHhzQ5lU9d2aNvzbFRkZ9umtkRkbfPnEaorbZmyAqs1jzDz2aTJD
	B6f28upF+CJ2HKvwtDtGJLj+bT/Mbb3sWqCkkuqT6WVN1JkDVCn+Fq0EOkQlQaJYTOnk2QvPqKd
	hpylyjayBWg5978IXSnmwLMcCmk8MGjaEbpGMfA1cGAhfcOjvzsKRjDhELTVKKTXj2xG3K1JO9y
	2KaMYU0dd326/7lKA/vpyVK95uHUXTqFIjDlY68UYziV4ij63emMEQnWN3PA4RzmnCcyLvUWd6Q
	qnsjvHhWZY9JKyqcqlJKt721ImxlgAD5Y3N+IMuWZzyGbEfDU8OhqBx4vDY7JVvvt/IttNiJ8jS
	W8dkG27D0dXGtFUHGKbm9DgBIYne6XCGC9BzMW1gTWjY2HJHNatZjPAJbIxg2qPIes1V0W8ysxm
	nVOu3LPuPs5W0kL+Kx/ChMvXoFDqvU41HM8j5l2Iu+TjpiVZSDPtVu2GiTWhKyA0EOFFq3eazGj
	Xv0qVObhEQQdlmLp+M5XpGesr8m8HkKaezCe4fQc0ttxUczzy8xr51uE3R9J1SRpRFtJzL2Nl69
	4UE97Kz+8dTSUpXcOeHQzWGpZOCr+Dfv6AIPQeQRmKzUy8VZoOKwWWtGWvt1tCDDQ76K71lEOe7
	jwuseUq82URMet6SeBDqpIV
X-Received: by 2002:a05:690e:47c9:10b0:67d:bd3b:3b54 with SMTP id 956f58d0204a3-67df4475a8emr6999188d50.47.1795980328639;
        Sun, 29 Nov 2026 11:25:28 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df338e8fesm14151775d50.16.2026.11.29.11.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:28 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:26 -0800
Message-ID: <c4b1dd375268c744b4d72ca40c1150b145669c01.1795967558.git.chris@chrisdown.name>
In-Reply-To: <cover.1795967558.git.chris@chrisdown.name>
References: <cover.1795967558.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/5] scsi: sd: Fix data corruption in WRITE SAME(10)
 discards
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

We already cap the discard length in writesame_10 and writesame_zero
mode, but we still truncate the starting LBA to 32 bits. A discard at
or above block 2^32 can corrupt live data near the start of the disk
and still report success.

The reason is that both modes send WRITE SAME(10), which only has a
32-bit LBA. Given this, let's only select writesame_10 when a 32-bit
LBA can address the whole disk, and not accept either of them in
provisioning_mode for a bigger disk. This means that a bigger disk that
only reports LBPWS10 ends up with discard disabled.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 26f40db3fd75..09cb64ca6db4 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -616,6 +616,12 @@ provisioning_mode_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	lim = queue_limits_start_update(sdkp->disk->queue);
+	/* A revalidate can change the capacity, so check it under the lock. */
+	if ((mode == SD_LBP_WS10 || mode == SD_LBP_ZERO) &&
+	    !sd_can_use_ws10(sdkp)) {
+		queue_limits_cancel_update(sdkp->disk->queue);
+		return -EINVAL;
+	}
 	sd_config_discard(sdkp, &lim, mode);
 	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
 	if (err)
@@ -3453,7 +3459,7 @@ static unsigned int sd_discard_mode(struct scsi_disk *sdkp)
 		return SD_LBP_UNMAP;
 	if (sdkp->lbpws)
 		return SD_LBP_WS16;
-	if (sdkp->lbpws10)
+	if (sdkp->lbpws10 && sd_can_use_ws10(sdkp))
 		return SD_LBP_WS10;
 	return SD_LBP_DISABLE;
 }
-- 
2.56.1

