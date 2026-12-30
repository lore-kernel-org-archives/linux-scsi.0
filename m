Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602612;
	b=k3GX9WLrWrteqi5w9KHNIXeEoRIja3OWwhBZAszcaegx9YhMIUn3q+O5xYJ2LtI1ubDw
	 gTlCt3s2GSCaFp7hZZ5B0qQT1HL6viCVc8VvCZudMvtKQOW0sdo/MkpimwJr/2DweRkk5
	 vok5wE7HyV8E3FyiiJ0h1c4MLPWGk+Myxh8qtSV2hT1Wpwtr8aZuSjYWnO67L0Eht213O
	 DIaVJP21q5vzHKfLkIVSf5XBhWw8UPLrSiP+hoXZEAGNVLc0kTutukWO5FkZ2sZpX8+3F
	 gBXNoXINVJEGNQjkkRoIiy7rw1iyNNNEHNXmJOUMjs02vwtuoZbBt39Am6RS6O3NkLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=avr8RqsX4qVak5ZP2odXJ09TrThb2UI1mSRLYaynrfk=;
	b=AVpgXoZFSHZkmkOt3mr5TfNbqPM9cpDewfoF6UCuiFOWiWnbQibI3+RMj4+CfrqhTwHq
	 64B0x4h6rQQldAsSn95NpqGUEFfKNHAzuA+KH7SJqVSZuo+eorY86yWzNHnAlDLIRYHil
	 QObpRulIGnoxpoOR+5BgK7bkYAUMxNxKLvzO6/efk4lTEnt/XkodCylMAYLPKGdea7bA3
	 7+MgOozgUoZHT8smmlYkfZb0MNGUQzCxWZpkctgBI53z4jNyNG539P6/wU2lADU6xHp6y
	 MyxMdrhQACrvu/WLFEi649g4UyJGAs1eO6j5sJ4ZqoRgTYJV7Dbo4KxF1Y8UVjMw6HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP59TWYf;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2763606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 03:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2763606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP59TWYf
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so3598542a91.2
        for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 19:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798602611; x=1799207411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=avr8RqsX4qVak5ZP2odXJ09TrThb2UI1mSRLYaynrfk=;
        b=rP59TWYfi5KHmF7azjd7opWae2ykYJBD+QyfFMQstvJMEKKisG11BX0LPglGyBoRkz
         JX1DcZMj0m2n4ha2wPLHUcb9OFzsnNIb5lylX/e3Cm/yw3PGy2sB4j7VYrqlAx883xLv
         4jYak9yNEuc3WNd583LQpugtuKijUYNA1J8sh7vutqtFnjqwlVTB8/5VHABLkNcbA7yu
         ZdxViU0oeKaU47fZ7HnvAXFADtgLaZx6rpmlyCHESRAJDBfjJDumxoNzkePxVeOlqB9c
         w1qJ6jJsiy2YW8p2NdtdUE+DFVle09N1prLZF9s96CuQ9ZILiTDrHO9SK53SJ5g4KXDy
         KfMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602611; x=1799207411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avr8RqsX4qVak5ZP2odXJ09TrThb2UI1mSRLYaynrfk=;
        b=ctQGOrEtozQ29hxgAHMF2kvTy22byZgY1SNWUif5+IDicU16+HxgcDTG2M4mm7QtmE
         2sTZFk57dJ4ozRywH9/8gNORGuG63F5ecqAT4Zyiows6447SlqY+AgfclK2se0lszHqD
         zKlw8f0hlmcJTcE0atKBs37D2MZoxvwpEa96mzj8nSjTUFW73A76nhIVN9jKTTKvwvOj
         eSfQ28I2qBUcfPl/OaiBFxRN8iafyRBz4gSMGkxuSs8FlSlhnIW7btmXYXj4weVckeyF
         Wt0ts8Gz94NxnaStR3y050sRe6PdjEhFKXE5FhtJav/dmBbTEEyB97Y2Zq0BCkYHTdUF
         qqkA==
X-Forwarded-Encrypted: i=1; AL+hErG5XI/TQr+xU6sqmH8mjW55VCTjO1ajbCZEAXpLx6YhtgR/Brb3P+1ocMwfhtZIzlVzCoLm/gjo3ajc@vger.kernel.org
X-Gm-Message-State: AB4q+uFS2PxmAsgGVoCeXlYs62AaADhnwvVqJI+8HaYxOB4/REymHjP9
	WfSG/RcaCz3J/wL9VnXo8k9SykHRLIRm0tbBs+Rq4vl1T+4De8uwz3GyhSFfE62mswo=
X-Gm-Gg: AZFdTZcavzNDFE0TyVvAv52sxhLD3YVS+DZRhLkOexIctSCl96USAfZ19ExvkR+N1hs
	QKzZj96q3XkBouO79omQKiOIqabDYPwg50ckM+Obvq+OfsSN8zTKlUT10WcFJVuzaV7W/pAfh0N
	r/Ua/AgTpQCGz1dTp2dFrXRcuJSx6/CYDLZ09vyBOKkVwMOPBz839LopwdLorIAG7I33ZqsIz4u
	OgFO0J31HKwIXyhu5uybpGcdowDKKGn7WGYw97QLp9iULkfGIPpyvsQUU6AO4C5zSjjlEXnb0la
	pxI2uKorhcA+zFTNLyfZauVQn6Qpigesyzx1Y9ZUH5TRU0DDs5iGwFq+0xGBZk5ONRltSEnz84T
	MGYSDEpSiDmVEQkdwytkJJ8PSWZhUze7o3Wd91nhrifwRuAgKRfYE74DP8F3PQA+pcU4MuzkoEI
	4B3jIg3ZVB02jp3/73jhMu8c6hP1/0s8wb14Zgu09rgoyB0F4JOhrueb+hAK/Be3Z/kgoMk0uap
	ANE5WEa2tC+cKSMmcawfLtycyppvgtXxP39xzTOzr9smLgE+rlBEFKzKV6gE/qq78oDRHilfLBi
	k+thwMMs2kP3ShIVbVkc8+/Oil/VqsFVEBrHtPWZWyptWRq+B8xvXzY=
X-Received: by 2002:a17:90b:4d86:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3bbbb4514ffmr17546440a91.20.1798602610751;
        Tue, 29 Dec 2026 19:50:10 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm46399879a91.4.2026.12.29.19.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:50:10 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Sumit Saxena <sumit.saxena@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>
Cc: mpi3mr-linuxdrv.pdl@broadcom.com,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: mpi3mr: Fix a race on tgtdev->starget
Date: Wed, 30 Dec 2026 11:50:05 +0800
Message-Id: <20261230035005.363837-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

mpi3mr_remove_tgtdev_from_host() tests and uses tgtdev->starget several
times without a lock. mpi3mr_sdev_destroy() and mpi3mr_target_destroy()
clear it under tgtdev_lock, and the latter frees starget->hostdata.

This patch fixes this potential race by getting tgtdev->starget and taking
a reference on starget->dev under the mrioc->tgtdev_lock, following the
similar pattern that mpi3mr_refresh_tgtdevs() uses.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: 13ef29ea4aa0 ("scsi: mpi3mr: Add support for device add/remove event handling")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/scsi/mpi3mr/mpi3mr_os.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/mpi3mr/mpi3mr_os.c b/drivers/scsi/mpi3mr/mpi3mr_os.c
--- a/drivers/scsi/mpi3mr/mpi3mr_os.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_os.c
@@ -920,30 +920,38 @@ void mpi3mr_remove_tgtdev_from_host(struct mpi3mr_ioc *mrioc,
 	struct mpi3mr_tgt_dev *tgtdev)
 {
 	struct mpi3mr_stgt_priv_data *tgt_priv;
+	struct scsi_target *starget;
 	unsigned long flags;
 	bool discard = false;

 	ioc_info(mrioc, "%s :Removing handle(0x%04x), wwid(0x%016llx)\n",
 	    __func__, tgtdev->dev_handle, (unsigned long long)tgtdev->wwid);
-	if (tgtdev->starget && tgtdev->starget->hostdata) {
-		tgt_priv = tgtdev->starget->hostdata;
+
+	/* user space may remove the devices of the target at any time */
+	spin_lock_irqsave(&mrioc->tgtdev_lock, flags);
+	starget = tgtdev->starget;
+	if (starget)
+		get_device(&starget->dev);
+	if (starget && starget->hostdata) {
+		tgt_priv = starget->hostdata;
 		atomic_set(&tgt_priv->block_io, 0);
 		tgt_priv->dev_handle = MPI3MR_INVALID_DEV_HANDLE;
 	}
+	spin_unlock_irqrestore(&mrioc->tgtdev_lock, flags);

 	if (!mrioc->sas_transport_enabled || (tgtdev->dev_type !=
 	    MPI3_DEVICE_DEVFORM_SAS_SATA) || tgtdev->non_stl) {
-		if (tgtdev->starget) {
+		if (starget) {
 			spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 			if (mrioc->stop_drv_processing ||
 			    mrioc->reset_in_progress) {
 				spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
-				return;
+				goto out;
 			}
 			if (mrioc->current_event)
 				mrioc->current_event->pending_at_sml = 1;
 			spin_unlock_irqrestore(&mrioc->fwevt_lock, flags);
-			scsi_remove_target(&tgtdev->starget->dev);
+			scsi_remove_target(&starget->dev);
 			tgtdev->host_exposed = 0;
 			spin_lock_irqsave(&mrioc->fwevt_lock, flags);
 			if (mrioc->current_event) {
@@ -954,7 +962,7 @@ void mpi3mr_remove_tgtdev_from_host(struct mpi3mr_ioc *mrioc,
 			if (discard) {
 				mpi3mr_print_device_event_notice(mrioc,
 				    false);
-				return;
+				goto out;
 			}
 		}
 	} else
@@ -964,6 +972,9 @@ void mpi3mr_remove_tgtdev_from_host(struct mpi3mr_ioc *mrioc,
 	ioc_info(mrioc, "%s :Removed handle(0x%04x), wwid(0x%016llx)\n",
 	    __func__, tgtdev->dev_handle, (unsigned long long)tgtdev->wwid);
+out:
+	if (starget)
+		put_device(&starget->dev);
 }

--
2.46.0
