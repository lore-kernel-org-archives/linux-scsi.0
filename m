Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185991;
	b=gudTEQzERxFQ7yImE8Xl9Lr/OrDx50T7TyF8vKzYBBmHKL6dZnozB9k69EfK7qLl8CUa
	 6F1LMOOG7HAtbZnmipQy2Pb6FdHGTovj/WdRVAgPGoa7uXYZYtQ2uIbjDCgmALU3adIdO
	 xDTX57OPQRbKbrTg7XmH1WSm2egc2NWXu88hZeeIxDkNtyJR4psiFXRvxO2+QOgp3n7/k
	 8D0lnsXnddPzX7LI72V/eSjAaAcdpI+IOzCyGaDklxTeFs8qAV8DyLT6tY/RGD/PTheDi
	 kdHwCwFdTxDYpUzXz/nEYXyzSsOLEdqOvFRdO0to22bEDtWBohNofBJgPcVUzx8S7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BPuqNM6g2KVNwbFplWG3FRMuzD184RSLpu298kfAM4c=;
	b=g3h6E/XA5mNGYLOUov+3sa+QuV+5qxLkKvvb6HXHUaHWDPxCaOiphEuDB8mk5oKscu9T
	 N7Tq+ZvIDoW+DDlvkeiAIiNa91uW2D9p3DpD+HB9fppe+7kDSMNoaupDpr9rChaPY77AA
	 D8oGiYNSV14f3MJ/Qtt/EspZhdQoUgBSvYV9qcTKYDSlKw7LoulYEMybfMSnCHVlQPIMM
	 VlCvRYNH5Io+DasbarPr8Ks7Nxsaoz3RHARNbmQJlw9GKBev0PYnUe5X7oUREwBMMvAe1
	 Ai9f7QzaVbSHMG3GYvgRhAOL+qGOwn7Edq8JdDTZlj1YK0D6OQFfOTxup1tFiAPfRFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpIKmd0w;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA60606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 08:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpIKmd0w
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so3045406a12.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 00:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185990; x=1798790790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BPuqNM6g2KVNwbFplWG3FRMuzD184RSLpu298kfAM4c=;
        b=wpIKmd0wYBcWjULuNYWu7hui4YJwVfvTzsCnaesiUsEmqSlfVI01jjcebvQXMAe6N+
         +blaUHhmZDkldXnPC2Krv2q9OISKOxSfx8xyA3eArjNblzMEu4uM8x6vrAWOLRTc++Iu
         YYgCqN6yj14qAYpkxeGknXkieDrmiFf6uW2sdtdpnHGivTxDRoQtGPYQCsUz/iBsZez3
         HwE4K9/aEGoeOsRwbxb01pd+ma3ytnCozUWULn7LtQI6vQUuM+gN8OCoGYLsV80H0C0R
         8W9qBV8eujEJIgmbkYR0WYWS77V4XDCfAveiG37Ph2qabAoEZk4WJq4I10sFr9O/elLb
         zWGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185990; x=1798790790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPuqNM6g2KVNwbFplWG3FRMuzD184RSLpu298kfAM4c=;
        b=YNavsezEQPXHYzFbYbTsO5dXYW52bpjbWMI+yEatUA7XEhwznZ8oIWiFgb6ShhMMK/
         Ycb8LSrSkdisMl1tBxKJFHTTP8daOEO5jLWncsByUcGwYGtvFhMwzAnFPl4BT7Z+fn83
         MYpW2oZOPYSTN4AiS/ptoBfZIfHJ/GOYP91pJXlGptBzIScQ88mVD/QfN7WHQJv+lCHF
         7dD9DFiEw1AksBIWXSggK8A681zF1QSJmjO76oiNM2Aw4AHRZby5Dx+dht0tFmIluK9/
         /3zGCJVKL/mT42TGqN9A/3pTrVySRThVbkmgr0Hf+xu6dxU6+07ii7JS7X9YZ8uI28sk
         6nrA==
X-Gm-Message-State: AB4q+uF3Y9Xx3NigGFVljjqckQVlKr1IHSoLkoOXE9Dvp7N9/WpEcJyn
	SEgc0LhK+rFew7XLYTiFLKo3pS4Kkj094r32aXKpdYj2dIU15zagRARuODxHLNsweKw=
X-Gm-Gg: AZFdTZcRzEFuvAo2aoE2UM4I9E56adIIqD7HtBv9J4Byp2OuQJvN7ZYlyB476v9/Pur
	uE8cFcBNt/XSSZ4joHtp/VJXYjJc32d0eYXMml3XiC3FkaeOJ7B5P18S/79lbI7Cpb+cBSW+duA
	jeL9QbvSxdfSH9nTrHhkO1K+c9bow6RufDzyU+1nbTCqe2PMUUTiGE0dCoSXPdUSzdVAgIfS5C8
	jprXybm7foWs3UT3/JTMIHrZljcpEVjmWJWjCe9hc83RYFWy2YqAwm5Z5KppVR4fU54MhFeyM7U
	cl12LFwqUEAKgeNZDg8Ntl7IGRx0EBvbi2ycw8iRn5QZ3dum0uJDtyYwapFq4hlJyXfijlUwuM2
	nV06qDawNEE59NhZEGIqc5+Du7eilQWVHYDbDvl8NTj+QQxfWBD8ZNj97R9Wl74iwrOurKYx6Bv
	Rm57FuJMfrNFB2XpV3fPv6wk3UzDlFLXXRLeFTbfDBUkBslRKOFF2JOoQPg+YqT4hTG4vDrVy+a
	4ACAHGGW7XeOlop22Hh42udIIW4LbpPVvI1jiUTAdTmOyTZ4VcYJupbFj0WImZHhi1x7IVHKxi2
	ikFVVtgm+nPbKxNyBVOBSI8YM4YLC9i8cxDhkQ65v/e2l2+iAvUtoEyLNW1XDauEBhIrYMoxXXz
	Kkc0gJzaK5DkzwK8cVKvxqpUM4WpA
X-Received: by 2002:a05:6a20:7488:b0:42e:8e41:3892 with SMTP id adf61e73a8af0-430dfcc33ebmr11235507637.42.1798185990521;
        Fri, 25 Dec 2026 00:06:30 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce46f97995csm383635a12.20.2026.12.25.00.06.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 00:06:30 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: brking@us.ibm.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: ipr: Fix host_lock and ipr_driver_lock ordering
Date: Fri, 25 Dec 2026 16:06:28 +0800
Message-ID: <20261225080628.35861-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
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

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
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

