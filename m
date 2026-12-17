Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497272;
	b=qf3AngWQDtb2VX7T+jJQGO+Nf2K+ygpmLxxEbz8JVZZ/F21NW58VHPc5ZRL8HP19D8qQ
	 B++WjgEwPO/PbX9g9+C0vn97i66vtGiXJiCm1ojhjQnoQiSccQBnDhOnDFCyaxva6WjNu
	 cyQVzm9XKZ+FY/h18iircB10waP6c5IQdsMgFOtLIibmtq5GelSyfeo+xH85D9uxSqJR/
	 KkbpXQIJ1dti6ckvcxKzBwqqCQXj8SL15kbP59ZsHH3kP5XbTRRfZt2YOZr6t20BO1vtb
	 3RGkwREDHLlW/+D8RRNP1Wu4POSa3ioIIT2Xt1myJZvHDJmI9dN0ROWySogpeV0JeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
	b=m/sd8RwxlOJMDgp47PnhtNDYqD91wNPI+TUbJVLiuCxSUZ4CP/7zgjoe5MjLtAy7EGSm
	 QKYlRakObwGQgxqv5aTe1GJKYaBLOx8xhGsiYD+4YyPGiRqjMRSyGdomJpemZhMtl4biS
	 DrbzeRpu/9EWB7IzUsp11zn/bZJggC4IDCi3hD8xm/cve6CZShN37hGSH9BAxjEmzxa2W
	 gk4sj3syVw62p2wiPtd80H1gRGTrQtuuTowmplTjS1wCUEAonpCJSP9t8mq1ufe5vFlA2
	 Hf/DEQheGmzq2oy9UTiNnBDi19t945Celj4xbHOGzQdhwAz9nSRu8b37cQVI2v5N84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QHxUA81I;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30FA606A33F
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 08:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30FA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QHxUA81I
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so423559b3a.0
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 00:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497270; x=1798102070; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
        b=QHxUA81IoDegOh/wBmp7U+WivEApxhZ+MB4Ez9mPUz2GmruoQX+qxptCg53lAlFu0Z
         H0WMzwICwncCw9jInH1bt/w7AY3w7+BDN3ukP9MeaC7qom2Zs//sN9dE8kFrc9X8iwOp
         4KPNiBYTOplUBsIi6joiYqep3rikhihg+ikreJt00V7qeTdz+0tFplCXiKfdO/pReGq9
         /eU7hxhsA0xexHb394m+0A7rvgBd+H3HO1ZoSkyPnSyXXu97gyYGzrlRcaKOOFwHn5EE
         JK5ADTOlnM+UJiVDnanCAQKG5hvJKVs/TuV4nvKzr4ygDlBfCii+Baw86GZ3MQZbQD9u
         fvIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497270; x=1798102070;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
        b=GRwl1imL6+iwwTiKgsHCjiHaZoMBHwUmkNsCcjj3MjYraLZUilTQDJEDysrAiMFMi+
         MJQX6ke5mHKfISpKT6BRHkNI/+YdF4Ew4juSAUBb+siMKDdK+VTWwSRCQ49WHKw3nUDk
         ANvUYq22xinCthbmICw44PMcYWkpKlV2BSSdJ4jsJVHWhZwULS4LDWrwHVLkNDv6He1n
         xwYChIMUN/G6FJPfCpb+tnAveaquOnGoFAzQfJFx42cyOj/CglNu7DA6wPByPaN54FZa
         IeNZG+/8L1WmZj7on9uOKW4xR1Npyn1C4ZvY+lyyarw+fP9EFqYT6fcQ+kGW8oIG9doz
         6Gzw==
X-Gm-Message-State: AB4q+uHe93fhE0twhyRHMSOk8B//K4wsNDVrQjwR31LSEulc+JHenbIK
	IJFpvW5R5iuQSijZBsXt1TBejfzXz4UbKFakEBR+8dP28McZDpXO418Jubehb32ko9JwgL7IKam
	mA5t37h7+O50yReD/lQ+YSrqfLwrWUx64y82Tluut7AE65BiuNm94qLqw8GH9bbwAZywh9CWJBt
	lK38YX1kj1BD2O7JClXV3F/P3Rc+TeCPBdjS9zSFnuXz2Fd53nN1UF
X-Received: from pfbfu15.prod.google.com ([2002:a05:6a00:610f:b0:8a0:ecf:f0fa])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5247:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b96fe83523mr848398a91.1.1797497269841;
 Thu, 17 Dec 2026 00:47:49 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:01 +0800
In-Reply-To: <cover.1797408126.git.powenkao@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
Subject: [PATCH 1/5] scsi: ufs: core: Cancel flush recheck in PM error recovery
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

When ufshcd_recover_pm_error() activates a suspended device via
pm_runtime_set_active(), it bypasses __ufshcd_wl_resume(). If the prior
runtime suspend set b_rpm_dev_flush_capable and scheduled
rpm_dev_flush_recheck_work, both remain stale:

- A later system suspend does not recompute b_rpm_dev_flush_capable
  (updated only for UFS_RUNTIME_PM) and skips ufshcd_set_dev_pwr_mode(),
  leaving the device active.
- A later clean runtime suspend can clear b_rpm_dev_flush_capable
  without cancelling the pending work, so __ufshcd_wl_resume() skips
  cancellation and the work can fire during ufshcd_remove() after
  hba->ufs_device_wlun is cleared.

Clear b_rpm_dev_flush_capable and call cancel_delayed_work() in
ufshcd_recover_pm_error() when the W-LUN is not suspended, matching
__ufshcd_wl_resume(). Cancel asynchronously so error handling cannot
deadlock waiting on a worker blocked in ufshcd_rpm_get_sync().

Fixes: c72e79c0ad2b ("scsi: ufs: Recover HBA runtime PM error in error handler")
Cc: stable@vger.kernel.org # v5.10+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: On v7.3+, failed runtime resumes leave runtime_error == 0, so this
triggers on pre-v7.3 kernels and again once patch 5 lands.

 drivers/ufs/core/ufshcd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 50476ef31160..ea5454b2eaf6 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6954,6 +6954,13 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 		resume_sdev_queues = true;
 	}
 
+	if (!pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
+		if (hba->dev_info.b_rpm_dev_flush_capable) {
+			hba->dev_info.b_rpm_dev_flush_capable = false;
+			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
+		}
+	}
+
 	/*
 	 * If wlun device had runtime error, we also need to resume those
 	 * consumer scsi devices in case any of them has failed to be
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

