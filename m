Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626699;
	b=h7kUjHUefQVIEDQs006V0Al9FnpPumOWnaYoqVFFtj/Gdp9XbIHrqElMH8aCmJsOnDKf
	 3mhbw26iDRmrz/TIUmtXDodNZm+nYQDZy1yF15s7XKfma/FAWpafBYMPP0pPExtrl0cfj
	 YU7TyBPyKPImIMglMF5s4cCdQ1wFN0o1lRldBNuwvKz3iMkVqNrIGZdS1n4+QVOoovRjb
	 mlH3jUkRTP9iSxgbiksKrXRFWdw08AINi+Wp6KSY3cwhHPhiDuogXwqyAh3n+e3moF2Wx
	 udemgJeAttqX2OKvqI4pruKZIuZ8ZOblAh5VLaZRa2mtlk17gbmIhWaCPbBxRZq3iXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=k1o6MMvpdzoQJSu0szed3/V0Eu5elI7/Jud8aN+ysMA=;
	b=u505C6FPHJxUQ016pGxr7yrW9AUDH/rM+4bhfYKJ9n1sYp0q8obqTShXBbUpazbyZBRp
	 xZqIPWUcSJ+mRLgSmMu8j5e0+mDfOLRNje8+kL1cw8Q0sxrhlXeAbvJ1SaOrZNpSHgx3j
	 /1B4dXH7vaPWWhQATYyZTwG+KMO/Gu3WOZFbRU9frspC2mSutx1R6jnZ0HynEd339h2lp
	 NIBPcWJJ8jfk9u5O1t7N2SVG2VH2k341o8GeoguNPnN0929hK+adjRqqBvQrxGiBTIzou
	 xOBHLrh8YjO7TMdDS9Asel7dn6No9mkmhgB6gipYRV7znsnA+JgYtzQJmtjEhbIAi7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TqXm0uqX;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD88606A682
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD88606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TqXm0uqX
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so406519166b.0
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626697; x=1799231497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k1o6MMvpdzoQJSu0szed3/V0Eu5elI7/Jud8aN+ysMA=;
        b=TqXm0uqXvCkr4LRtG6qflnMXwiRGW2ZSTe8yFpdpciwEnoJTBb3VS6buXYUeTaIrXK
         uX8vkbqXm/RsBHCXwZO+7sEMc+l1k2HXw4yTS1NNyiwuIev7ezIfViBISI5CptDx09sN
         pwgG6k8X7NT1BGrAt2zrVfU6gr+UVaSE6Y0auLR7IGXOP6oNMkCg7v4i2K7V6dezSFNX
         oh9K0aj4dxVkCeA87ZWc5+Amgl6+2tud0aOmWJCunjY6wcT/8B0qgdaRXzv5WvckqjY4
         1cWGgf0w3A8wRAaKsqEIY62GYDydaj63WsMTxNHDLxwp0I3rLeqr+Z+g47Gqdr7pVWwu
         Y9pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626697; x=1799231497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1o6MMvpdzoQJSu0szed3/V0Eu5elI7/Jud8aN+ysMA=;
        b=zx51iqV1DZLR0NHxXzJT5B5IWObCF6ZPSjMAKKA5KSlxAxHE4D6oXPgRnv9glajfw7
         f4egFJDjeY7t8Iso7UAk0i2pAWBotKJBEkxwXTZILSgmkNuihYED8tMjzzr3RH8uL9k5
         KTUT2eQWqlcScSd4Jr7/hwn4R2ZV3RjrhKP3L9Yx+L8uVXE8DJs0cFiOXK3e8jkoB1cO
         tUIK0xijRln0KsfnXxs7OxXtVfc3RyYtHKDJISCP+tjcsX+nX2W3YRokQ2jvd8ZzZu1N
         q/fEb1sCkX+XdtuncJlBsfk0wYKDdhsWB5+BO/fk5rjTwOr8krUOpHuGkPh6C/xVVUmV
         Skbg==
X-Gm-Message-State: AB4q+uEjALCY2Py/dnkO11UJpcpuAX9YSV1e/qGx6qH5jwib48/dxUQJ
	XiNWSmqCLJYomdu4s43vEvAACrTcCaNdXrC/32PZyZeL+eod1K4rEgJxamrg6Siw42I=
X-Gm-Gg: AZFdTZcQg9unknWaxPYRVVZAwaI0+7yqD3VQfsZL8gGipRggqDDeFPCmfYJwA0wWmK6
	5GddHhj5PX6nxNW0GX6N6l9cK0gvYwXD5BSSksxm/ucLMkNu8jZm/zSoGpNjjgGHY/QeZYlMf5m
	haL9e87TcPbH1eROAGdnog4mfnhc2q83vIDR3yUsGYWZHzhiQrpU6/ErqgdRqc0sak4dW9lEetf
	1O1FugODnYdW55bne16HGVyRj8fi9MjhYzKEGrWJVLViAXL1bhw2ZKcdjOn8us9907tOUG7T8CA
	BigMiNnC1HaTwZGUQQbRhpHXkSol6h+B8Q7wljslpC9H/xutcbeIC5RvIKdhskSUOwDWWJFSTcI
	MxmxqbEFmJAdTvOcxnfHMOUhwNcSH+0RbjDit4tJKAyaIyyhLdkCyYztNuOwfizDf2gKSHHW9oe
	JM1iVwtNan4uTrZQa77Ca8a6JDyMTJxDAlntj0sKnb1g7rR9+46NqGsLk4kysw0fdfU/YlynRPd
	8uk3rz3AR54qZkKyFrSWJbJf16Est8v0IjHJftrWXGwosf/59xW51dwckWkvpTFCCJ3s7yWJkY0
	EvdsKhRJmW447I/xAspmpLWcI3sNACPJfRcbYjbA2KnG/z6Vo5g9wZzs7q2bsdMU3BLFDJLjoHl
	IJfucBTW1GJFZ9fDf7FpmntgQtd++SkmGkndYBb8=
X-Received: by 2002:a17:907:7b91:b0:c55:9069:319c with SMTP id a640c23a62f3a-c59ea829848mr1506987366b.31.1798626697335;
        Wed, 30 Dec 2026 02:31:37 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:37 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:26:31 +0000
Subject: [PATCH v2 1/4] scsi: ufs: core: hold clocks in device reset
 handler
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
Message-Id: <20261230-b4-ufs-core-fixes-v2-1-7be11f7743e8@linaro.org>
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

On hosts with UFSHCD_CAP_CLK_GATING, clocks can gate off while
ufshcd_eh_device_reset_handler() clears commands via
SG_SCSI_RESET_DEVICE, causing unclocked controller MMIO in
ufshcd_clear_cmd() or ufshcd_mcq_poll_cqe_lock().

ufshcd_issue_tm_cmd() holds and releases clocks internally, leaving
blk_mq_tagset_busy_iter() and ufshcd_clear_lu_cmds() without a
clock-gating reference of their own.

Active SCSI commands normally hold ufshcd_hold() and keep
scsi_host_busy() non-zero, but if the last in-flight command completes
on its own after blk_mq_tagset_busy_iter() enters
ufshcd_clear_lu_cmds(), ufshcd_gate_work() can run and gate clocks
before ufshcd_clear_cmd() or ufshcd_mcq_poll_cqe_lock() finishes its
register accesses.

Call ufshcd_hold() before ufshcd_issue_tm_cmd() and ufshcd_release()
after blk_mq_tagset_busy_iter() in ufshcd_eh_device_reset_handler(),
matching ufshcd_abort().

Fixes: 1ab27c9cf8b6 ("ufs: Add support for clock gating")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ff3a2bc49d86..c0665a1f83b1 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -8032,6 +8032,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 	host = cmd->device->host;
 	hba = shost_priv(host);
 
+	ufshcd_hold(hba);
+
 	lun = ufshcd_scsi_to_upiu_lun(cmd->device->lun);
 	err = ufshcd_issue_tm_cmd(hba, lun, 0, UFS_LOGICAL_RESET, &resp);
 	if (err) {
@@ -8044,6 +8046,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 					&cmd->device->lun);
 	}
 
+	ufshcd_release(hba);
+
 	hba->req_abort_count = 0;
 	ufshcd_update_evt_hist(hba, UFS_EVT_DEV_RESET, (u32)err);
 	if (!err) {

-- 
2.98.0.rc2.307.g244b56dba8-goog

