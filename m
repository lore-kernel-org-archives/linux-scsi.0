Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404043;
	b=y7i0sIJra1sEDSaGyqaoHkEK4I2RuyQr4V9zX9SgIE1NV8ffbpeBCaMzeW1xd7s+KLqz
	 JKwA5PKsEUwPT4ifNLvjEepJ0SLL6cIE22TK5vGBpzFRFODKy5x0ixggXS0VNq6NyDfFS
	 RRNUUiXnIbvzccAOHRyzwTVcTYvm87sZ9AYa8xYMGEhR0dHGABskyPRg5vx41jQBVg4tN
	 o0gnuGuxf6Gns0Y2RmsrANqcc3K4Kwo6b02CBG/1fJe5zVZfe8OQ1zHhzGv0SDlK8u2zO
	 5qC1N22Hv0GPmSQpBZhhDMg+Xd7IPMpsBe3+PmrnmIPI5M2cgvNzyOMo/OfTFNdjnsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NDA4osxYubQuTRLtiwHmeRgkQHUSEWoi/V/cq8kEt8=;
	b=e6K15D/UEam/XFMpfR3V7yRMiN+K+rl6WFX/uh8qRjrm4pPMCP/g4ZC6CmDbOEn5X93h
	 ctbauwT2UGno4xPqA8xJZUvfMuXnKr2tLj7tPcf4G8YAwSFTSZBBEJY3Ng+ZQtJuY5qSD
	 Zxvtq5QLNqfDdujpJr4friXEvivCEIcRj5q1Sw0MEF59UdXK7dOF8wj+dmE4HsatL+c//
	 FqfNiSFOwrVcb+lfQjr6qCJXYMCN5QEcOLW67TKNtM01eynV4/nU0w3fxHDuM7LSQlCzD
	 LqXxMFgb5pMveMVVbNXzD90pDPU1ud2w/jSWULAX9Lluf89FSnzlf2vfH6jUYmkCNag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDJqXCXZ;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8538606A32C
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 17:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8538606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDJqXCXZ
Received: by mail-oo2-f3.google.com with SMTP id 46e09a7af769-8459f7bc7c0so520315a34.1
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 09:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404042; x=1797008842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NDA4osxYubQuTRLtiwHmeRgkQHUSEWoi/V/cq8kEt8=;
        b=eDJqXCXZ28EIcVsHevN+b33Y4JBZraM+ZgWta6ZbQRV61Pcrxus84zCgPleq7AhoDk
         7zA3pPI81obKNtZ7q2vh6mu8NJIy76eCAwDOb9WXgT7aexbilNbC+1e3VIzF1qS52lPp
         hlsLDrYAx01pPp4g8ybgqNeGlYo/mTfsI+MekKBiPx/NIYF7N565vMqlczLLm7TKSDWu
         87iuft9Ctx5IX0ycpSO+dW7KZpRehYm52jX3KQ8nPAr8J+3ACufoWEcVEq+Wgq+ef1KL
         /jG981uI0OQcohSi95bz3QH/ItloeXPy2JwvTGqjo7XvDqF5eXk2rCzuWmRGIOWKQPkK
         q3aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404042; x=1797008842;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NDA4osxYubQuTRLtiwHmeRgkQHUSEWoi/V/cq8kEt8=;
        b=bo0kFf6Jx5FgYwWRHJlHWZenHxCw2wvbTHuVH/RbCpn2ESxRh4iZNBSSLvQJEhsFlH
         spe7K5+HaWs2F1RioQw28qCiUSWAg/tV5vJPbWqwdlWJMW4HFMVOVsQ03SLN1Kpf47lr
         tcadEzloJtSK19hyUFZ5fDeyqcEpPtE8ePQWhVvd0EZUctOgV82KyHx02CGF1vBomoOu
         6vLOPznVKQcXv7nhu8Jvk2FHbEkOAeuPLONjOxro7q3VD6LD9wjVj0XctPZmJHZCkMMb
         Y2IU1DqxGpCre5o7eACvo9A5gNvkYy020HxiUxHELkndt9+XVB8bsU8e66o/RonC4Vuz
         OgDw==
X-Forwarded-Encrypted: i=1; AL+hErGWj+UHugvGPxOuAzUimYEErmB5naf5tddR3R++wToUDpsQB8UI55HtaXOd7mY7dZeCcUZmTGiy1Oxb@vger.kernel.org
X-Gm-Message-State: APuU4Z9BDtu6Xni4y7ycuIlsbe+OwN/lnLu/Asa18Yxdqav4pH1ZJ+wl
	qsI7OEvY07b5/UCEcsRJtLMpyOZhn8g5IFnRHwuhgaASzDx7dU0/0R/M
X-Gm-Gg: AZFdTZeEBAapf4XHoKa4an9s8JlD16KV7VaHF3DAJVdPoiMHV+LTU+M3vvVa1gQxKKT
	JjgdRnvJNbIWSE1JsWIocWO6Bb/OHewhQw88Fi57d75/o+hGC+7eFw5UzYMrhylF5P8z5nE4NmW
	mO0pAZwAFT2mfjVNlZhPrmtxcxjbU7el6hUcMheVcdnwh6E9YlmRe9CXeM0L1Fx5x/63z8SXx+o
	piyWA4G9vMHCJ5YRx+syzGbzAaI+a8oXhswm9GVfilFRsJGNFcZq8rjYWfGuY34JXE8dbL51wlZ
	oXpxksixsd/uuz+JyHlJUvTV9hPS5tM/tuI3eIQj1+he4asqrMFj1si0jYNWs66qC/263p9G+2z
	8W8p5yQf6Mxulp/G2OqtLffN9HAPn4QCFREbtPEBfkQxiUM7zw7WT6Aicze0Ooeq0L9QvOwFYCZ
	W2Cdp9Mvh6HPe9Ed/L+pFcoXdZZB/fLu8QTss0v5JS+Eh4YSfCzmMbpKKuuElQI3LGoqqLDS9r+
	ULgYHLOqHHGtAyEiyv0AEALSmgcbnKXWfqYMD2vZzjRsjwCT1NCsg0cEpEHEBoo/EZA3cZ8strm
	Kl4msxDuUC91FjmsQ/YyLbnxGmO0fE5WVdZmPOCDRtlSQfUy1P9F2LTNsflAoA==
X-Received: by 2002:a05:6820:807:b0:71a:f794:49b9 with SMTP id 006d021491bc7-71bf208ef9emr2599380eaf.61.1796404041583;
        Fri, 04 Dec 2026 09:07:21 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0747asm3361610eaf.2.2026.12.04.09.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:07:21 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Hannes Reinecke <hare@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] scsi: leapraid: fix incorrect dev_hdl logging
Date: Fri,  4 Dec 2026 11:06:42 -0600
Message-ID: <20261204170642.290027-1-hmjm081106@gmail.com>
X-Mailer: git-send-email 2.56.1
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

dev_hdl is __le16 but is passed to dev_info() without conversion, so
big-endian systems log the wrong handle. Device operation is not
affected.

Print the local hdl variable instead, which already holds the
converted value.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 573bccf1a4ce..9547f970a756 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -4886,7 +4886,7 @@ static void leapraid_scan_vol_after_reset(struct leapraid_adapter *adapter)
 			leapraid_sas_volume_add(adapter, &evt_data);
 			dev_info(&adapter->pdev->dev,
 				 "add volume: hdl=0x%04x\n",
-				 vol_p1->dev_hdl);
+				 hdl);
 		}
 	}
 
-- 
2.56.1

