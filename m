Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980328;
	b=k30MDS5CMy8f4d8FaBljCU44qPXYEoS3U0dF936wQjKslp0ct3vItGipR/JKOgRKGuv8
	 CHRCz8v/VT+R6uPEjoOgzvpbmFk9jg864GznnnSkT68JYyOrkbijlo6lK/LcaJTJTOVSn
	 Dscv0GR6+ecqw/j78WnvoLD2MGXWD2XX22NHz9o2y7FR81WpxLxZueQs93QSCZDFIwj9F
	 kFzFbVG/1ZZh52gyc/WUep0FFTUXUP3d5lq4mdWhK9G11zSkdSZlPNIWF7mnko10Wa5y/
	 zQUalw6RIwfytDe5+GYnNO9+OFWGlHOsTB0kABfx7bUodIBiEZCTcB9VnumE7Zq0wHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=iJIZqHw5naJMpfZLUPL/M327CkYTtzK+qIjOVezg8gI=;
	b=jgyzXmDTJcA+UHnhedhVTuPeQRE0EWtw5ocvf+36AxniGOJ6W9fwV1pV+7L/U/R2xvA2
	 rZvgqtEI9lBedlDtX8Mfx3Yk5F0x+hSQNP0zUtS1NoF8LzLQgJ1aEW5mJSUNrqQ03cP1p
	 aWfLP4MyagH4SKuVlHiswU5EcHUcXlt2RP8mM95rJ/j9zXYuNszOwFllhG+NQnlER+FBw
	 INvVBh5rGFGE6tiGHDDdrruXT2Bhtjz524Xeffr/b2PwkJVmQ0dzme7e37+ko6WWk2Imz
	 0A4DW7keYdzKOc2xBeDeowMTWZw6rRGJfkv9LOymUnQfVrCW54mmATQlL1/9WT0BGVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iz7FXNNU;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70376606A331
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 19:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70376606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iz7FXNNU
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b5981c4834so17453087b3.2
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 11:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980327; x=1796585127; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iJIZqHw5naJMpfZLUPL/M327CkYTtzK+qIjOVezg8gI=;
        b=iz7FXNNU3v8RX84P4pMujV0bkEHQDdrN4LRh5KWFlTj4yftPS63/1oiPKl7vhlz6cn
         +kZOWH0bPKR80QcPQVyCY59DnrYiJlm+4Mmroa2IT9PCiDa7rBhszvRB9ogTd5LFISy7
         riHhRPpADBiG0YlYNLIwCcXuyR2E0aMONvdxs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980327; x=1796585127;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJIZqHw5naJMpfZLUPL/M327CkYTtzK+qIjOVezg8gI=;
        b=R7LckrFlRuQLhSoedq6YrtaWhTKVvzMh8k/mKnfAMwydzKE4kFc90Ah4++U4UO0DYe
         b7EFGqfyTYaU01yIoj41ANnkcXzDgXqkvrqQf+sLmdutzNd+ASeCpVhTxKq8XY7OuB8V
         GSCLVQ9sgj7cKPwFAE5BEQUADLojSnxtCdqA+bHDITv3nyUwSfpFdE0y7gm+Es5wtOzg
         mVJC7xh18eNaSU6AKeFsHs2UT76ZgROTellCwv4Xw0jP2s3j4TnOGZOqXfKS2InDHSBq
         SZwWohFMf+eVT2LXpaS/RcyU2H54XnlpkIUKr7zDayw2uCoB8o/JS8xn+9uITfb2LuYy
         8CfQ==
X-Forwarded-Encrypted: i=1; AL+hErGFWvKqbaJ0ctI+FBRfogLj+D3UwTBRyyT0HL6HYIH4CkeW1OhR2WE8tFNACJjTgCD1qCfQYUa3rXhl@vger.kernel.org
X-Gm-Message-State: APuU4Z8njn8wKv9Jj1RFAKhSswBMVVLTFO5+HwKd6XC8Fuzwi/MKsXXp
	56gdBY1HmfRrYSaEXw62CCYm1e4jyuF8suwn5vkz+P9+2a371jcj25lxdlXGhUBe7jM=
X-Gm-Gg: AZFdTZcR3txUHa2boSkZisZo2I7n+vt8VB/RTLmfbUueHRiW89yhfEwjvUY6g21Fk11
	SyHjzGHlFBSo7qpxVMJvCslxUsncXWV5A71/iCjLbgaWqfojCY4vxkVpwqvdB47giGbgI2mO3M4
	2YFOSCDwJtfau4qUFFAyVjYvuJWLGPOtdL4RcCsiEd57AiaD9GRy3xwo/ZzMTRSpOXbpvTbqzp6
	FvF5NoKTU4flbh20RfG+lhNDFzIn+vne+Ns2e2eRBEYEX9uU4/whnpb25a6VNgf8BcsarOV5+bE
	bpdWSQoSagVcLwpzT6Sv7WIGvkiwY3yNpI/T+0KXqBZOZ7kRVStnI6xtONBb+bUep8eb40YqDAO
	xvesu7JyLhXGcYhBxP1b0SVqiWIXSFxDl5tp30PHTw5sJ3YubglcfqrRUr+OHYvBDJICq7Kexfw
	BgXsadFuDU3v4wdC4N5pWxXzPdGD1E74GjHBOV7CiZo5VGrOiTZyQCkUXqVCftIKWiABK+muF1F
	9k579xEDuSe6BIGPWq9cxiPdsRD79uNH/DJpixl/462R7YEUNNHK1aDIHbVKixwUv0QYJLDsNJV
	nJUqvmNbY5oEz/Zh3T+7Qabw4tNtxCzdwb+7/RVBaeq2cZgf88FPLkwVSJxmtNgPdC7K51aIijW
	vYLHmlJZouxJup9CdCeGZAxRY7dFGMX7lsq/8X/SpCpV+vDCNrMCNlHCXyEnBY2Hr+5CFcboV/C
	ddSYQCLyrvkX3sU+4oMB9DnucJ4mYn6xidORgAWFDdVXkOCBhnHw3qESLLOnhRbWwzpDsFkXjux
	qU/7EclWsmde/7SjCKf6+Q=
X-Received: by 2002:a05:690e:191a:b0:67d:b753:f6ff with SMTP id 956f58d0204a3-67df43ce21emr15370959d50.32.1795980327427;
        Sun, 29 Nov 2026 11:25:27 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b7502sm14225230d50.20.2026.11.29.11.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:26 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:24 -0800
Message-ID: <acdcf31694b29dd80fc9f10a2509121ece0b37de.1795967558.git.chris@chrisdown.name>
In-Reply-To: <cover.1795967558.git.chris@chrisdown.name>
References: <cover.1795967558.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/5] scsi: sd: Fix data corruption in WRITE SAME(10) write
 zeroes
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

In writesame_10_unmap mode we send write zeroes as WRITE SAME(10).
If the LBA or count doesn't fit, we truncate it and can return
success without zeroing the requested range. If the LBA wraps, we
can also corrupt live data near the start of the disk.

The LBA doesn't always fit because WRITE SAME(10) only has 32 bits for
it. Given that, we should only select writesame_10_unmap when a 32-bit
LBA can address the whole disk, and we shouldn't accept it in
zeroing_mode for a bigger disk either. A bigger disk gets WRITE SAME
without UNMAP instead, which already uses the 16-byte command where it
has to.

For the count, let's cap the queue limit when sd selects this mode so
large requests can still unmap in chunks. Writing to zeroing_mode
doesn't change the write zeroes limit, so don't accept
writesame_10_unmap there if max_write_same_blocks is too big for it.

A revalidate changes the capacity and max_write_same_blocks under the
limits lock, so zeroing_mode_store() checks them under it too.

sdkp->capacity is also set to zero as soon as the medium of a removable
disk is found to be gone, while the gendisk keeps the old capacity
until the next revalidate. So, check the gendisk capacity as well.

Fixes: e4b878371b85 ("sd: implement unmapping Write Zeroes")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 13e399631fa8..26f40db3fd75 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -146,6 +146,20 @@ static void sd_large_pool_destroy(void)
 	mutex_unlock(&sd_mutex_lock);
 }
 
+/* WRITE SAME(10) only has a 32-bit LBA field. */
+static bool sd_can_use_ws10(struct scsi_disk *sdkp)
+{
+	sector_t max_blocks = (sector_t)U32_MAX + 1;
+
+	/*
+	 * A removable disk without a medium has an sdkp->capacity of zero,
+	 * but the gendisk keeps its old capacity until the next revalidate.
+	 */
+	return sdkp->capacity <= max_blocks &&
+	       get_capacity(sdkp->disk) <=
+	       logical_to_sectors(sdkp->device, max_blocks);
+}
+
 static void sd_config_wzeroes_unmap(struct scsi_disk *sdkp,
 				    struct queue_limits *lim)
 {
@@ -643,6 +657,14 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	lim = queue_limits_start_update(sdkp->disk->queue);
+	/* A revalidate can change these, so check them under the lock. */
+	if (mode == SD_ZERO_WS10_UNMAP &&
+	    (!sd_can_use_ws10(sdkp) ||
+	     sdkp->max_ws_blocks > SD_MAX_WS10_BLOCKS)) {
+		queue_limits_cancel_update(sdkp->disk->queue);
+		return -EINVAL;
+	}
+
 	sdkp->zeroing_mode = mode;
 	sd_config_wzeroes_unmap(sdkp, &lim);
 	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
@@ -1230,13 +1252,18 @@ static void sd_config_write_same(struct scsi_disk *sdkp,
 
 	if (sdkp->lbprz && sdkp->lbpws)
 		sdkp->zeroing_mode = SD_ZERO_WS16_UNMAP;
-	else if (sdkp->lbprz && sdkp->lbpws10)
+	else if (sdkp->lbprz && sdkp->lbpws10 && sd_can_use_ws10(sdkp))
 		sdkp->zeroing_mode = SD_ZERO_WS10_UNMAP;
 	else if (sdkp->max_ws_blocks)
 		sdkp->zeroing_mode = SD_ZERO_WS;
 	else
 		sdkp->zeroing_mode = SD_ZERO_WRITE;
 
+	/* Split large requests so they can still unmap. */
+	if (sdkp->zeroing_mode == SD_ZERO_WS10_UNMAP)
+		sdkp->max_ws_blocks = min(sdkp->max_ws_blocks,
+					  (u32)SD_MAX_WS10_BLOCKS);
+
 	if (sdkp->max_ws_blocks &&
 	    sdkp->physical_block_size > logical_block_size) {
 		/*
-- 
2.56.1

