Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255487;
	b=LVolzJsPG2gIYWlNZV943gWX2b6D00dCbZklCvccV/5G7r6G36MHxLbkcPySI1Z0/a0H
	 geWdm79UdQGdIWl5Gt6gAbU2AwSbFFyGsGKNf5esaaE7EsYhjEJMIi/UA7j+d4b1i9NPL
	 mvZSh1NmZV2wQUtLkN9c61nyDgS1MXo5PjMbHxBWcTDGrX2OM3wvBbQsJGne55h69kzR1
	 l8XqHqCfqKct5GxxzhQL7iiSqP/wqFgCPOetoBhA32dt4YLS2C+M9AikOuCWrRu0i3XYx
	 POaFkz8WtaaybrM8uFht6oXy+5gSp4ymPvf1i+YltJmY5ex/iJB9cn6j1fb+NyE4Xng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scoLiAW4pSBjYsrF9xaOPtzlofru7gcrInQSbblSc6U=;
	b=OLtKZ5e9Qs0U0uDUsVPmCLf6UT4h0RK6FUoJqC1xJu7VHiJrB9MME3pYdyB2tuYciZmk
	 04Y0NkRMwuSQHcwmhLa+ZKxfGvjIwzEji4mZaG3z+fdMp4qGxLuixiBx9WmezoCOGjbMM
	 ggVG/yXxIwVpRPV6Tn6quysCtCYE/o8RvnwSWMIaJVg4pmw4pwA+Waeo8kCzI5edOPyM4
	 5AEGvGGwXLFV25GMb73BOPmrZiA+odZr/Kwd6k0ktUGBx+pMV2FKC1ODTXwf1NaUTnP6t
	 ItvfdNiXRNdDdyGhO4xWuZlZJujO5hZ6XmiycXbJ+OVlSLo4kuT7DzoqsqDMIPaac4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rgBCBSNF;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1D4606A32F
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 23:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE1D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rgBCBSNF
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so899361e87.3
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 15:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796255485; x=1796860285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scoLiAW4pSBjYsrF9xaOPtzlofru7gcrInQSbblSc6U=;
        b=rgBCBSNFBeeqZ6Q+kEHU3nMHk7AgGTIUTLYTYAwt/H9eT232gywh/kKcumnEH3ylFx
         /tjsiaste1HHKTBk9kIoeQoeOryc/JBud133AEtWfqmqVGg2PJJAshxPOMjCazHYbRXu
         kszhsSHbNyPuDvrv/I/XYK7TmZz2tQSXtWEPjRBXJXAhvR3yypRYCHIn2CR2TL/+5loa
         2LeBdumsMBal0dCaY4MzJiJzQjzHKyU+xopexLnsLxemluRJB8N0AUT+M3BHtmTVwjBz
         M0TfFj5SHTPUQn23TIZ76GY7VZyBT4CH5vl8YQE6X5lCDm+lg9WAhDZD67O/293ZVheA
         9aog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255485; x=1796860285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scoLiAW4pSBjYsrF9xaOPtzlofru7gcrInQSbblSc6U=;
        b=dtv9/D+IEKdS/vYV9wRa6wPRmW83i0jUQu/6FuGCSBQRWWzDcnVaz1O4TFm/E3JDTX
         ZbP+KjNZQri42BKbTSomMknYryG8l5eWAzZOLgSx71aBUDLtcilp6Dre/Vvk3g88LKU8
         ClxiuWN/6x7dbtzR9J8AXnH/1tSzdnbzMJ9EkI/9sQs96U0dNAB6YJtIytaroQQrHOjz
         ihuEvbCl+HOybIrdhVZ7gc5ridAXChyCPYcBdn7Gli2lTfrzyNBH9m+h3nkX4BUlXnpa
         BZ2553LQ/mMaKz2Wp0k67Vr3CLlju+18Rwzr6DTyu+EOqN8A203pfKICNOzvECQSuZoF
         hawQ==
X-Forwarded-Encrypted: i=1; AL+hErE9//x0cD7o5ZugDoQ8jDy9Q728qJMKRGBdCn64kVchRtH1OtXSgR5gaK8p9rSugVk7oW4uDgsmVRZg@vger.kernel.org
X-Gm-Message-State: APuU4Z+aoC9hYlphhRNR26xGzlDnhEEUQfv59hfs5zcb20k3Psr6sQpC
	38HbdwLJT+tu4cfeogl+9Gl7QHqhY7AS9rrx51Uqcf9ZziFI+WyITs5VkT8RuOX381o=
X-Gm-Gg: AZFdTZcVwSDHo2ZvlbR/AnA4kbay/Nqb1+S5p+qnUmos/B2amKFypR0rfldWqkLYXbe
	mOoKqkqT2sE2foaHFMogLJL2ZO68kC2cmS49VxkH00Z8nS/54xRb7X/yPTfzJH9iMR54CgS099r
	ey0NJk5k6NmE5vOt9pc2umKMFep3acQX/HtJ2DEeUxKKcQwSp7cHHtiaNZSWlhIkdtcBEbesJXo
	1DW+Kuy7fbato6QXWLiLJDOKKnWZW9dCzlxB6GpPAgYqoY0EzXViMbYjJnqBt+1WrW5ktQ0LmEA
	W9m15y6fU4Or8zIhSLRFd+KGAIHz7D0Yp7BqjB9p4pW1HBYWeZ8uFg7aFo1UbnIZ5/rskTUF2HG
	1O+V747iP+x3D3aNTnzdtamjsuahCLvl2q4XyA8fLNjTF0Uuzx1ZTaolUsDMCjM/VF+jZmaFb1E
	0P39DTt6EuPdNEqLSeKXamKt/GWfg915DloTxRBkHzcTXsIUzAjFU58TWWHhU0bHDAE0PXNSLDV
	QHlJempUsEy04FMVijcjU3M+qHuEIYJ12pgLvrlPEgbgexMtVjkViytSrmo4sJfUTpNiz7nS94a
	UgA6FZ5mN8absSXwVz1dqHtNmugAixo0rOlTzjZDTZPIXGZpQlFbDn+uxD02d7knP5uCoA==
X-Received: by 2002:a05:6512:260a:b0:5c0:b5c:4084 with SMTP id 2adb3069b0e04-5c37af7c3e5mr14055e87.1.1796255485091;
        Wed, 02 Dec 2026 15:51:25 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf332c9sm10148888e87.7.2026.12.02.15.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:51:24 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 3/3] scsi: ufs: core: Enter hibern8 before ufshcd_suspend() gates the clocks
Date: Thu,  3 Dec 2026 01:51:13 +0200
Message-ID: <20261202235113.1632498-4-vladimir.zapolskiy@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
References: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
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

Hosts with UFSHCD_CAP_HIBERN8_WITH_CLK_GATING may gate their clocks only
with the link in hibern8, and if ufshcd_gate_work() complies to it,
ufshcd_suspend() does not, because with rpm_lvl 0 or 2 it turns the
clocks off under an active link. As a result no request then completes
after the next resume until the host is reset, and every access after
a runtime suspend stalls for 8 to 11 seconds.

Put an active link into hibern8 first; the W-LUN resume exits it again.
If that fails, return -EBUSY to keep the host staying active without
a runtime PM error.

Fixes: 57d104c153d3 ("ufs: add UFS power management support")
Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index eedd74d7dbdd..b96f8a5592b1 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10809,6 +10809,13 @@ static int ufshcd_suspend(struct ufs_hba *hba)
 
 	if (!hba->is_powered)
 		return 0;
+
+	if (ufshcd_can_hibern8_during_gating(hba) &&
+	    ufshcd_is_link_active(hba)) {
+		if (ufshcd_uic_hibern8_enter(hba))
+			return -EBUSY;
+		ufshcd_set_link_hibern8(hba);
+	}
 	/*
 	 * Disable the host irq as host controller as there won't be any
 	 * host controller transaction expected till resume.
-- 
2.53.0

