Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980326;
	b=Xwvu+39hIvSy4Nhb5skJ/grSM+4zaIPeXOWrncTWMQcO3NjtmsAWyd+g+uNtxRCWu6Gz
	 QKXKksw3rz13KDuEVOF0Mz//6aLbHNr8+KROkBmGjvpXu3U8CrKkuSm1xC6YYMajZR4/8
	 iQvY8qJzYTCD8dmNjFOSfkhcmtb8p/QPfBh7RS07zo1YVV/BbpiO0/M/r3Do69eVb1Mm+
	 +zyWkbAXKDsQfOseNOmvK5BBMYHXyF2uw8Y7dqZc3FilwomzURikFMMNgyALhz/ALz4B8
	 nomxLGu9yzonZnjiaJN4MShtVAASA9mN6ptxfGFcMXEoadaRxHCTu1z7Tu5NH2MgO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=hn+2i8i39b0iolPOEpcZ3QnTjuK20m30l0PnnS/VdYw=;
	b=rjIUyo4oghM4lG0aJe0Pgf+fqZ2PoBKx5lPp89JUcIg7Qaxy6KUO0sSVuoJj7kKjeQOp
	 5Tb8/liql5iDk64CrZubHQPhl4ZmHwdNbPthwY4VRKpouS513KnJw4hoOEEsDk/rsCiiy
	 WvV18ggrb0vUdZlqeFqrMBqWbFuiF8B8k4QpeKUaUXRdZdW2iNZiwZo1Zqql+gk8M61wr
	 8If5i0gKNKIZf787DhDFrJ65h8OSxzVeT3WMorZtRP1Ov9mZGCUh7q1wi3lzDQl+9nmZb
	 DUZPCtIowDtH+DgC9iFnqKVmXjZUvycqACyY/cyTiMGCSaqEj5sgpw/03gAE2OImM+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IR4BernS;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5067D606A32C
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 19:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5067D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IR4BernS
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da564d9f2so12400146d50.1
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 11:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980325; x=1796585125; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hn+2i8i39b0iolPOEpcZ3QnTjuK20m30l0PnnS/VdYw=;
        b=IR4BernSwf76JyEgRA52VOW/w2m4OUz0bdKBOYqedrNgOtdanRcHUE3Hn52MSgZMAY
         0anGR1ztADx1hakpn63J52jp74g/EiIifiOEKzr0TG5k74W7WWP4hV4aYhxrg4S6RRL3
         u4IGOrcWExBSZHaqXmGM6ls/uNCvKIaYwUDxg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980325; x=1796585125;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hn+2i8i39b0iolPOEpcZ3QnTjuK20m30l0PnnS/VdYw=;
        b=GO5PnByo2a6FtEUXlz7VFzTDy4OGWIvUf2Cflu/EzqHw5UWx1L1W1Cl8c8uYhrA3cx
         SEvon1ObcVaQZba7tsffQOGRfCQTNb8mFXguPR3Fq3LyeoUi8XU+iiWKR749DJ6tmgli
         Eq81PZWcosY6kfufBINmAhyCBYqE3UA9F535wKqWfzrmd2/rwnHiJjLrzCzh47+YKTHC
         yR/eLCSENeE5ouNn+0ioRbQwAaJLGmP+xpCIEcv9cKNz8PjxP1bpbbGpdnFWBua3spZA
         UF/XQI2/BNUEJMif6EdXhWklTeQov39g0CYPXAtD2Vc5eEYn/ahhs9jHqAoYRvgd8OJU
         HdHw==
X-Forwarded-Encrypted: i=1; AL+hErEFrpTfpIc3h83Dwujc+bA8g/u/EcC/0eomBxBS8w/S8ppTgsrR/yJdYz5FxNEVNVpbtiBqxDAmcCZ1@vger.kernel.org
X-Gm-Message-State: APuU4Z9gyaCHLwRSGP89AgtHTWz+JFuscPUaoGMc5FKccpafK/LIXKog
	vvKsQi1SlY5tDiDx7F4PbFFErFkLZlQ5pAskO/ayp8cFJLx4lMChPJj8V/mBD7cX8dg=
X-Gm-Gg: AZFdTZcRC0oS09WxJPN5d8nDLpKNdqdMv+hRedrE0uLt1HxtKbhbHmOkRyJmkxHGJkm
	lVU5xkt6HDo4S3DG7NGsOmzlElZKVE9qMk3ke4SAGbTL0nY0VIFHwKNCB2FqykSewoKfgLi/NEe
	FJho7QMrwcy5uu7ZooZ/FocB9Xz/CutzMLJrCd5TSeycYQU5zgjiRsBzgPwVPlVRW+nAfxHqMk+
	2Fvu8RcibvJy7lDlBcYfKhLZoyBRS9LBqltuSCrrZio2C0IOnKhl+eqnYNmuVBq2H4+q+SKMnI+
	y65HyUcCe95SbKLU3zn+pRCh98S2x5Di2MYqEALAiw3zAiRM7uwLBkCGthIlzPGqLq0Iua2FuCw
	PWGmwxD8rJyWTWQjWP94DxXVWXM7ZwTdyIhsQtoKneGC9t8y3zyyVd4xdgGMYmUr/C3TvUXlcij
	RRsvfwYDKBgDGimmy5jKrkDjL2mDYbZ6Vq4i0z8VUvnQPioF0LrNZm32OSGrKAB+rD8I9yCX6ci
	msgvb0VSbMuj9SS3znHOO1brCJ+dMIN5Fci3mKqS5gElk+sxlOxTVOVkOjX8zGP12Nm7SyXhB+8
	fCWhmmLRGUqFj0M9VCaS6ki2EEt8z7xJcX9LzoMkEWekJDakfG/pIbHHkYcIYngdijcBvpdjUXN
	Fqc+VPebaOD9XDtLKQGDt12+qc02e1v9bfxUYtVTEvPPsOEzsdepQyFmAfw9ekZn8zg90RVs8YR
	vSk0h9LvNXk6uwFdBLZEenLp0YzotPi7xctdk/sB20ejPZxydtHql0UMLBtn8S/wrqm1Uf2jb6i
	b4g9jkrTNLGRGmwKrKZNto=
X-Received: by 2002:a05:690c:693:b0:8b5:6e9:2183 with SMTP id 00721157ae682-8b520319b6amr128330347b3.7.1795980325375;
        Sun, 29 Nov 2026 11:25:25 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b085bsm122042707b3.16.2026.11.29.11.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:24 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:22 -0800
Message-ID: <e7f5fc5e63a1b6b3dec03ab94886b087b5070880.1795967558.git.chris@chrisdown.name>
In-Reply-To: <cover.1795967558.git.chris@chrisdown.name>
References: <cover.1795967558.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/5] scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors after
 a mode change
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sd_config_write_same() sets max_hw_wzeroes_unmap_sectors when the
zeroing mode requires unmap. However, it does not clear it later. If
the mode changes to one that doesn't unmap, the old value stays, and
the queue still reports that write zeroes will unmap.

blk_validate_limits() also wants max_hw_wzeroes_unmap_sectors to be
either zero or equal to max_write_zeroes_sectors. This means that if
the write zeroes limit changes as well, the whole update is rejected
and none of the new limits are applied.

This can already be triggered from sysfs. On a disk that was in one of
the unmap modes, writing "write" to zeroing_mode and then 0 to
max_write_same_blocks makes that store fail with -EINVAL. From that
point forward, so does the limits update in each revalidate. The next
patch makes the zeroing mode depend on the capacity as well, and then
resizing a disk can trigger it too.

So, let's clear the limit when the mode doesn't unmap.

Writing to zeroing_mode doesn't update the limit at all, so it can go
stale in either direction there. Let's set it from the new mode in
zeroing_mode_store() as well.

Fixes: 6dffe079fe36 ("scsi: sd: set max_hw_wzeroes_unmap_sectors if device supports SD_ZERO_*_UNMAP")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index dc45df819c42..13e399631fa8 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -146,6 +146,17 @@ static void sd_large_pool_destroy(void)
 	mutex_unlock(&sd_mutex_lock);
 }
 
+static void sd_config_wzeroes_unmap(struct scsi_disk *sdkp,
+				    struct queue_limits *lim)
+{
+	if (sdkp->zeroing_mode == SD_ZERO_WS16_UNMAP ||
+	    sdkp->zeroing_mode == SD_ZERO_WS10_UNMAP)
+		lim->max_hw_wzeroes_unmap_sectors =
+				lim->max_write_zeroes_sectors;
+	else
+		lim->max_hw_wzeroes_unmap_sectors = 0;
+}
+
 static void sd_disable_discard(struct scsi_disk *sdkp)
 {
 	sdkp->provisioning_mode = SD_LBP_DISABLE;
@@ -621,7 +632,8 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 		   const char *buf, size_t count)
 {
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
-	int mode;
+	struct queue_limits lim;
+	int mode, err;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EACCES;
@@ -630,8 +642,12 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 	if (mode < 0)
 		return -EINVAL;
 
+	lim = queue_limits_start_update(sdkp->disk->queue);
 	sdkp->zeroing_mode = mode;
-
+	sd_config_wzeroes_unmap(sdkp, &lim);
+	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
+	if (err)
+		return err;
 	return count;
 }
 static DEVICE_ATTR_RW(zeroing_mode);
@@ -1245,10 +1261,7 @@ out:
 	lim->max_write_zeroes_sectors =
 		sdkp->max_ws_blocks * (logical_block_size >> SECTOR_SHIFT);
 
-	if (sdkp->zeroing_mode == SD_ZERO_WS16_UNMAP ||
-	    sdkp->zeroing_mode == SD_ZERO_WS10_UNMAP)
-		lim->max_hw_wzeroes_unmap_sectors =
-				lim->max_write_zeroes_sectors;
+	sd_config_wzeroes_unmap(sdkp, lim);
 }
 
 static blk_status_t sd_setup_flush_cmnd(struct scsi_cmnd *cmd)
-- 
2.56.1

