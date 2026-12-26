Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272260;
	b=CyBwA6wuI0QMhZUajoOjsNoOW4hN61Giiochhk9rS341DaeHCTfNy4024kx7dkUbB8Vu
	 WcP7QsvCC6Npl6GM0SQtQiNXg5/i6d9seqN8PlXyCNcvjXfAAZNFeSfa+T4rKLihESKXf
	 D53l4dthNeHvhaJV4PwBlGarX3V0x0xk+i0d/z1/2UDNQHikbkMdW4plMGqn1z92R7CSD
	 ZtFhacn0kRA6PNw0gXzqN/xbc4+yhwTVpkl2quEMyW20vouwQcKxGxDiu9kJeniqVHhwT
	 0krch0/5z0pviQ6eiZxUt8o4VsdOgOGpjG1wmjBP/X8Uj26P+A5FpgZBT+vjY6hmqQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=PqTkwIuCn3HNZSf6xi5F8jvN6lxlu8XRbQvmflmplqI=;
	b=3fugf6wf9QuenaRxfELyvuy0noGwG71mZqFXp2cQaTSOpKOVU0DrpuKs0gk4rbsLeTyV
	 cSAQuMALfhpfwIi1lY9GbXdTjsqC2FmAUsaM2PBVViciE7Z9CvIReKG+oYRBVnO24uY3m
	 ZCC8lduk/WXEDwuhdT/AsN4s5jbfQR/hLecbhXDZsu0PKVsA4vp67o8O8gcATfMl/0YgT
	 N50gPPMkEQw1tjWHamIGJYiJFW+7Ag78efmvcQkWGA9rdTuq5i/uG2oW7Su/Pi17IfbJW
	 vYrteTJvbPyFabpOjov4wDBXpn3isNxAiUuJCnlAEO+wfxzlOpeamDNNOgoz7kpC64A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dlMRTE4x;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8585606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8585606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dlMRTE4x
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so4346723a12.1
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272258; x=1798877058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqTkwIuCn3HNZSf6xi5F8jvN6lxlu8XRbQvmflmplqI=;
        b=dlMRTE4xLAtsqa2ArSYL2lE9mpNI/97Eyw9e4jHcv/lA1n3NAj9U7yLhlQk/bDe5Ki
         herxkocYNWeo9VUzcKGUX3L7kiuZm8VMtO5m/J9rwjsAAMPURsd9wi7q3MNtoP9f1ANM
         +/C1lkrs5ojBrc273iKpvXDmZqKsKfonkgfLAS3Zoat8qtXDuk3VfvMwyKpPhBbqH5F9
         rv22CRAOJpMKHqCmV/qlU8bh+nPa6XU57ZtHqI9J0JNO5hAMOLp5XH4fcW3ne+g23dtl
         E5kfrDfgBsLEQtBjcYpTnlHegM1ZSUGKcwVs/9rle6fB2kBfmnhjSaRsDtDAgK1yZpCP
         ohyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272258; x=1798877058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqTkwIuCn3HNZSf6xi5F8jvN6lxlu8XRbQvmflmplqI=;
        b=V7PhxF3G7Jw1ryyum1VxTQQgZ3teYfuiQJAoHJas0HZi+lrjY3cnzOTH0DY9JeaEjA
         AjeUVe5aIvzVgIa23q30JDPscFQv5vh4i0EDGO6XjEAr7gUuNAG1IQbNWHoGaQivzA8f
         li0wrE86oXKX/IsoWlqZLwoBLs5m3GFZjoVvYv8giS7B8zEnFy6owooIMFQ2yRpxliWv
         kDSzZ/Q0bx0OyeFR9pTveLXtfz+C0HW2AmyQRffXKWSAsOfpoP1zvZQ3+E3dgUfAgC+G
         YV7bAO0MD5xQxUyikMPYqNC89VWCZRGxhq+PU9PSuI8vDswVxP9Vt/Kw7R0lOkou3sMM
         JmXQ==
X-Gm-Message-State: AB4q+uE1VfXBvvuta9CzdlHc6Z8Chr3/wBY7jk+Fz6at4geBtrsOHIZ7
	pm5Cur9gR77hSHi+7HqQIXlZVskz1ECUVFazCI+3uqgvKYj6q8G/PEhXF81CMsNgIxs=
X-Gm-Gg: AZFdTZdm4OIEZYaC+HX05pewMmnAJ1h20yCj9qy2TPW9pA2MNusX3OJTrw82JTgiGFB
	AA0vA6MgMPagkpEgTHumZz70KqPHr8VlJM6oFkI2gpVxadPc5s+0542Nc2aAMlqQAVyxB1WyBpP
	LRZ7QUJQ8WMsRQUJcG/X1xSkAn0s/5c1pnYcs9gLtwpF3tYOCUm5PXkavCxhwxtMaNEDW5pctcI
	9RqqgsqLMeNU6XTjJ6EnHe3gq4a0W+ssOq0N9H6gp427qrkcAKLxpAvGPlNN/uKerAeb/UFtvHX
	16Qc2JwhOoA06T1sQqUAfXyq08rNSg2EgdLRrj0DyIRbsCNlE5knDUrz8XBQWjQ9gx5wPWLQXkN
	iUqlIn4NSCPoe9HJ6IXiaRko7p8C2HRN3cGQjecVxZUcW8OM0BMDcQZkUgK/qjsspqV5YM0g58n
	pdIxQEBGfPZkdPRhBLmfD0MJZJE5OKVRAyzarlKjhDauGzNos/nbeHMwR4Pu5+BQhhsAuqmYobc
	BdmKaZ05HF/YTHIUUyqy4eUR/eiZHYKM6XqAUu2BMRQOEckNwXKXOMZB11SxAEHZUeSLJYxm+w9
	Uguvsd6ZLllxHt1xGkmtE5p+qoVlmhJL6ZMMkO15xgeRJwUfnXBlqO/Z5MuYCzWAwCYYw2fFQes
	Ct+Cg3+dlhXUJg6UiUbJbeeiQRlFHURBnKw80NKo=
X-Received: by 2002:a05:6402:510e:b0:6d2:bbaa:a773 with SMTP id 4fb4d7f45d1cf-6d2ff20bd8emr7060977a12.7.1798272258318;
        Sat, 26 Dec 2026 00:04:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:04:11 +0000
Subject: [PATCH 1/4] scsi: ufs: core: hold host_lock for active_uic_cmd
 write
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-b4-ufs-core-fixes-v1-1-489c59519a1e@linaro.org>
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
In-Reply-To: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Concurrent interrupt and clock-gating readers race with the unlocked
store to hba->active_uic_cmd and can observe the pointer before writes
to uic_cmd are visible.

Commit 2d3f59cf868b ("scsi: ufs: core: Move __ufshcd_send_uic_cmd()
outside host_lock") dropped host_lock around __ufshcd_send_uic_cmd()
assuming uic_cmd_mutex suffices.

However, interrupt handlers (ufshcd_uic_cmd_compl() and
ufshcd_update_uic_error()) and clock-gating readers (ufshcd_gate_work()
and __ufshcd_release()) hold host_lock without uic_cmd_mutex, while the
clearing paths (ufshcd_wait_for_uic_cmd() and ufshcd_uic_pwr_ctrl())
hold both uic_cmd_mutex and host_lock.

Take hba->host->host_lock around the WARN_ON() check and assignment of
hba->active_uic_cmd in ufshcd_dispatch_uic_cmd() before writing the UIC
command registers.

Fixes: 2d3f59cf868b ("scsi: ufs: core: Move __ufshcd_send_uic_cmd() outside host_lock")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ff3a2bc49d86..fa7f0fcd327c 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -16,6 +16,7 @@
 #include <linux/bitfield.h>
 #include <linux/blk-pm.h>
 #include <linux/blkdev.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/hex.h>
@@ -2604,10 +2605,12 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 {
 	lockdep_assert_held(&hba->uic_cmd_mutex);
 
-	WARN_ON(hba->active_uic_cmd);
 	WARN_ON_ONCE(uic_cmd->argument2 & MASK_UIC_COMMAND_RESULT);
 
-	hba->active_uic_cmd = uic_cmd;
+	scoped_guard(spinlock_irqsave, &hba->host->host_lock) {
+		WARN_ON(hba->active_uic_cmd);
+		hba->active_uic_cmd = uic_cmd;
+	}
 
 	/* Write Args */
 	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);

-- 
2.98.0.rc2.307.g244b56dba8-goog

