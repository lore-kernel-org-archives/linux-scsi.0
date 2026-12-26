Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273166;
	b=E2Xpg+EOZVMVeqf8YeLStyWcpZ7sdodE2PICA6WT66Bl62Qqoxbs6Vky0IM7ozeUH+6Y
	 xgBkV6i9XqUY0/Y2zYVgTkx/z4b3T7HGkV/SBlQu1IGY6g+Ek6RsWMFK4Vf+30SMQKPun
	 l4qQl+pAP1DwhWRujtbpZkLwetOt4KNIzO8vDcmbLGN4lyWzdz6+gaoSxAGrK9+LXnmJi
	 bDZHbIPh9dln1A4YbltrVGrHa8FUJQAHxXt/kZBlIztOefhvcTaIjqU8pR9LzWPKz1Jol
	 OFB0PdCVkDGDOwi+AqjJb1pA4Yq+sAXxdMqC5brJpSbgCHcvLs+3Bsz9St9/u3B9Jaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=;
	b=l1H5n/+Uy8UMlrKUYJU8HyP5ldtNAwj+RHQCIL5caS6k2FJHcH5pSmpdbY3Ijvo5O0sj
	 nt/4mqdGhhwDykPs8+bW5nhOZvcUMoQsJcvTR1AH2cTjdpfyMBKeMFlFYqIgDWa5RoGfF
	 WjmVkrH5Q3QqNSlBb/djzBtP/gsTUPwgbvZggjdcu1AaN7g6yIFct208W9q31oPeyN061
	 6loxa8L/F7uDiWjrCeKvBiI9KBfKXCtVXrE6l5CN+bo/y//q6cXWcS0NmoGFMWi0b/aAv
	 x9b8S36vwjdZ7fZirAtrVWSEQMwHiB3PGKFF7ZqQj0StwudqEbU7r2iZJ++kUOV4ncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fP2lcr2f;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2C8606A321
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fP2lcr2f
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so4981441a12.0
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273164; x=1798877964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=;
        b=fP2lcr2fABrCS5eS0zzNpb98tdwoRivN9JYI0J6+N6YgAhWlMPQGiurJErOEgUTSqs
         Ot8EokWhmy8HOt5wRS04TGLWnRJ1MXetdIraRw6FtAM03ijpNP2FVugYm9op6NpbStwK
         mMrW4hMuSUXHayUzwrItyUI+fIwjchauQ+fC4oJklRc6AoOXgWz2k1MtpkywwwjozcCZ
         WrVf378BcpGGuvuxyEOf2xEWOvdvy37ax92JeW99Kf0GR3YqpLro9+Obo7PYKrbg0ARO
         VIxq/TDd1SEJ+vBhCshh2mlK7Ik00AxWpGGLwFMxmSH6FL9JEcTzg33shkAN1sqmc16A
         dlZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273164; x=1798877964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=;
        b=hoQe5cNwiAbwyOtSMnQ7fo4tguFWIMFC/sPryyfrdXKqLpmBn5gmZYLd5+oVO7VEyN
         n8nt4uly7qqW2CnJmUxwKcbxcOq+PphX1QOYnKEDYha8egbfDoUJ2zWlOh6gNrGhcOn1
         CSbFzCZKHLgIgt7IBT7yDwY8SywGWOrdXoVlDF7Gut8uN//5Cvqjz4gAuly6mkrqbFku
         X5nnApFNT2GNejDMbse/BR4cNpxodNMAjxIj5FvVoizfbKFEVbxxXgnsWEI/8puQrGXU
         xcHeQzl7OIn6wsIqg+IYuvRucYkfCwqqR3lx7VIAZq+oYSczy+NjGkAN1FfWCFXQbLLF
         AnIg==
X-Forwarded-Encrypted: i=1; AL+hErEivWyTVkBCggoN8KSi4+iMajl1qwRYkGnErg9W11h+YXVxai8IHE3ACgcXx6zDVRoqRfUYwUwACo0G@vger.kernel.org
X-Gm-Message-State: AB4q+uESkcp6zSJXujukNwI7g1lHVfKGaHc8OcEY7Y0Tw8J8pxrd7Uju
	mLVTOwp8BdL+0Wo4SKdUfIM6ny+LZQMSxan3OMhGSf2kJzRAhYpM0CO52BFSD5dswF2c9QO5s0Y
	moDmzzCg=
X-Gm-Gg: AZFdTZecgIFQLHFBdzmxQs9yHmYWrZ6oU88rYM9A34MEPje/F/R47JwfIFwqMOHjbjZ
	4+MFpKLgeXlhLjmBv3Ivh1sM3Qni8OG07blfGdlUsbkhMDvn+YWC4Ag1OPIHz4cpLOwpjQ0cYKZ
	PGC1ZDFQzV7/MdpzBEhuBu9LrvRXYJjWHqCTdB4tqIJolSIeB/B+P56UTGLJEkN05cuY53Y3wZn
	jRhT2qMzsHifuoEYtYv4JC5BeDs6CCEVDiP05RT8qEFi/pk5zE4M0+DawPA8OeIbonOAtLbghNg
	TU9quntb3977mrGEk5q2u24nE5vHEtDj26D3WBoPmebXDsNN4eDV+sVDxDLR1l2yJnnUmdBx9xB
	Q5W2iOjzU4fFte+gkJriMl1KbWerhtqobovdAIBI4yrgTx048cHa2vgxReW9KcuHe4ixiZCOsgG
	LiRsI4Ic8bKcZTjxITkQ533a0nkmams8yOkW/WdRc7DOCUvzdMKdy/9gCDZM4qObgJWWLIakvu1
	PHNqoY6AEfpucssv+AHK1xUkW/pXG6JwE6Lh8f0fmQWPmZZb9NVsm0sp+R3mWH2TEJQUC+IXBtB
	3cZvbx699O526QW3gPFU4Ob0CKVkDtiIjQeAOxZaUmNJXzRyvZpyCzbxXD47s5IXrmjgsqmdXwL
	8cQyXETl/Rwg25VOPDLDlJL7+jyCjHmN/Gv8wVlg=
X-Received: by 2002:a05:6402:c88c:b0:6b7:834c:ebaf with SMTP id 4fb4d7f45d1cf-6d264cd53demr6338976a12.12.1798273163901;
        Sat, 26 Dec 2026 00:19:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:06 +0000
Subject: [PATCH 08/15] scsi: ufs: core: add
 UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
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
Message-Id: <20261226-blazer-ufs-v1-8-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

On some controllers, aborting a command in a submission queue does not
work while the link is in Auto-Hibern8:

 * A submission queue cleanup does not complete while the controller
   idles in Hibern8, so ufshcd_mcq_sq_cleanup() times out.
 * According to the controller vendor's errata, the controller loses the
   contents of the submission queue runtime registers (SQRTC, SQCTI and
   SQRTS) in Hibern8 with power gating. It may then not execute the
   cleanup, or SQRTS may report a wrong result.

The controller only enters Auto-Hibern8 without outstanding commands,
so this affects the abort of a command that the controller has
completed in the meantime. Disabling Auto-Hibern8 is not enough, as
that does not bring the link out of Hibern8.

Add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT. With the quirk set, disable
Auto-Hibern8 and read a local UniPro attribute before stopping a
submission queue in ufshcd_mcq_sq_cleanup() and
ufshcd_mcq_sqe_search() so the controller exits Hibern8 to process the
UIC command, then re-enable Auto-Hibern8 once the queue restarts.
Propagate link wake-up failures so callers do not touch SQ runtime
registers while still in Hibern8.

Use hba->ahit_mutex and hba->ahit_disable_depth so nested disablers
work, sysfs idle-timer updates take effect afterwards, and
ufshcd_configure_auto_hibern8() cannot re-enable Auto-Hibern8 while an
abort holds it off. Track hba->ahit_skip_restore so probe-time aborts
before ufshcd_configure_auto_hibern8() do not arm Auto-Hibern8 early,
while a concurrent __ufshcd_configure_auto_hibern8() clears the flag.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 79 +++++++++++++++++++++++++++++++++++++++++++++-
 drivers/ufs/core/ufshcd.c  | 33 +++++++++++++------
 include/ufs/ufshcd.h       | 28 +++++++++++++---
 3 files changed, 126 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 9cc8664baf42..c5269e4a2772 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -15,7 +15,11 @@
 #include <linux/delay.h>
 #include <scsi/scsi_cmnd.h>
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/compiler.h>
 #include <linux/iopoll.h>
+#include <linux/mutex.h>
+#include <ufs/unipro.h>
 
 #define MAX_QUEUE_SUP GENMASK(7, 0)
 #define QCFGPTR GENMASK(23, 16)
@@ -567,6 +571,64 @@ static enum utp_ocs ufshcd_mcq_poll_ocs(struct ufs_hba *hba,
 	return lrbp->utr_descriptor_ptr->header.ocs;
 }
 
+static void ufshcd_mcq_ah8_enable(struct ufs_hba *hba)
+{
+	if (!(hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT) ||
+	    !ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!--hba->ahit_disable_depth) {
+		bool skip = hba->ahit_skip_restore;
+
+		hba->ahit_skip_restore = false;
+		if (!skip && ufshcd_is_link_active(hba))
+			ufshcd_writel(hba, READ_ONCE(hba->ahit),
+				      REG_AUTO_HIBERNATE_IDLE_TIMER);
+	}
+}
+
+/*
+ * On affected controllers, aborting a command in a submission queue does not
+ * work while the link is in Auto-Hibern8. Disable Auto-Hibern8 and bring the
+ * link out of Hibern8.
+ */
+static int ufshcd_mcq_ah8_disable(struct ufs_hba *hba)
+{
+	int ret;
+
+	if (!(hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT) ||
+	    !ufshcd_is_auto_hibern8_supported(hba))
+		return 0;
+
+	scoped_guard(mutex, &hba->ahit_mutex) {
+		if (!ufshcd_is_link_active(hba))
+			return -EIO;
+		if (!hba->ahit_disable_depth++) {
+			u32 ahit = ufshcd_readl(hba,
+						REG_AUTO_HIBERNATE_IDLE_TIMER);
+
+			hba->ahit_skip_restore =
+				!FIELD_GET(UFSHCI_AHIBERN8_TIMER_MASK, ahit);
+			if (!hba->ahit_skip_restore)
+				ufshcd_writel(hba, 0,
+					      REG_AUTO_HIBERNATE_IDLE_TIMER);
+		}
+	}
+
+	/*
+	 * Disabling Auto-Hibern8 does not bring the link out of Hibern8, but
+	 * the controller does that to process a UIC command.
+	 */
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_TACTIVATE), NULL);
+	if (ret) {
+		ufshcd_mcq_ah8_enable(hba);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	return 0;
+}
+
 /**
  * ufshcd_mcq_sq_cleanup - Clean up submission queue resources
  * associated with the pending command.
@@ -597,7 +659,11 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 
 	id = hwq->id;
 
-	guard(mutex)(&hwq->sq_mutex);
+	mutex_lock(&hwq->sq_mutex);
+
+	err = ufshcd_mcq_ah8_disable(hba);
+	if (err)
+		goto unlock;
 
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
@@ -647,6 +713,10 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	if (ufshcd_mcq_sq_start(hba, hwq))
 		err = -ETIMEDOUT;
 
+	ufshcd_mcq_ah8_enable(hba);
+unlock:
+	mutex_unlock(&hwq->sq_mutex);
+
 	return err;
 }
 
@@ -696,6 +766,12 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 
 	mutex_lock(&hwq->sq_mutex);
 
+	ret = ufshcd_mcq_ah8_disable(hba);
+	if (ret) {
+		mutex_unlock(&hwq->sq_mutex);
+		return ret;
+	}
+
 	ret = ufshcd_mcq_sq_stop(hba, hwq);
 	if (ret)
 		goto out;
@@ -723,6 +799,7 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 
 out:
 	ufshcd_mcq_sq_start(hba, hwq);
+	ufshcd_mcq_ah8_enable(hba);
 	mutex_unlock(&hwq->sq_mutex);
 	return ret;
 }
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index fdf81a921e00..fe1719826a3d 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -4786,12 +4786,29 @@ int ufshcd_uic_hibern8_exit(struct ufs_hba *hba)
 }
 EXPORT_SYMBOL_GPL(ufshcd_uic_hibern8_exit);
 
+static void __ufshcd_configure_auto_hibern8(struct ufs_hba *hba)
+{
+	lockdep_assert_held(&hba->ahit_mutex);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	if (hba->ahit_disable_depth) {
+		hba->ahit_skip_restore = false;
+		return;
+	}
+
+	ufshcd_writel(hba, READ_ONCE(hba->ahit),
+		      REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
 static void ufshcd_configure_auto_hibern8(struct ufs_hba *hba)
 {
 	if (!ufshcd_is_auto_hibern8_supported(hba))
 		return;
 
-	ufshcd_writel(hba, hba->ahit, REG_AUTO_HIBERNATE_IDLE_TIMER);
+	guard(mutex)(&hba->ahit_mutex);
+	__ufshcd_configure_auto_hibern8(hba);
 }
 
 void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
@@ -4807,16 +4824,14 @@ void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
 			return;
 		ufshcd_hold(hba);
 		/*
-		 * Serialize with the host driver's AHIT control. Skip the
-		 * register write while the driver has AHIT forced off; the
-		 * driver programs hba->ahit back when it re-enables it.
+		 * Serialize with core and host-driver AHIT control. Skip the
+		 * register write while any path has AHIT forced off, as the
+		 * last disabler programs hba->ahit back when it re-enables it.
 		 * Mutex is taken here (not across the rpm calls above) so it
-		 * never blocks a resume that the driver's path may need.
+		 * never blocks a resume that a disabler path may need.
 		 */
-		mutex_lock(&hba->ahit_mutex);
-		if (!hba->ahit_disable_depth)
-			ufshcd_configure_auto_hibern8(hba);
-		mutex_unlock(&hba->ahit_mutex);
+		scoped_guard(mutex, &hba->ahit_mutex)
+			__ufshcd_configure_auto_hibern8(hba);
 		ufshcd_release(hba);
 		ufshcd_rpm_put_sync(hba);
 	}
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index e10f671811cd..c0eb33845360 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -843,6 +843,16 @@ enum ufshcd_quirks {
 	 * interruption, so write them with local interrupts disabled.
 	 */
 	UFSHCD_QUIRK_AH8_BREAKS_DME			= BIT_ULL(30),
+
+	/*
+	 * Aborting a command in a submission queue does not work while the
+	 * link is in Auto-Hibern8: a submission queue cleanup does not
+	 * complete while the controller idles in Hibern8, and the submission
+	 * queue runtime registers (SQRTC, SQCTI, SQRTS) can lose their
+	 * contents in Hibern8 with power gating. Disable Auto-Hibern8 and
+	 * bring the link out of Hibern8 while a submission queue is stopped.
+	 */
+	UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT		= BIT_ULL(31),
 };
 
 enum ufshcd_caps {
@@ -1001,6 +1011,9 @@ enum ufshcd_mcq_opr {
  * @pm_lvl_min: minimum supported power management level.
  * @pm_op_in_progress: whether or not a PM operation is in progress.
  * @ahit: value of Auto-Hibernate Idle Timer register.
+ * @ahit_mutex: serializes AHIT access across core, sysfs, and host drivers.
+ * @ahit_disable_depth: nesting count of paths that have AHIT forced off.
+ * @ahit_skip_restore: AHIT was disabled in hardware when first forced off.
  * @outstanding_tasks: Bits representing outstanding task requests
  * @outstanding_lock: Protects @outstanding_reqs.
  * @outstanding_reqs: Bits representing outstanding transfer requests
@@ -1158,14 +1171,21 @@ struct ufs_hba {
 
 	/* Auto-Hibernate Idle Timer register value */
 	u32 ahit;
-	/* Serializes AHIT register access between sysfs and the host driver */
+	/* Serializes AHIT access across core, sysfs, and host drivers */
 	struct mutex ahit_mutex;
 	/*
-	 * Nesting count of host-driver paths that have AHIT forced off.
-	 * Non-zero blocks sysfs AHIT writes; AHIT is reprogrammed only when
-	 * the last disabler drops it back to zero. Guarded by ahit_mutex.
+	 * Nesting count of paths that have AHIT forced off. Non-zero blocks
+	 * AHIT writes from sysfs and ufshcd_configure_auto_hibern8(). AHIT is
+	 * reprogrammed only when the last disabler drops it back to zero.
+	 * Guarded by ahit_mutex.
 	 */
 	int ahit_disable_depth;
+	/*
+	 * Set when the first disabler observed AHIT disabled in hardware so
+	 * releasing the last disable does not arm AHIT early. Cleared by
+	 * __ufshcd_configure_auto_hibern8(). Guarded by ahit_mutex.
+	 */
+	bool ahit_skip_restore;
 
 	unsigned long outstanding_tasks;
 	spinlock_t outstanding_lock;

-- 
2.98.0.rc2.307.g244b56dba8-goog

