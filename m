Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627400;
	b=lvVXddsBCbnxCdwkgXb07NmV1B5vXBlEIjyUNbZkrco0gZMfPG6XrlQj/fx86vquxnIs
	 6thYtdUuqMSViw7i6S+By2bM+3M+t8wis0TFwI2cEZaDOtTdkLMzztio/YUyYh98kKVmv
	 dB4bpg125FgZRf45QcQ6nMx+XseMtAxxSQIXtvuVdNEtyJQt7PbtMZJZNN5CNWONl2BaO
	 9mr81EsruVorI7jI+9UnHYGkAF4ZNBWEgS/TKuyBKMqAd2Cw2BVMI6kGi6aumFuPXjXfB
	 /BUlsRBDh5eO4qS6x13ltTfxXkfZgCb5hyTCHlumvae0fSem/nNJXi9OVY0nXabIQDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6raYZ9ijf5bgjAtsua60xQ+9YK9xtSF0oNxe3Iw/ZfU=;
	b=ko+Mp2eVjDNl90eQyiPlDzW2nvfr+zNy5lEqToRK6oAYjwn9lR5IvMLy9CoCJPyHWCJJ
	 hy2Cz2aGwNMeIxrJtosZ0x/WtwVTQK87NHTg6Die94AUnjcqbNVCbsLgVfWjs8CSXd/Ie
	 GOhtmIpID38tPTrSMFWeSmOKnoX6FZy03CpwUJjzZBBPQKzFhvQ+Fl5BJzJ1okzEn/eYx
	 U+NhMJjLkTHbYVj+DRXohPcLwqowmMGF6XNPkgDmvRDKhH2NgC//etTjFDE3U0Ue13qjC
	 MZwQdHl4orYoRkAm7XDEK3o321jwTyrgiq7ZFV4UR23jsda2Jrop9amap5a/M3LqHyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="wtY/vF5Z";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B567606A695
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B567606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wtY/vF5Z
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c599178442fso1034260466b.2
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627399; x=1799232199; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6raYZ9ijf5bgjAtsua60xQ+9YK9xtSF0oNxe3Iw/ZfU=;
        b=wtY/vF5ZJZSTLzbqnnGg2KcFVrU7uXpMfpd1hu4Eqe5gsvvJYHsXVcnWA9MdKw+swF
         fmprQopRKT6c9pPUuJEZZn38uCQYULqaO8SKlKMQOkuyQnpBtAkU7iQMOYM8t3vXCaaZ
         PEbECYd53WYJ20DdjloEs7OUGobh6xQr+88O2DLQLdAf8gGYn2BkBjACPgJ+u6Kk+UVv
         7JGNqdMmvO8W3izpLEqJPWhMzzenx6A8+uuMogEnvMEOswt8cCAO+aatG3HUlCXXCdot
         auyIvxa8KwwE/LkPtaDxme/fnt/jpJr2lzK9Oej4owc3mJRD54yzONLYmROvMOm999Yc
         G1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627399; x=1799232199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6raYZ9ijf5bgjAtsua60xQ+9YK9xtSF0oNxe3Iw/ZfU=;
        b=V9pHSNgsiK91Q8IQCVGO9cXTbykWKUoB2oE35dKDhSHk3hjj4yTokNTh8gv32YLJit
         KvrQEVxhO5iQ8oO2uYpBVyR/4iRhGEIvMeMaG+mJMnyzQNkUbmMcP2kiKFqww24VJUxE
         ehCFTGLqMFpwG/iktEBaAwTyCSMcdaSL0HFA1qY/E+hqwFV6jbi6zeaAecCbd5IlIzlv
         yMxYsZ97wc4qpNY5S38Oui217EcxDqDivaOUkJ9zjAHG9I8lqVsYs8WguOcNPgMDlcOH
         hjQ1Hn6XYmpDSeii2RrVXL1N+d1kOabbm+n27nfJUF43A7cKysvqIjIJq5Ju+HCQwahQ
         oqvA==
X-Forwarded-Encrypted: i=1; AL+hErEIvyMO+ZmPBzqy9VdS60PA4MNyQpIB43/mn4Cu8HyBMfE5MyaSX9/8NAaynUCVNZP6kuD4DgEXXOFE@vger.kernel.org
X-Gm-Message-State: AB4q+uEDR7p87IT04R4cWYUE9zXdnHXRbLPVZ69hN/ZdngWdxh+BjAEm
	GLKY3RvomgfVpbIO7zd6sJ0BygixhbSf29vjKxGGAEzkbG8oMrygkbWyGXFLOD5CB2g=
X-Gm-Gg: AZFdTZfpIreV0tCFo63rGvnOuVpMhpM3n1JZwl9A5QguCQlY1rtJGJq3oi0LQMQv8vA
	ZMY1DgbHAJReJZ7ZXkVSrFki1ErJBFIxPJ3fl//UuywIj0FB/duuP1Nmi62XVxtg1LYI4Nvl9Hl
	DkL8fvJ2DAJjIQZCSAFDVmdC89MgmdkWxJoi2DO8cLzujxlizCUhNpqFbeUZLnnhHgYLWlrNAZl
	CbfQLq6x28OvRbkpWPEP1Cs2wKaquIS6xc4WgsNEX7mKJ7vQ7gAZex8ugkvSwJbsNUNrzIOTVqX
	XbuaAFReDhjE06b9gbCNlwpTCWhVQSTXMioGoABx5v30XZkxRdJLYulEiI/YKSwtsEdAJuShPeY
	8JyFH1CkL/7iBJZfKQaVwgnAicoITGkPUA68amR9pEQqcQlCih+M+6eiNMgApcv36kDrEkl/BM2
	lxEbDpFpg37+Zslubp88/8F1VnFMDe/UhoNTqxY0eaykyLcPNbtJStOKoNyHInlb7nyJP7mkfj2
	g8l2uWeheJ6Mq/yfmEs18EvEURHZu2mjen+jS3YllO7wFUl01NQuKSrr2mWbYB3SiZtlb9LZYoK
	t8tUrdYOYC3N0dQa1QInG06e9SrQpH6B6VA2taBwhXa31zt6Qg/GGgsq5t7DWRL8W7s9FUULC0v
	0BtPJO055rgKm+CW3z5zssgIGI7jtNMY25zuNxq8=
X-Received: by 2002:a17:907:3f09:b0:c55:8a3a:6410 with SMTP id a640c23a62f3a-c59ea804366mr1292126866b.12.1798627398854;
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:13 +0000
Subject: [PATCH v2 08/15] scsi: ufs: core: add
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
Message-Id: <20261230-blazer-ufs-v2-8-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Konstantin Vyshetsky <vkon@google.com>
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

Add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT, modeled on Konstantin Vyshetsky's
out-of-tree workaround. With the quirk set, disable Auto-Hibern8 and
read a local UniPro attribute before stopping a submission queue in
ufshcd_mcq_sq_cleanup() and ufshcd_mcq_sqe_search() so the controller
exits Hibern8 to process the UIC command, then re-enable Auto-Hibern8
once the queue restarts. Propagate link wake-up failures so callers do
not touch SQ runtime registers while still in Hibern8.

Use hba->ahit_mutex and hba->ahit_disable_depth so nested disablers
work, sysfs idle-timer updates take effect afterwards, and
ufshcd_configure_auto_hibern8() cannot re-enable Auto-Hibern8 while an
abort holds it off. Hold hba->ahit_mutex across disabling the controller
and waiting for HCE to clear in ufshcd_hba_stop(), setting
hba->ahit_skip_restore before unlocking so probe-time aborts or an
in-flight abort finishing across a host reset cannot re-arm
Auto-Hibern8 before ufshcd_configure_auto_hibern8() clears the flag.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Cc: Konstantin Vyshetsky <vkon@google.com>
---
 drivers/ufs/core/ufs-mcq.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/core/ufshcd.c  | 43 ++++++++++++++++++--------
 include/ufs/ufshcd.h       | 32 ++++++++++++++++---
 3 files changed, 134 insertions(+), 17 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 7b9cf420a6b9..4ab4fd1de9ae 100644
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
@@ -599,10 +661,15 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 
 	guard(mutex)(&hwq->sq_mutex);
 
+	err = ufshcd_mcq_ah8_disable(hba);
+	if (err)
+		return err;
+
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
 	if (err) {
 		ufshcd_mcq_sq_start(hba, hwq);
+		ufshcd_mcq_ah8_enable(hba);
 		return err;
 	}
 
@@ -648,6 +715,8 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	if (ufshcd_mcq_sq_start(hba, hwq))
 		err = -ETIMEDOUT;
 
+	ufshcd_mcq_ah8_enable(hba);
+
 	return err;
 }
 
@@ -697,6 +766,12 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 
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
@@ -725,6 +800,7 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 out:
 	if (ufshcd_mcq_sq_start(hba, hwq) && !ret)
 		ret = -ETIMEDOUT;
+	ufshcd_mcq_ah8_enable(hba);
 	mutex_unlock(&hwq->sq_mutex);
 	return ret;
 }
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index cb4c114ae8b0..6779a5c99295 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -4784,12 +4784,28 @@ int ufshcd_uic_hibern8_exit(struct ufs_hba *hba)
 }
 EXPORT_SYMBOL_GPL(ufshcd_uic_hibern8_exit);
 
+static void __ufshcd_configure_auto_hibern8(struct ufs_hba *hba)
+{
+	lockdep_assert_held(&hba->ahit_mutex);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	hba->ahit_skip_restore = false;
+	if (hba->ahit_disable_depth)
+		return;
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
@@ -4805,16 +4821,14 @@ void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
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
@@ -5200,10 +5214,13 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
 	int err;
 
 	ufshcd_disable_irq(hba);
-	ufshcd_writel(hba, CONTROLLER_DISABLE,  REG_CONTROLLER_ENABLE);
-	err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
-					CONTROLLER_ENABLE, CONTROLLER_DISABLE,
-					10, 1);
+	scoped_guard(mutex, &hba->ahit_mutex) {
+		ufshcd_writel(hba, CONTROLLER_DISABLE, REG_CONTROLLER_ENABLE);
+		err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
+					       CONTROLLER_ENABLE,
+					       CONTROLLER_DISABLE, 10, 1);
+		hba->ahit_skip_restore = true;
+	}
 	ufshcd_enable_irq(hba);
 	if (err)
 		dev_err(hba->dev, "%s: Controller disable failed\n", __func__);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index e10f671811cd..2dd315bb00f6 100644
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
@@ -1001,6 +1011,11 @@ enum ufshcd_mcq_opr {
  * @pm_lvl_min: minimum supported power management level.
  * @pm_op_in_progress: whether or not a PM operation is in progress.
  * @ahit: value of Auto-Hibernate Idle Timer register.
+ * @ahit_mutex: serializes AHIT access across core, sysfs, and host drivers.
+ * @ahit_disable_depth: nesting count of paths that have AHIT forced off.
+ * @ahit_skip_restore: skip restoring AHIT when the last disabler exits,
+ *	set when AHIT was disabled in hardware or in ufshcd_hba_stop(), and
+ *	cleared by __ufshcd_configure_auto_hibern8() or the last disabler.
  * @outstanding_tasks: Bits representing outstanding task requests
  * @outstanding_lock: Protects @outstanding_reqs.
  * @outstanding_reqs: Bits representing outstanding transfer requests
@@ -1158,14 +1173,23 @@ struct ufs_hba {
 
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
+	 * Set when the first disabler observed AHIT disabled in hardware or
+	 * when ufshcd_hba_stop() disables the controller, so releasing the
+	 * last disable does not arm AHIT early. Cleared by
+	 * __ufshcd_configure_auto_hibern8() or when the last disabler exits.
+	 * Guarded by ahit_mutex.
+	 */
+	bool ahit_skip_restore;
 
 	unsigned long outstanding_tasks;
 	spinlock_t outstanding_lock;

-- 
2.98.0.rc2.307.g244b56dba8-goog

