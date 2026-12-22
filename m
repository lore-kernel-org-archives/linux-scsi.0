Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942153;
	b=j16aD0XzoIKDOGtcHSQb2povdmE8KvG3ziQBSEgMwR9CTEbpwBB15f2ed5/3SYklF8FO
	 kFL+w4NqlKS+KdFrpsK0tOE4+VG5tm+b1bcqrojHvA2z4rk1WrdPoFd8WW4EV0Osnq7Xy
	 dzk6tzNEkRTfjOO/z02aFGENgTzworMrJCCaO5zllCJmGJC7HhoLUYZTc4g14FS7BOPrl
	 /4P0aPXI2Zd7upegjAegRdl4p4V247/msyL26VAtHtkCKOx9gUlc+QumomI2rRyNJUPa2
	 fSEbNo422mvT7+FXmjC3t6e+vny2Oq0icSsF0SLMLs0oe+vHA87IwPgXDADYYk2smeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=D5PGNDrDI4MSqhtLh1VjrBDCL2awSN2chEtVWAQm/Ic=;
	b=svAMwqIDXGJgFUH+g27x/OtB8cR5X4hYK1LJKzvWq7ZiCFxOkGE2l73m7JUoznFVjqvF
	 U0GSG1CmkuYJmTZVxAUBCYD/0YCOiFioHNOmQv0urfjq9N36cYBTuSvQgJ1S8pMs+xVoD
	 Z2E/5+f/02GphvcPi5jqH9rX2JUTx1cgdH53xIOgAs9IHQLG8oF7KW7Q2nrVhV78K1RQ1
	 uUxuMnbLNZ9O5w620DkFT4ONvWeJFqcPTmeIuOqN7LSSO5U74MnBTvSGRylHkYRbF1ZFH
	 Je6tr2+AzrmkbsoKTrCbNK9hWQ4PTf5D1Qxs4RyDD4VrZI321Z8GQfce5P18CPU3BNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LY3ja9h1;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B100606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B100606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LY3ja9h1
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f53a47041bso7126775ad.2
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 04:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942152; x=1798546952; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D5PGNDrDI4MSqhtLh1VjrBDCL2awSN2chEtVWAQm/Ic=;
        b=LY3ja9h1BktP3kUfylclZvx96PGOTYVVSxI5GP6caEkeeVCpp6dDM0huMlYvXOSrro
         Sait1+XreHb4xW/W03hg8Cai74JmZUgP9UXCth5K2y1VtffKeMnlbWPeupzNNwVOqcMu
         uepozkswaA/WXTHdvb6vbS8EHMFN/dyJFdfi33796hBW5LPBwjOp8DGb72qKbx7EFHzl
         liMcHHgoR0mcuXGH62eCYuV+MDd0JQ9hGVGVs0pzmB7OuOugxekm1CpQ0Yzoh9aMOC6u
         CzpfMF7Wt5dZoEAiUyc8YpCBPV3e/yg8PoamVJT6WRJJQKeoHGE4OWJkNZjscqqZCYHs
         JTLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942152; x=1798546952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5PGNDrDI4MSqhtLh1VjrBDCL2awSN2chEtVWAQm/Ic=;
        b=nz9MiSxaZoJfkeW2z8qe4+AgM/6gKvffDgZgZL386DTV2fFjbjWFD2Pt6wwoEKzzh+
         nsii+SNd80Ozax4JCk1Y2vAG5zVWUdkP9DYcHmSDQAA2aj1wIbVEisCOksIyWS5O3Hvb
         lLjI9cvjvP8Ep6s7zagnDlMQuuH7ZL5t+9EkwQADO2dqCG02i0q5fmhjUjqhPrEhYlq/
         pQk/poMjpTi3aaM0hoGcex8OtkvzSlWVvrs/mcjpQN+gildemuLumZpnudDCGUtZbj1Y
         cYirXaneBuXysRQIPx5f5GkDFC0n9yPYRJycTu1kZBWR7tlSO57NaWZO5QqZIsr4wupd
         5VTw==
X-Gm-Message-State: AB4q+uHlmzg8WFOgwAZ/xmuPVc7T1kIC72HtMqxr+qTmvviFGowjN+JX
	/iLfaEwlE8e4qstRGL0YU6LmRiE8aT+Dzw+Y2BkCvyMOF/w8mTH2JoiH6TWleEDJHnhr4/hMKP5
	7WT2OnI3fefWrxWfZgf80CPAhuYG5bVcpMFAJnATh5B9GSHP2TK5eTuBHxLb6QSpKAAbkQqgYkM
	8IF9RXcBT6spIb+I4vIti+VW35KrCnUsrgmfhmJCN8L/vF3wf5I2K7
X-Received: from pfuu4.prod.google.com ([2002:a05:6a00:6f84:b0:8e2:69c6:10e])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id d9443c01a7336-2f772110a99mr13087015ad.4.1797942151941;
 Tue, 22 Dec 2026 04:22:31 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:59 +0800
In-Reply-To: <20261222122110.689729-1-powenkao@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222122110.689729-8-powenkao@google.com>
Subject: [PATCH v2 7/9] scsi: ufs: core: Disable W-LUN runtime PM during error handling
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Since commit eef1d74bf88f ("PM: runtime: Only set runtime_error on
suspend callback failures"), a failed W-LUN runtime resume leaves
ufs_device_wlun in RPM_SUSPENDED with runtime_error == 0. Because
runtime PM remains enabled, a concurrent runtime resume can run
__ufshcd_wl_resume() while ufshcd_err_handler() is resetting and
restoring the host controller.

Disable W-LUN runtime PM in ufshcd_err_handling_prepare() with
__pm_runtime_disable(..., false) and re-enable it in
ufshcd_err_handling_unprepare(). Leave hba->dev runtime PM enabled
because host drivers with firmware-managed recovery rely on
pm_runtime_resume_and_get(hba->dev) during reset.

Fixes: eef1d74bf88f ("PM: runtime: Only set runtime_error on suspend callback failures")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufshcd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index dbebe78e3163..aa920939e1df 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6896,6 +6896,8 @@ static void ufshcd_err_handling_prepare(struct ufs_hba *hba)
 	 */
 	pm_runtime_get_sync(hba->dev);
 	ufshcd_rpm_get_sync(hba);
+	/* Block concurrent W-LUN runtime resume until unprepare(). */
+	__pm_runtime_disable(&hba->ufs_device_wlun->sdev_gendev, false);
 	if (pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev) ||
 	    hba->is_sys_suspended) {
 		enum ufs_pm_op pm_op;
@@ -6939,6 +6941,7 @@ static void ufshcd_err_handling_unprepare(struct ufs_hba *hba)
 	ufshcd_release(hba);
 	if (ufshcd_is_clkscaling_supported(hba))
 		ufshcd_clk_scaling_suspend(hba, false);
+	pm_runtime_enable(&hba->ufs_device_wlun->sdev_gendev);
 	ufshcd_rpm_put(hba);
 	pm_runtime_put(hba->dev);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

