Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706509;
	b=CTyaC0SsDgXkAVY25FqgYKfzV3BWrwVP/YiCRdYHkPfcjEXQMoVql++Y+//HagCp3K+Z
	 061Wj9oyVV2TAg5TmJ5aqwAq9MTL1lhHyMAN1sbkpVzt1sgBxY9+tKSh6mgKA6gutKRp5
	 ot6YpgcH5PAxoGTXkoZGEvWI1KWKhwnnfzbcc01zHnIBL5wO4KAf2f+XAnCZdXolLLQUz
	 Egla6SxrDPWPqeKqToOzAiLyienzRnogAIajpwnQSMFUiKEvsWvMZzqTyvNiNWLJJ8HS5
	 kfTGZi3xDsEQSIqU+dyY4FhUtsGhc5h1f/iMbXHI3I1uvX0Mh9sD6vjay5nogJz0ywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9sw8wS1nwWpxOn9UJfYzse/KgxY5Cq1Hj2egNPumOTc=;
	b=qwRD96JcS/VNvBfJP8sUj4gMoeFu3psYJsAPNQRCrtwXkKH5+1Yw1gUCNYTfMgMJmhn4
	 m9+ubq/FxJF2cd12/OLmcHbTusJw0hkf0FKy3myQ2qMEcGILQ9N7YNXypBh1hV81nY/SD
	 ZAFhbuhMzv2Ixbgp69VP0oCgv4J7/2O+jOKGdNtSpd2wvjJPAVRYhxm9mf9WVgIvDylAx
	 SqDucq+Ek2JRyBhjdZmlXKSctj+qulMb+pMNGnpOfKEmjP7fW4mcpjpUQjqxFJ2PG+tT9
	 0ij4rWMd4uQNufKEXs1uD5iEdOKFLAhwfkBdqNeyBJcC6p+TrlQ2yuyzd++6jIRSLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z9NM9QGF;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFAD606A683
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 08:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFAD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z9NM9QGF
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso15069775eec.0
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 00:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706508; x=1799311308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sw8wS1nwWpxOn9UJfYzse/KgxY5Cq1Hj2egNPumOTc=;
        b=Z9NM9QGFCyhOkjNZ+t94jbuEsdNdHuoIfC6/HxAF+ps3e1zT8z/j1iYDQHZh7eSWjb
         DIXEoG9OX3qmmA1au3YX+zTePzi8IlECVkIim8f5xFdYilmg0T8DaIQ8KrAbiR2Ja2LP
         FgSn3BRWfCsxphKMWxoZRL4UiCtw2Bmel7z4iyDfzE0YytmWKchY1IZ/wjS3e1R7nSPh
         oCPXVGdL4WcMYs7wxGt2BPgQAqtJFPtoRCzBkqnX9KwDi4mH0ZOfhjk1e+5dhO8J8zN8
         pgAVRVPUwB9nT8Q2Du3jlhImoiMfjV65L+V7vl7mw/U1DR/itz4hOf+Awl/PLKBMfpFR
         /A0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706508; x=1799311308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9sw8wS1nwWpxOn9UJfYzse/KgxY5Cq1Hj2egNPumOTc=;
        b=Af/Ypr21mySdIXUUAommnSWWci8QoQCSTS89wfjrqXmEpLUiBowLjDXTtLBk9CBwUq
         XQ/qzFKxukFeqhO9JH9Wl6li8Hp2SxlKM37b03lf3kOY6RS2TuoLZr9hNGMXZl74JJTt
         mnrAcMncmyzahbXmvgcws67jDvCcY/yrpqCg/Uv5Lkl5kkIRG1+MDmyefSCDeZ5mwpl4
         KtCbZWboDkeaYeBYs6RGG5fXS1GtviZ0X6jICY4tWw/BB+iG6rs/K+tLjdqSDJBM2jM4
         906tfzMfn4dJr1lMPH1zc9HeAKUgiwuDQo9mswSvXX1C9FhLDm5XKhMCORBHQ/CRSooR
         wVTA==
X-Gm-Message-State: AB4q+uFgX3qA0Q9aQI6mrPQ9pxoUTWQhQoudK56pawzcudc93nTUQXxs
	MLGg4PLr+HLDBg4Aai9VEz2MxYjfYBwu4pLg117dXOrOf+kWL8SAw6T02D+1Og==
X-Gm-Gg: AZFdTZdcHYijBwV0Shs4h02QnZmZ+xPxXoZ8v73n2fi8Ju1un+4eizytT6UhycmwYmC
	Xikc9h+z6NzcVNsrjudwrLBfaDz2UOMqC/YZRHTaKouQ3bBr3bvesG72Ct1wZNRfqAu2+nUXaKD
	BeWyUMC2rILD99u+H7aVZcK5NeiKQzD6yTvIV7aOHxB0hVYA6fR7abU1Qori9xPzKYuMN/Q9kFo
	1JIRkZespjlEf4H0ILfiVcP/lnmPiLf4fIksoJcsW2AA2ie1fdp2uum7uhEAYAwkg5mJnp/1QRe
	yOAdNhpdc8DmicsIQ6ospz0NzZTXI10bahnn6LLUt0va1JAXDveR/4mjiD42l5zSmc1K7w/WvDN
	hdSTnXKXT0AzW/4DViF4xVIBomo3KakThe/OHBf+3dzHFzYvWquLKiKrBvb8QF0SoSsC6ry6/ZM
	kop8vwUbJX3TK3V9jjXYgVSoYK6NgVp1+tAbWORp0UopMvxDcTP+nac/thwPRE8jgkno/oGoFnI
	XMsQz4kCgXxHHftfzgPVwUgXI8OF5MYIBSTUxWa4Bayx1gmO5kwU9Uu5YrZvAnxcblWYa5gRUO2
	f+5XmPQdh0v7mDac716ZOJ/AJu35ujBh/q015roQVX8JlA==
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr46357545eec.14.1798706508355;
        Thu, 31 Dec 2026 00:41:48 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm76270874eec.29.2026.12.31.00.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:48 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scsi: mvumi: Drain event works before freeing HBA on detach
Date: Thu, 31 Dec 2026 15:41:38 +0700
Message-Id: <20261231084138.633091-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231084138.633091-1-congnt264@gmail.com>
References: <20261231084138.633091-1-congnt264@gmail.com>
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

mvumi_launch_events() schedules dynamically allocated mvumi_scan_events
work items on system_wq, which access mhba and submit internal commands
via mvumi_get_event(). Neither mvumi_detach_one() nor the probe error
path after request_irq() drains these works before calling
mvumi_release_fw() and scsi_host_put(), allowing a use-after-free if an
event work runs after the HBA is torn down.

Allocate a per-HBA workqueue for event works in mvumi_probe_one() and
drain/destroy it after disabling interrupts and freeing the IRQ in
mvumi_detach_one() and on probe error unwind.

Fixes: f0c568a478f0 ("[SCSI] mvumi: Add Marvell UMI driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/scsi/mvumi.c | 14 ++++++++++++--
 drivers/scsi/mvumi.h |  1 +
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/mvumi.c b/drivers/scsi/mvumi.c
index 13edd3dfed32..feadc1cc27b3 100644
--- a/drivers/scsi/mvumi.c
+++ b/drivers/scsi/mvumi.c
@@ -1755,7 +1755,7 @@ static void mvumi_launch_events(struct mvumi_hba *mhba, u32 isr_status)
 			mu_ev->mhba = mhba;
 			mu_ev->event = APICDB1_EVENT_GETEVENT;
 			mu_ev->param = NULL;
-			schedule_work(&mu_ev->work_q);
+			queue_work(mhba->event_wq, &mu_ev->work_q);
 		}
 	}
 }
@@ -2492,9 +2492,15 @@ static int mvumi_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 	mhba->shost = host;
 	mhba->unique_id = pci_dev_id(pdev);
 
+	mhba->event_wq = alloc_workqueue("mvumi_event", 0, 0);
+	if (!mhba->event_wq) {
+		ret = -ENOMEM;
+		goto fail_init_fw;
+	}
+
 	ret = mvumi_init_fw(mhba);
 	if (ret)
-		goto fail_init_fw;
+		goto fail_destroy_wq;
 
 	ret = request_irq(mhba->pdev->irq, mvumi_isr_handler, IRQF_SHARED,
 				"mvumi", mhba);
@@ -2518,8 +2524,11 @@ static int mvumi_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 fail_io_attach:
 	mhba->instancet->disable_intr(mhba);
 	free_irq(mhba->pdev->irq, mhba);
+	flush_workqueue(mhba->event_wq);
 fail_init_irq:
 	mvumi_release_fw(mhba);
+fail_destroy_wq:
+	destroy_workqueue(mhba->event_wq);
 fail_init_fw:
 	scsi_host_put(host);
 
@@ -2548,6 +2557,7 @@ static void mvumi_detach_one(struct pci_dev *pdev)
 
 	mhba->instancet->disable_intr(mhba);
 	free_irq(mhba->pdev->irq, mhba);
+	destroy_workqueue(mhba->event_wq);
 	mvumi_release_fw(mhba);
 	scsi_host_put(host);
 	pci_disable_device(pdev);
diff --git a/drivers/scsi/mvumi.h b/drivers/scsi/mvumi.h
index 1306a4abf19a..c40d9a63ff2e 100644
--- a/drivers/scsi/mvumi.h
+++ b/drivers/scsi/mvumi.h
@@ -547,6 +547,7 @@ struct mvumi_hba {
 	struct list_head mhba_dev_list;
 	struct list_head shost_dev_list;
 	struct task_struct *dm_thread;
+	struct workqueue_struct *event_wq;
 	atomic_t pnp_count;
 };
 
-- 
2.25.1

