Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272261;
	b=1yO3gV3MWg0DAPiTSg9ZzFcMw7NoRb1sl8OVTLpqjSB7zO9TWmC4O+oLya03/CTacetq
	 E2oXuYAf0F5wTJK7srpQzXBuAiFfbA42AbB0q+wsYwj9GE9hGhpWm96sAvw79tiM3iD7c
	 rMb7u3MIx2GGCbEeROo3+DtdU3oyDmmLEai2CbvMSbO7t3rvkCueaxZGmHwdtOo5tgvg3
	 AdIZW6m1QH509wKeKvhuP6Km+vFmDjGc/wVXj9Iuoi9yQaIpm7UNGI6kaxqaqd1f931vb
	 yXLCnI/ZeUB65begGPQ6AFQhO8wKhjICoy7YSq2BtC7lRJrdXxUnfvppxEad2zDyJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LwFHxPs95D3WebhzgKh2Vv1+wXN0/CcKwXZbMEelhWU=;
	b=ElTNzbplAaPpJEWCEykscSrKo7rY5DUcFeNfZlXkQuG4Cv5emg7/L123CaUoSsudUe3F
	 40jllcjuqBRTPXdqj8/BhSsYqBt8r+LjUHck8xXvUTw9nUpqiZZJVjG3HFZ62xZRSvcOH
	 rRWvcPN2aDibDS22esjvfxPb0mArGo9XyT93yDUv+cJMq0XQ6e7Sf4YPkdZS9AYoLy282
	 C892h32h4rRdCCTh22TZN021dnu6RPEN7JaZfmiWnHTEsmVsOvqB8Xwjph0pXs5lGlnIE
	 SDcLOk0YgAnebd/j9SpYzd+Ei4gMkYSHWe0MKlSD14aof9FSOhTuK5hgJEdXKAhDJXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vM1aY3c7;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D72B606A32C
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D72B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vM1aY3c7
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so4185386a12.0
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272260; x=1798877060; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwFHxPs95D3WebhzgKh2Vv1+wXN0/CcKwXZbMEelhWU=;
        b=vM1aY3c7vz0XnaPUfYsSQ48EFricbP6vng6QKCNwLelrWPWTcmbPtGW8IZBkEddkuE
         Mvv0dkwPew+g4dCcNLctS37ihkhQPgW1MjlK94zshiPvaeMyT3JSRcLme54OYWvjqxVF
         zZ/o75Foysxb5yKjBQqlGQKp126Ui36MgmsgwxT2aSS2LShA1+K7dEHVIPLLL31PnLTp
         dTOpu61ApGo+fTJUVMGmRQJTgIJ67lnKL5bh6LuiMvKYpzsjOsfsQQfekG3aN6Vrlfqf
         p/HZc8F5yuVHkfiGuy2XKa7nfzZ0NEk6QzsddhHDZCkVZ9ojUpPqq/z51Cr9trs0rz55
         vU8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272260; x=1798877060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwFHxPs95D3WebhzgKh2Vv1+wXN0/CcKwXZbMEelhWU=;
        b=y983m5dhnrzdRM/oNNKylf4kVKmcBXe5GlGT54KR5MSM0m7HTvn0f9vW2ZQol2DDMC
         WCdd1k3HyBgWGdY/nIE+FfD/KSH/ZwECkmrG15WPJMfYPvenwt+DxhQY92/+OfwYUEhH
         gZiowQyEtjbX9uvmI0IGq1aE/vD+xSQMBPujANjt0HCHDHGj6f7JMd2eU5EgEXKBwjlA
         fc4GtXfqBAHlDjq3KD7eHwpyjt+/uaHgjhDhEI5UujOx4SjUqSdGuW/88x64l8vwRBir
         aXpiHl/8ldY8yJ3zoHG/1Z5otoYh/YvvWQELeEbWl8k8M5GROl16veJ81YFGiEW5CqEm
         1kzw==
X-Gm-Message-State: AB4q+uGE/9bfY0Vqs7dGQKOlfJgqCgq+UIkZ9ad3RjX46l0mDOTkq0P3
	E2jIWPp9tp+XasEpXAEQBrpsGGBnDwqaOc7IsSQniObXEBdkUtVDUcFIbgwLBB+DPpk=
X-Gm-Gg: AZFdTZfEQvzFHsbOss8pqQ7qAyGinuwwIpQxuddaSptzelpkvHk3h1vOLKWM0dcXBn1
	0qA4tOT6VqFwzvxQhxB5IWYWsUiSj9wBl3JVRIQ0hrGpAOToP8SY+PRksd+AJcNMWz1pZ+Y04zo
	cMlMQOgvgLKASkS7WhBV3Vlgzk55CFj1d3dHSHh5Ja558n/+7QKBA124uCN2lX7VLmJV8kj4TzT
	nBnNKpvZvHQpzE4yewqbnSP7lZqVaoSsRobqb5/YOK/vgIBiILOXJUK6obz5Q9M6zkRLds4pCKH
	Bg/fq2ZSUk27CuXxlBpnPZ1kJO/my4y1wjTi6/70LrqE6YaX0iZw3r/ih+crYFek7ugXqJLUyod
	g1KBrwPdMtWW5PsYH3bmdglz1P6NHiLW+Cq2j8nyZxTx4m+E1EiaOts+z7yhpY270NiPV/ji+Cl
	/7VOqLiIa6zgsVu6lZuQ0L1OwnZ6KKR561ZJ4XQShRWl9Fuabfv0davqpfQ0846QDtINndTUbi+
	0QybjaFhxBi5EviqK5OC7Wkankh/mWP3xSQ2bTPm8roWbnr+dVNfXv0p5JyXy73Wzmh/gOodf5I
	by7bYRVQyY48U1IJdTEuVK3MHEodCgG+BbYJaXGtNQuh5b90CAzBQAEjB9yuGIJ2XZAkudN9tof
	MCSFQi4ztFYOi+pKamY7yldK8LJYts5nIceoKFdI=
X-Received: by 2002:a05:6402:5c9:b0:6d0:2a4c:e56a with SMTP id 4fb4d7f45d1cf-6d2ffabbd2amr7371610a12.26.1798272259675;
        Sat, 26 Dec 2026 00:04:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:04:12 +0000
Subject: [PATCH 2/4] scsi: ufs: core: hold clocks in device reset handler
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
Message-Id: <20261226-b4-ufs-core-fixes-v1-2-489c59519a1e@linaro.org>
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
index fa7f0fcd327c..152d0ca3e9cb 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -8035,6 +8035,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 	host = cmd->device->host;
 	hba = shost_priv(host);
 
+	ufshcd_hold(hba);
+
 	lun = ufshcd_scsi_to_upiu_lun(cmd->device->lun);
 	err = ufshcd_issue_tm_cmd(hba, lun, 0, UFS_LOGICAL_RESET, &resp);
 	if (err) {
@@ -8047,6 +8049,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 					&cmd->device->lun);
 	}
 
+	ufshcd_release(hba);
+
 	hba->req_abort_count = 0;
 	ufshcd_update_evt_hist(hba, UFS_EVT_DEV_RESET, (u32)err);
 	if (!err) {

-- 
2.98.0.rc2.307.g244b56dba8-goog

