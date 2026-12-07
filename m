Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610095;
	b=MDgBpitvCKhRFxPnBYMSwCAIqgcqaoBwhPKY2LA1RPtGVaV0XirFKE5/yhO1pdOyZ/Dg
	 JxIRLvZIi4EPOkwn1Rr8/wZEAC3PZeABLWPyKc09NzY+HIwNm6MXzUPCXPD1IToFON5bY
	 BDEudOuC0oy3AFG77Ij0aLtDcI4AC6SIq/eM+EKDOqsN/kvGXb2MsCFSO49UHn5xeukf3
	 DO9AUkHYKWlj2FDTMV1Wv0yCqpbGWJU6664m2CbjtNhav85m7AYrGAueieFCYK2Yaq7qr
	 65XatUp3L0aC6D2yJbif/dIGlRtsO8MflNL5ShPuH+pR76G7Ph5bk2MNT/PMpjYxjpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tCYfVp9GFSD6ItMT71vCPHJwAp8YM0chHjLwv4yUrDU=;
	b=5DwunqvhXMP6IRKXpjynyjLOo+7WSA4KZLDnmPERc86WhYBsMhkYwCMK+CKH8kNW2RDT
	 fTseSJaiBkpQ/dIhID3Tomme0BvnmvM4LQEHCxI/IffAB/hFzI9tOgc0IFohUV9xkAmKc
	 59VOiqocCMxdmbQidS2YzHdWJAG8ZZXnAbLlIwvBkYO/1/HSJ3y3Ku8CL8DW4z1QMa8pT
	 ptzvjlrPvLJ1aI1+8C2CzlqEBXNl4bml4FGQsHnM6yt9/H/M1xAXn3MmB9wFrAcxMqEHl
	 Nz0+S2CpBIE+RYGMsiNLCeCywj+Lmjsp710YssIly3UCz477gL0MQQHPEIcm/bTrCFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="ZWHW/QOx";
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F37606A33F
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F37606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZWHW/QOx
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4c685c751so21891347b3.1
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 18:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610094; x=1797214894; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tCYfVp9GFSD6ItMT71vCPHJwAp8YM0chHjLwv4yUrDU=;
        b=ZWHW/QOxdsTSgYgSdDn9ombz+BWbEqNAp2TWJwqv8lxkYS6CV+qBR7UVLFgOgmPeid
         4krAUIkFB6iOQpL9svl3e5d8llJcxmf7e+cGIlVG+WqAFL8fnDULjEfoeaJ+7yAQw/Vo
         +RLJxOJhQV/cBDjRZ5aA0hwUUB6ofVUX6rmRI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610094; x=1797214894;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCYfVp9GFSD6ItMT71vCPHJwAp8YM0chHjLwv4yUrDU=;
        b=rUqkZnfRrNW+qow4D4vZqviTpCwu5kUW6gK4uCkVRh/xK2fc4U+Fx+AfOtF6KObWSw
         VPuUT2AEdb8nPQsoU8PhXE2uRdAD3mY4+kOlQnphIWUlUCMASEHtblQ8bV/trlZDymSO
         WOxj4Hrdas/lwTXL+bMmoUzSRG8Qu5vg9kcAvHCwWVstpm3CGtwILoLLW5KFeJy3j85y
         vtIMlIhbXLasTKnCvFYH77pnzem/r12zsPB3SVFxbuEO+T3E9RBGHDro9alBtk7IrKRd
         Nsjx28j9Td2AJjDngl0vxX24ocmqKBdoky1U3led63/Kv1X9SVb2ULb4+4zQDx0u33+D
         Ak2Q==
X-Forwarded-Encrypted: i=1; AL+hErEI0u3cBFTCwIi9+g+PG3ME2eA8/MwjNyd4zpi1Oj6oStdIuZ74E1L8WN8HUQJHoMTrY1kFjel0VAuc@vger.kernel.org
X-Gm-Message-State: AB4q+uH9ofyFhCN8nTnCaXUkPYEmMRj2tHyoq432yuBxy8d6expAnkAF
	+FcdW/uCU4oDle9P3nGAfhXmIcTrNsO/+/RR2NVlV06wZ+lFVp+/sEKocxWl4HOX2YQ=
X-Gm-Gg: AZFdTZesCwn6A2DzCvLrp9NLdKOfo0C9pj/XSohUso4vHrkWW84+yYgrbpWbOH/lTXB
	GI7uKDbtJCQyEHx4urDXSTZgbdzRPldKL0RWXpuT9b/QUlCmTkiYa22n0jNHIi2LnwP+WHnQFDg
	IM6Dco4zDtdYz0Dq/yMsGoNCaSPPij8WA9WA+oSqyHQoJC7l05sQVl6N9PYFIQHmpr0Y1+sbKEm
	6DhEwjzoXeFP8Tf+J39p8dF8dFRlrc7g5gATmV9YmlyzIWoyXtr9iUh6ffEoeV+c/W16fcHMYB+
	KWk1aDN/UbpNnse08CY4RuXkLCaTCLrJjf9DPUnlVkwgYYtm6AyPKPHWo9nsHq25sk5gx/WxGXC
	eDPy1YaU9FzFkuqNtriQ+gj2bn0fz8MlzsRiO/aUMu/oln3eXEaXkoFPyMBfADtawJHcOGBvck9
	3yaAShKaFIt1tuPtCzYZxgOnsy/hEnLu+Kjjl+OTic7NRibsQPTIKlOxvk8UV42Huv59EhQLLEZ
	hs/UAyxrZYX1xx/cIQ33XGh1mrDp/5yNnwuU7CVlDI4HGKWZnjVO6jKrL2MGFNsa5VomRlr0eXo
	JHEkhp5QkbrtmvF0au4ITbV2TITA5gyc0U7UPY9ou375yz4k4XAOc5rfG0ejknJoMd27/X9fYDj
	fEieisLlIetO+gD7mYpLBzheGLtSDMSryQCSetkz8zblNlx16oGiwSrPBwAd3vdsaG/nMz5wI/o
	IxCfrxjYxt0WRmKybqCVonMM8gyt9Dmn5kjJoE842xNdrZSMVICB4pt+PWUrotRXbYxktXJlbAy
	oidCGoJaea6CZKHFvyhI1Y4
X-Received: by 2002:a05:690c:6d08:b0:8b4:d44a:c4ce with SMTP id 00721157ae682-8b660d7b138mr35709657b3.82.1796610094178;
        Sun, 06 Dec 2026 18:21:34 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547e7sm40502377b3.17.2026.12.06.18.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:33 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:30 -0800
Message-ID: <edd3dae0547bdb67dceae680c9bcbca11ec95e6a.1796609223.git.chris@chrisdown.name>
In-Reply-To: <cover.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 3/4] scsi: sd: Fix WRITE SAME(10) count truncation and
 defer capacity growth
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

sd changes provisioning_mode and zeroing_mode before it freezes the
queue to commit the new limits, so requests that were already queued
and sized for the old limits can go out as WRITE SAME(10) with a
truncated count. For example, writing writesame_10 to provisioning_mode
while 0x20000-block discards are queued sends them with a count of
zero. A shrink that moves the disk to writesame_10_unmap does the same
to queued write zeroes.

Only change the modes once the queue is frozen. That includes
max_write_same_blocks_store(), where sd_config_write_same() picks the
zeroing mode again. zeroing_mode_store() doesn't change the write
zeroes limit, but sd_disable_write_same() clears max_ws_blocks without
waiting for the queue, so the store can accept writesame_10_unmap while
larger write zeroes are still queued.

sd_revalidate_disk() can't freeze the queue while it still sends
commands, so sd_config_discard() moves down to the commit. A capacity
that shrank or stayed the same is set before the commit, because
sd_can_use_ws10() reads the gendisk capacity, and the modes need to be
chosen for the new size. To avoid exposing a disk that just grew past
2^32 blocks while it is still in a WRITE SAME(10) mode, set a grown
capacity after the commit instead, under the limits lock and from
sdkp->capacity, as another revalidate may have run in between. It isn't
set with the queue frozen, as lockdep complains about sending the uevent
with the queue frozen.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Fixes: e4b878371b85 ("sd: implement unmapping Write Zeroes")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 57 +++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 48 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index c43062feee2c..2de9757ea1fa 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -605,6 +605,7 @@ provisioning_mode_store(struct device *dev, struct device_attribute *attr,
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 	struct scsi_device *sdp = sdkp->device;
 	struct queue_limits lim;
+	unsigned int memflags;
 	int mode, err;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -623,8 +624,12 @@ provisioning_mode_store(struct device *dev, struct device_attribute *attr,
 		queue_limits_cancel_update(sdkp->disk->queue);
 		return -EINVAL;
 	}
+
+	/* Queued discards are sized for the old mode. */
+	memflags = blk_mq_freeze_queue(sdkp->disk->queue);
 	sd_config_discard(sdkp, &lim, mode);
-	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
+	err = queue_limits_commit_update(sdkp->disk->queue, &lim);
+	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
 	if (err)
 		return err;
 	return count;
@@ -654,6 +659,7 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 {
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 	struct queue_limits lim;
+	unsigned int memflags;
 	int mode, err;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -671,9 +677,15 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 	}
 
+	/*
+	 * Write zeroes queued before sd_disable_write_same() cleared
+	 * max_ws_blocks can be too big for WRITE SAME(10).
+	 */
+	memflags = blk_mq_freeze_queue(sdkp->disk->queue);
 	sdkp->zeroing_mode = mode;
 	sd_config_wzeroes_unmap(sdkp, &lim);
-	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
+	err = queue_limits_commit_update(sdkp->disk->queue, &lim);
+	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
 	if (err)
 		return err;
 	return count;
@@ -722,6 +734,7 @@ max_write_same_blocks_store(struct device *dev, struct device_attribute *attr,
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 	struct scsi_device *sdp = sdkp->device;
 	struct queue_limits lim;
+	unsigned int memflags;
 	unsigned long max;
 	int err;
 
@@ -737,6 +750,9 @@ max_write_same_blocks_store(struct device *dev, struct device_attribute *attr,
 		return err;
 
 	lim = queue_limits_start_update(sdkp->disk->queue);
+
+	/* Queued write zeroes are sized for the old limit and mode. */
+	memflags = blk_mq_freeze_queue(sdkp->disk->queue);
 	if (max == 0)
 		sdp->no_write_same = 1;
 	else if (max <= SD_MAX_WS16_BLOCKS) {
@@ -744,7 +760,8 @@ max_write_same_blocks_store(struct device *dev, struct device_attribute *attr,
 		sdkp->max_ws_blocks = max;
 	}
 	sd_config_write_same(sdkp, &lim);
-	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
+	err = queue_limits_commit_update(sdkp->disk->queue, &lim);
+	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
 	if (err)
 		return err;
 	return count;
@@ -3827,7 +3844,9 @@ static void sd_revalidate_disk(struct gendisk *disk)
 	sector_t old_capacity = sdkp->capacity;
 	struct queue_limits *lim = NULL;
 	unsigned char *buffer = NULL;
-	unsigned int dev_max;
+	unsigned int dev_max, memflags;
+	sector_t sectors;
+	bool grown;
 	int err;
 
 	SCSI_LOG_HLQUEUE(3, sd_printk(KERN_INFO, sdkp,
@@ -3881,8 +3900,6 @@ static void sd_revalidate_disk(struct gendisk *disk)
 			sd_zbc_read_zones(sdkp, lim, buffer);
 		}
 
-		sd_config_discard(sdkp, lim, sd_discard_mode(sdkp));
-
 		sd_print_capacity(sdkp, old_capacity);
 
 		sd_read_write_protect_flag(sdkp, buffer);
@@ -3925,10 +3942,32 @@ static void sd_revalidate_disk(struct gendisk *disk)
 
 	sdkp->first_scan = 0;
 
-	set_capacity_and_notify(disk, logical_to_sectors(sdp, sdkp->capacity));
-	sd_config_write_same(sdkp, lim);
+	/*
+	 * The WRITE SAME(10) modes can't address all of a disk with more than
+	 * 2^32 blocks, so don't show a bigger capacity until the modes have
+	 * been chosen for it.
+	 */
+	sectors = logical_to_sectors(sdp, sdkp->capacity);
+	grown = sectors > get_capacity(disk);
+	if (!grown)
+		set_capacity_and_notify(disk, sectors);
 
-	err = queue_limits_commit_update_frozen(sdkp->disk->queue, lim);
+	/*
+	 * Queued requests are sized for the old modes, so only change the
+	 * modes once the queue is frozen.
+	 */
+	memflags = blk_mq_freeze_queue(sdkp->disk->queue);
+	if (sdkp->media_present)
+		sd_config_discard(sdkp, lim, sd_discard_mode(sdkp));
+	sd_config_write_same(sdkp, lim);
+	err = queue_limits_commit_update(sdkp->disk->queue, lim);
+	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
+	if (grown) {
+		mutex_lock(&sdkp->disk->queue->limits_lock);
+		sectors = logical_to_sectors(sdp, sdkp->capacity);
+		set_capacity_and_notify(disk, sectors);
+		mutex_unlock(&sdkp->disk->queue->limits_lock);
+	}
 	if (err)
 		goto out;
 
-- 
2.56.1

