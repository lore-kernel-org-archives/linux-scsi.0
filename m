Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497308;
	b=dzEBuLqFpvWmLGH7uSImHJ27xII9U53xI+bkw6G0IWOrj9ojMUWE8VXScrxnMI4RFJRW
	 X0EiB+k6hqSzx5kCs9llR26pJxzwKVNREaN3EF44/Aj/gZpTaMeoo5L52RidA9GbXD7Gb
	 ZbhDVfjagvF2Me6b4vJBkXXR7XaNRZB/86mB7rDoIupkfRGHehJMozKmMjKu3JdQ7MwgC
	 zip8JkwpgD7wLIN/HZRT+h8rm0UbET1gtOOZ6Hsv+JrcMj55xE2L/KaP8KPm7qMbVZVui
	 OnIPJwZI3Pb+syu/vMhRYca320wHBpXSysnGFnE68Y8IHz5pZQwIYYQSg3Qc2gOJwZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LUr+L9PX/+8piSKoIe9yj3qlnPS66x43EzHzWO72XoE=;
	b=00Z9gSpRnCElbjqhC7i6b0WlJQ6oBCTzX/DTt5BZ0Lh189XO6uxF3HbmYCCF5yCj0Xpl
	 vF8DFjgMuZ9cWIC6kyaKQfvobeFelr04tVwTNvSjZqB2HY932CM0xIHXU/yrtZDHz4ETb
	 1aEFRr9j5Ef+3hZu029LDuENPYxTvX/UjOWK6H6oDhRYZ6QPW6F6lz9Ko+WXQvGf/T/2p
	 GGCdVK5pUb1eXIQ3QTQrX9K2qXmkNDj6pTiZUKh2wqbrwxPAUd/FObS++bt+/utJmv9vX
	 ivErrrLqYSN+Q6/l2eFC1JE2w2IG4GFLxjtKwmjVhjjASJWldv2y1SX57SeVvdWE1lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bLaxTOM4;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F678606A6A1
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 08:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F678606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bLaxTOM4
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57e3f40cc16so266479b6e.3
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 00:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497307; x=1798102107; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LUr+L9PX/+8piSKoIe9yj3qlnPS66x43EzHzWO72XoE=;
        b=bLaxTOM4eQFXXWb4/Q9R5bPslGrvPnEyZIoqMdBv4x7jWuaVKuO3E45SK7MeKSaePW
         yXWJz9NmHKBD/O1QYjzyDY7ko30nbEqXCDuZ5JpinxdPjlcxkmn1dEhLNFK70w030gDY
         W/3HOMGCv80nFmasUzkXwFXUIJHepG3h731Kpv6MmouBW8+IAjxOZaUfcMdJCnzJDWnH
         6dbxtTOoOnSzQeE3NZovDixOaBd3oL7H/ED00xGg9295uHL/wLUznROw4o7w5mu4KM/M
         ZVQhP8NBXpCsm4yA7lxQGishke54EzV8MPZu9OkHjWnAjkfOi7Tbv/ueBJxiK6h6ghHG
         DmFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497307; x=1798102107;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LUr+L9PX/+8piSKoIe9yj3qlnPS66x43EzHzWO72XoE=;
        b=qcJh3Yw/oySEkZgERgPgfTEJcfZu7/smpN2uJXPexNzPNkh0G0rEywkGCNzwBManGZ
         TGoNS4DJZ/PBQtSYKWZJvj8S3d2A7VEtN9gH+jLmedhsweufTimX03Oc+OsW2wjyuOB8
         i4Zd6SpRbmwJvKdiLyTU0dZF6vggKSrdLvhJ2bG+25nrw3yNIzDZKhRKI+a5ZmqrOXHu
         Lz9p4bHOmweO/nCHJkiFkuxovVQZ52TSaOjxGFR+2uh6f+ZVeZnYH/BtLdskhtwJ7vaY
         1biW4GHl4QpnT8N2SeMiVJrSywLherU1eBFCCIb8oX1HmLftQDEKcCN6nolZPoC3oHQH
         GCSg==
X-Gm-Message-State: AB4q+uFnBOs80LqAJhDBRExtllftI1hKCvrL5AA/de+4fcTrRqpnHpA9
	HHLEH7a/FN7ZgDcjVMbtD9gOOmL3t1iRcmXW9wg5SSzQeC4MrDrL+Jq4bX6dOPyenGAt+sSRbj9
	VrRaxj9/+OQLw64wW6tRYGahJyDuNElNEi+1kWJ1CbJ59bnOAJ6PFkm5fWvsmM5rHlTr4n3kWcj
	AROtQIu/ZQmmqByEx9m0Z8+ObVFi3/mmBBEmF2rXYIuWAHLjCfYDM6
X-Received: from iopp11.prod.google.com ([2002:a05:6602:a1eb:b0:9eb:6433:315])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:179f:b0:573:4ad5:7e4d with SMTP id 5614622812f47-582730cb554mr675076b6e.35.1797497307188;
 Thu, 17 Dec 2026 00:48:27 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:05 +0800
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
Message-ID: <ab594db50c69d7c66cda68d35c026b8c289bac6a.1797408126.git.powenkao@google.com>
Subject: [PATCH 5/5] scsi: ufs: core: Fix PM recovery after failed runtime resume
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Since commit eef1d74bf88f ("PM: runtime: Only set runtime_error on
suspend callback failures"), a failed runtime resume leaves hba->dev or
ufs_device_wlun in RPM_SUSPENDED with runtime_error == 0. Because of
this, __ufshcd_wl_resume() never schedules EH (letting a later retry
mask the failure while consumer LUNs stay stalled in blk_queue_enter()),
W-LUN runtime PM can race with reset, and ufshcd_recover_pm_error()
skips activating both devices and the W-LUN request_queue. Leaving
hba->dev suspended also makes pm_runtime_get_sync(&starget->dev) re-run
hba->dev's resume callback on an already-restored HBA and fail W-LUN
activation with -EBUSY if it errors.

Fix this by:

- Scheduling fatal EH on __ufshcd_wl_resume() failure when
  !hba->shutting_down (after clearing pm_op_in_progress), and setting
  hba->shutting_down under host_sem in ufshcd_remove(), matching
  ufshcd_wl_shutdown(), so removal does not schedule or run EH.
- Returning -EIO immediately in __ufshcd_wl_resume() while fatal EH is
  scheduled so retries cannot mask the failure (this also intentionally
  aborts system suspend in ufshcd_suspend_prepare()).
- Disabling W-LUN runtime PM in ufshcd_err_handling_prepare() (with
  check_resume = false) and re-enabling it in unprepare().
- Activating suspended hba->dev in ufshcd_recover_pm_error() via
  disable/pm_runtime_set_active()/enable while holding its parent active
  (when RPM is enabled), activating suspended W-LUN, resuming its queue
  via blk_pre_runtime_resume() and blk_post_runtime_resume() (since
  pm_runtime_set_active() skips sdev_runtime_resume(), leaving it
  pm_only), and waking consumer LUNs. Standalone ufshcd_runtime_resume()
  failures are left to new I/O retries because runtime_error remains 0.

Fixes: eef1d74bf88f ("PM: runtime: Only set runtime_error on suspend callback failures")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: relies at runtime on commit 657d7c48b84f ("block: Keep RPM_ACTIVE
in blk_pre_runtime_resume() when already active") (v7.4-rc4, Cc: stable
# v7.3+) to avoid a second blk_clear_pm_only() on retried resume.

 drivers/ufs/core/ufshcd.c | 68 ++++++++++++++++++++++++++++++---------
 1 file changed, 52 insertions(+), 16 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 5ebfb43ab467..b4c0c1536bd0 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6891,6 +6891,8 @@ static void ufshcd_err_handling_prepare(struct ufs_hba *hba)
 	 */
 	pm_runtime_get_sync(hba->dev);
 	ufshcd_rpm_get_sync(hba);
+	/* Skip pending resume before reset. */
+	__pm_runtime_disable(&hba->ufs_device_wlun->sdev_gendev, false);
 	if (pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev) ||
 	    hba->is_sys_suspended) {
 		enum ufs_pm_op pm_op;
@@ -6934,6 +6936,7 @@ static void ufshcd_err_handling_unprepare(struct ufs_hba *hba)
 	ufshcd_release(hba);
 	if (ufshcd_is_clkscaling_supported(hba))
 		ufshcd_clk_scaling_suspend(hba, false);
+	pm_runtime_enable(&hba->ufs_device_wlun->sdev_gendev);
 	ufshcd_rpm_put(hba);
 	pm_runtime_put(hba->dev);
 }
@@ -6951,6 +6954,7 @@ static inline bool ufshcd_err_handling_should_stop(struct ufs_hba *hba)
 static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 {
 	struct scsi_target *starget = hba->ufs_device_wlun->sdev_target;
+	struct device *wlun_dev = &hba->ufs_device_wlun->sdev_gendev;
 	struct Scsi_Host *shost = hba->host;
 	struct scsi_device *sdev;
 	struct request_queue *q;
@@ -6959,27 +6963,48 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 	hba->is_sys_suspended = false;
 
 	/*
-	 * Ensure the parent's error status is cleared before proceeding
-	 * to the child, as the parent must be active to activate the child.
+	 * Ensure the parent's error or suspended status is cleared before
+	 * proceeding to the child, as the parent must be active to activate
+	 * the child. A failed runtime resume leaves RPM_SUSPENDED with
+	 * runtime_error == 0.
 	 */
-	if (hba->dev->power.runtime_error) {
-		/* hba->dev has no functional parent thus simplily set RPM_ACTIVE */
-		pm_runtime_set_active(hba->dev);
-		resume_sdev_queues = true;
+	if (hba->dev->power.runtime_error ||
+	    !pm_runtime_active(hba->dev)) {
+		struct device *parent = hba->dev->parent;
+
+		if (parent)
+			pm_runtime_get_sync(parent);
+		__pm_runtime_disable(hba->dev, false);
+		if (!pm_runtime_set_active(hba->dev))
+			resume_sdev_queues = true;
+		pm_runtime_enable(hba->dev);
+		if (parent)
+			pm_runtime_put_sync(parent);
 	}
 
-	if (hba->ufs_device_wlun->sdev_gendev.power.runtime_error) {
+	if (wlun_dev->power.runtime_error ||
+	    pm_runtime_status_suspended(wlun_dev)) {
+		int ret;
+
 		/*
 		 * starget, parent of wlun, might be suspended if wlun resume failed.
 		 * Make sure parent is resumed before set child (wlun) active.
+		 * W-LUN runtime PM is already disabled by prepare().
 		 */
 		pm_runtime_get_sync(&starget->dev);
-		pm_runtime_set_active(&hba->ufs_device_wlun->sdev_gendev);
+		ret = pm_runtime_set_active(wlun_dev);
 		pm_runtime_put_sync(&starget->dev);
-		resume_sdev_queues = true;
+		if (!ret) {
+			q = hba->ufs_device_wlun->request_queue;
+			if (q->rpm_status != RPM_ACTIVE) {
+				blk_pre_runtime_resume(q);
+				blk_post_runtime_resume(q);
+			}
+			resume_sdev_queues = true;
+		}
 	}
 
-	if (!pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
+	if (!pm_runtime_status_suspended(wlun_dev)) {
 		if (hba->dev_info.b_rpm_dev_flush_capable) {
 			hba->dev_info.b_rpm_dev_flush_capable = false;
 			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
@@ -6988,10 +7013,10 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 	}
 
 	/*
-	 * If wlun device had runtime error, we also need to resume those
-	 * consumer scsi devices in case any of them has failed to be
-	 * resumed due to supplier runtime resume failure. This is to unblock
-	 * blk_queue_enter in case there are bios waiting inside it.
+	 * If wlun device had runtime error or stayed suspended, we also need
+	 * to resume those consumer scsi devices in case any of them has failed
+	 * to be resumed due to supplier runtime resume failure. This is to
+	 * unblock blk_queue_enter in case there are bios waiting inside it.
 	 */
 	if (resume_sdev_queues) {
 		shost_for_each_device(sdev, shost) {
@@ -10607,6 +10632,10 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	int ret;
 	enum uic_link_state old_link_state = hba->uic_link_state;
 
+	/* Fail retries fast while runtime_error is 0; fatal EH recovers PM. */
+	if (hba->ufshcd_state == UFSHCD_STATE_EH_SCHEDULED_FATAL)
+		return -EIO;
+
 	WRITE_ONCE(hba->pm_op_in_progress, true);
 
 	/*
@@ -10694,8 +10723,6 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	ufshcd_vops_suspend(hba, pm_op, PRE_CHANGE);
 	ufshcd_vops_suspend(hba, pm_op, POST_CHANGE);
 out:
-	if (ret)
-		ufshcd_update_evt_hist(hba, UFS_EVT_WL_RES_ERR, (u32)ret);
 	/*
 	 * Keep clock gating suspended (and the suspend hold paired with the
 	 * suspended W-LUN) across any failed resume (both runtime and system
@@ -10704,6 +10731,11 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (!ret)
 		ufshcd_clk_gating_resume(hba);
 	WRITE_ONCE(hba->pm_op_in_progress, false);
+	if (ret) {
+		ufshcd_update_evt_hist(hba, UFS_EVT_WL_RES_ERR, (u32)ret);
+		if (!hba->shutting_down)
+			ufshcd_force_error_recovery(hba);
+	}
 	return ret;
 }
 
@@ -11044,6 +11076,10 @@ static void ufshcd_wl_shutdown(struct scsi_device *sdev)
  */
 void ufshcd_remove(struct ufs_hba *hba)
 {
+	down(&hba->host_sem);
+	hba->shutting_down = true;
+	up(&hba->host_sem);
+
 	if (hba->ufs_device_wlun)
 		ufshcd_rpm_get_sync(hba);
 	ufs_hwmon_remove(hba);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

