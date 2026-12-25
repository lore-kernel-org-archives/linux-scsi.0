Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189790;
	b=MQW3q/G7mzJm/CnMqztL8iqAilBzood4ee3YXFUiDAmn3lMMHvrTD/g1yloTEm3bRzC0
	 6+MQyuVDj5FpYI7zneHGg9x+ceUX0vPVeH/Ipn4VtSq5V7AZZMSnLPglk+Y7YGq+nh0hy
	 LQZKrqI98Jq0yEx63l68vUsEEf5YZLZ4rTtLfrux2p4YFj7Vwbnm0tSIMsOQ3v5o84rz2
	 MwWHIWdLYEOdVCwpk0viEBWUXwKk4ET1h6CmFAjyLGxrx/LlsYmuTdxvsPvz91ZN+zQro
	 pAPWXNmD9MJPNqQmISYcxLRlYpfa9mN8QRK6rSNgt9lUIlpn9kFGwO6e311I9pvRMzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SPtYGQGw52h9xCp0HBsC7IHATSzVOXrk3A8m2A8ZSTM=;
	b=0qIHMV6pImu9PlmiLtwM9jocqw+fVGJSj9fn6o+tdPSrCvxNd5/Ey6AVBvc5s4eh4SaV
	 joW6ZDSYK8GrGa6JZPSbucWSjF1JXEEmYzwTKQsl9zZ0hpWPaxSa8JjumFFuz+jYhKamJ
	 mIsrbzenDTS3vD87cBp8e0h2UgmAp4oYiUeq58TXUdHX1zP+oVYpZqiIA89bYpEvg+pp4
	 ANSZZbSZ1d1GDy9d8DgFUF7shNhGzaS2ZU1HyzhDC1dXGInMpaAewqdenN4WGJb/hjLUN
	 Ksndv43YwAZVIUUyyOuZP7jBBDRhqhT45FC0AflIT1fMlgSbzZA5F+1j4D1Ns1DNr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNVTdaes;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FABB606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 09:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FABB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNVTdaes
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2193165b3a.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 01:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189789; x=1798794589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPtYGQGw52h9xCp0HBsC7IHATSzVOXrk3A8m2A8ZSTM=;
        b=JNVTdaesK9n6m0ZNECYrwERjm+na1DSA7BDKBZvwJVh1DJutcElQKy9lwlkGPMeTrT
         FCMoy6My8sO5JArzxI5quuhrwUl9IGKOYvP/BNqV/Qe8Nw33dLWJfxV8V2ZW/e6FHs4R
         tNh90aGGpjruGc4ceQ3lzb5wYS5ioTkJIJBqCtjT410Ex93xOTrJqhuUgm75n0p7lkIA
         gR9i6bXC7YmDoMOwg6PFeSuA2Kib/lGNsAd9Zde7RD0CgjJ31ZjqLm9gprMM3E+T0phG
         9BbBna1byME58MqO/7DgdFzLHUiZL3Iz4661vDSS1VnB9YymeR8qs1Wm4BeQksuJpJFw
         K4Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189789; x=1798794589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPtYGQGw52h9xCp0HBsC7IHATSzVOXrk3A8m2A8ZSTM=;
        b=ib9x1BRZye/LmTt71pV5CUuzXkYQlgvcrq/6hilEJunIh1ZXmtW17N9I8gaRebylcV
         /7VXT3GWWZmVeTAhIzYAz4IuaMYaTAMjj8OeEYyh20Re+4Id2V+OG+QMJwt7pf+RHp0o
         tXljNYGLOmTS7OtYFmetD9kF/vwe1wKSp4RNs0VjcgDCQTDHmBHPk75AuJarbinJktIH
         afmb418Lu3WYVhwsmdvKfqZHsB5y0Jy83KCrCXejeYH5xGLFY9j85EM10AnIM6+LFVXO
         np5wBPAXTwH/GyuR4Pt/xE42a6hu7OtGtMkmyTa1uZk/x+mmpHXpn+UE4MmsXWDbE0Aw
         h5Kw==
X-Gm-Message-State: AB4q+uFMEatIBiAp9SgRmww3jOKkVcB+de3IqAB6mwsXOTe3kHfzcqxV
	tfl+F6NAjW8eOI1CPKtS5MF5gcIOAuV7Nri8CxZjWsyHsWTi5wp9jk2cjyNaHQ==
X-Gm-Gg: AZFdTZcCYZ4x5R2KZ7Mp8N8dqo12c7sgp7Dao2S8T1CEPuYcjbqJtM0xWJPxOTT2Iw8
	qy973Z3ltOs37QFVOwGa3v5/EyIg7EXuo+iw88OWwPCmXqQCc/UQO2y18YhtsTtf0sRJ4wek5Xj
	6dDWEWo42RiG0zib6DTr5tiug6gSIbTIxZfdNEiPtSaRSt/binCo3zUNcWmeRxGIdIyW/JmyD/V
	u6L1M7pZ46K6fiti5bmWI2gkBLTL6AZRlqkWz+M8HQJn5KQ1YXBNMutg9TWamaW0UWYzgzbvj+q
	SBiVJlur349TLpuuWFUkh3UgG/1pznSOu/Fhd40u0BLzOfA/De73BhCw8dU0g1B7V1njHCxwMgf
	yVKn2H5TDCuQJxg+1+hJ8+vlr/SoiIS3p4EXCSi6+EFOzVBlBaCBe5shdqRmTJrGQVpeJDWRnLG
	xIDU1I2djxgZ+9pxUWTFtICaZXNaJhf6i0fX6RENMMc3QkrDHNl/QQk8IdxUeQqLFsM+gUN+eQP
	2mQ3AP10FMVHEfcCGDs8z/tUag6pOk95ZLyw1vcUf5ZU9fnzK9hmBpBSI1/rfVJlh0YlsxaGuuw
	rL2uX1dIFqX5NLKpX3rY62l2f7DB/pyIe5uv5Q4rMeXBDzibrxg9qK9ktgkUvKm0yy7RtheVmzv
	cOIMitt4=
X-Received: by 2002:a17:90b:530d:b0:3bb:da18:39e with SMTP id 98e67ed59e1d1-3bbda1810f3mr6986818a91.17.1798189789529;
        Fri, 25 Dec 2026 01:09:49 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm14537570b3a.18.2026.12.25.01.09.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 01:09:48 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: yangxingui@huawei.com
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: hisi_sas: Use threaded IRQ for v1 CQ completions
Date: Fri, 25 Dec 2026 17:09:47 +0800
Message-ID: <20261225090947.37736-1-ginger.jzllee@gmail.com>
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

cq_interrupt_v1_hw() completes slots in hard-IRQ context while holding
hisi_hba->lock. The shared core takes sas_dev->lock and hisi_hba->lock
with plain spin_lock() in process context, so a completion interrupt can
spin on a lock held by the interrupted submission path. In addition,
cq_interrupt_v1_hw() calls slot_complete_v1_hw(), which further calls
hisi_sas_slot_index_free(). It takes hisi_hba->lock again, causing a 
potential self-deadlock if the slot idx falls within the 
HISI_SAS_RESERVED_IPTT range.

This patch splits the handler as v2 and v3 do. The hard-IRQ part acknowledges
returns IRQ_WAKE_THREAD. The threaded handler registered with completes the 
queue without hisi_hba->lock, which should be safe since the thread 
serializes access to the queue pointer.

This potential bug was found by an experimental static analyzer 
for concurrency bugs. The fix was assisted by an AI assistant (Claude).

Fixes: 64d631873258 ("scsi: hisi_sas: lock sensitive regions when servicing CQ interrupt")
Fixes: 27a3f2292ea2 ("hisi_sas: Add cq interrupt handler")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/scsi/hisi_sas/hisi_sas_v1_hw.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c b/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
--- a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
+++ b/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
@@ -1480,7 +1480,7 @@
 	return IRQ_HANDLED;
 }
 
-static irqreturn_t cq_interrupt_v1_hw(int irq, void *p)
+static irqreturn_t cq_thread_v1_hw(int irq, void *p)
 {
 	struct hisi_sas_cq *cq = p;
 	struct hisi_hba *hisi_hba = cq->hisi_hba;
@@ -1491,8 +1491,6 @@
 			hisi_hba->complete_hdr[queue];
 	u32 rd_point = cq->rd_point, wr_point;
 
-	spin_lock(&hisi_hba->lock);
-	hisi_sas_write32(hisi_hba, OQ_INT_SRC, 1 << queue);
 	wr_point = hisi_sas_read32(hisi_hba,
 			COMPL_Q_0_WR_PTR + (0x14 * queue));
 
@@ -1522,11 +1520,19 @@
 	/* update rd_point */
 	cq->rd_point = rd_point;
 	hisi_sas_write32(hisi_hba, COMPL_Q_0_RD_PTR + (0x14 * queue), rd_point);
-	spin_unlock(&hisi_hba->lock);
 
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t cq_interrupt_v1_hw(int irq, void *p)
+{
+	struct hisi_sas_cq *cq = p;
+
+	hisi_sas_write32(cq->hisi_hba, OQ_INT_SRC, 1 << cq->id);
+
+	return IRQ_WAKE_THREAD;
+}
+
 static irqreturn_t fatal_ecc_int_v1_hw(int irq, void *p)
 {
 	struct hisi_hba *hisi_hba = p;
@@ -1656,8 +1662,9 @@
 		if (irq < 0)
 			return irq;
 
-		rc = devm_request_irq(dev, irq, cq_interrupt_v1_hw, 0,
-				      DRV_NAME " cq", &hisi_hba->cq[i]);
+		rc = devm_request_threaded_irq(dev, irq, cq_interrupt_v1_hw,
+					       cq_thread_v1_hw, IRQF_ONESHOT,
+					       DRV_NAME " cq", &hisi_hba->cq[i]);
 		if (rc) {
 			dev_err(dev, "irq init: could not request cq interrupt %d, rc=%d\n",
 				irq, rc);
-- 
2.46.0

