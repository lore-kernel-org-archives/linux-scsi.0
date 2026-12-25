Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189880;
	b=WTi5S/n1NNK0ypQjX/OAaZTDEgWCILGT0NtyQXEYTuaRqYyztclulMhA+oCeDiObnh+h
	 xK8eTpDIZaHMBoRHpx4D8nWkWTCwdT4aNLga6FKGgyYSpgp9bPaFJUBXS4kl+b4eCR5FT
	 bGXjWv7TkN1D0L+DkEJFHHDmu1XpnQy6rPIICD2lLO35gDyaZlskuaZANzAGGhq6cftXm
	 JVIjsV+kOH8m/T3S2fMbzxBCMyplZO68OFDMrZ+C79At8dew1OjtDlYjta+7nlSDv65n5
	 ljYg/3Qca7apa5SGgysEMaCR8UWzVZyaBnAfOZRFnYflWNf0rzlKf4zwwadB85tB6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SPtYGQGw52h9xCp0HBsC7IHATSzVOXrk3A8m2A8ZSTM=;
	b=rJC5wq5ycXTtl9AuYrqiY427DMh7Wn0hkQ2lKR5ieIYbMTeHigE1GvupEKSlqO5IWsMK
	 sEY67ZdS2uyP2w+6c2Ao4yVUukT7GXOuo5hm3yfBniD0nlr3kcu4LuaLLrWUKzgIuoyrf
	 2fGX2VMVNWJQ219pbHMtD6bXfOEwBAzToZRL1YTZ6rTBwLm2JpzWPAVJoJ1I1RY2SnLB8
	 n6C3SKTiESIrBCw8dHM0f8utb3jmcVMpbEGvjl6I7M+IH4GxJXMw2wbMeA26keXaSJ6f6
	 SHjkuvTLyCLKp3JNcApnfaqtYw8MssX0yHYkfKiWEP9HEIWANA7nk4e9sOy8NiDRuAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wg4IeJTV;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCC1606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 09:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDCC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wg4IeJTV
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1530350a91.3
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 01:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189879; x=1798794679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPtYGQGw52h9xCp0HBsC7IHATSzVOXrk3A8m2A8ZSTM=;
        b=Wg4IeJTVul+t3dPMjxYKUCvpQDwZc+7O+7F2gTOPv0X+H3SzFow9bUkulNYh27iUYo
         OcU8v4zZRgBOHV4xHzOmNtt+cqAjnGNOTgVa0hqnOTeZjPynHrI3IYSd455QPz8A/A1g
         koRmixB7bwx9AOVBc9VEQ2DkUZ+hThzr/DeHK3biMjbdHDu9sDzeJ2gUOoBcpT4nBkDV
         ONwMBmRYxjZdtA1VUvQz6E3BWBG4RIvvZvUcW6Hlc6e/O7eLOgn/0c+cLeIiMyYX2eF7
         wDbBse80oyVVJVCoYzplJsbvcZ/nCxGz3zCNWXj1+oUKHjtWuYaMjD1ZHXySg+KFI6kB
         jCtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189879; x=1798794679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPtYGQGw52h9xCp0HBsC7IHATSzVOXrk3A8m2A8ZSTM=;
        b=B7hiNiOdCDJ4pM2P1JxGiBKHWB1ISs+IqT9/5GN6JAqcBx6ZXOd5nAQfKGXkqWbOt1
         3Poo/5D38wfiSRr1LxXOhLrufj2/J9pOMeQbIGwJzC08sHsBgJnXBvg2nx8R+g3+Bbh3
         8kN6BcuzyoFp/UyqvsiiDVIounovIpqBYLQdqGsiy5OwJNxrA+sVisr1SRfXHaTP/lqg
         81wMDb5qsDCD3ddeS/UvrlSbjxTscmg1WEagor07mVmUNq3DDZYaO29iOsVCZytgoqWu
         nSsDmu0FX6tB83Pf2E4iveiFAv4uMeIy4pK3iwmEDxlsp/TKH57mqLVrUxiWWv+9PldX
         SZuw==
X-Gm-Message-State: AB4q+uGEDOB2xHa3rygkgbiATLNGWg7rGvRu9ydQCcnQ73zx9vNgNM7o
	3ZA9fB60mmtiWoihrqiPXko3+LCJ12syVQkzdro0kGjS2fpKwuYdrJ0rZGQNUA==
X-Gm-Gg: AZFdTZdGcaxeJ14VcywIwXqCTteF4Rte3lz4tRidNTEL6LS0y4wkUrjW1SDmw9QVoKz
	xO9zoD2tzfzCn6/P8NoVx+aZyUqpuKMZWDLE4KSzvYpN1zpjXL0foYJBAs8mGaXL/mmYZIzOfMd
	8hLskEgMTdj2QoH2OOCHi3r0xxI95MZ5BLCzar60X5MQwgTA9c0Q4eQiH3Nhsp5LcsyaZOvmI2S
	da0ryl89a83mAsSlab5BNEf8/xiEf/ETDoa36wpl5Hod1gVdd1qBGCZZL52aujFBaQg+S5pIfq4
	6W0ZKMtkzixBnGXe80Ly++/FKNlj+zpyvar+CwDzrTFCYYIhr2LLvrijXU2kWu/IreWJKMF1mRm
	SH9L9BuMAiWlTl06UVz3XXzs3XIMRq032PUINtzAZ0y8/ulLmnlFwHLWYC9Vqj5RZEZvDoi5hLn
	04uNBDB86yWzVadmxAeaFumJSNHnZSN3jsRwKSPU2gHJoSI7jk02CnKgRPA0Rgxo13DFbddT3bf
	7i/EKUpxDQgF5RuPo+eDXuHZhTJz3dGHeBrbO/ql3gsu+DX2Ee/aRHk3ul75jPaAqZuCpC2y88A
	e9Al6edk9TdSTLLo89LI2AX3QIoH70qQ8WVarwTyH8bOg768c7TTpITwHYgt42II8LafFLKr58C
	Q8JeaKCw=
X-Received: by 2002:a17:90b:5348:b0:3bb:97a6:1574 with SMTP id 98e67ed59e1d1-3bbbbad0417mr8213942a91.55.1798189879031;
        Fri, 25 Dec 2026 01:11:19 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm30775985a91.12.2026.12.25.01.11.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 01:11:18 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: hisi_sas: Use threaded IRQ for v1 CQ completions
Date: Fri, 25 Dec 2026 17:11:16 +0800
Message-ID: <20261225091116.37845-1-ginger.jzllee@gmail.com>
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

