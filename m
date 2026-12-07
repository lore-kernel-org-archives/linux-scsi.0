Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610091;
	b=isL/8NRVJQgBYE0u7NId7Rm7QhEUa/LfdozCnrSMo5DOVyAqcSC6lp5Hph4glntMK+g0
	 x3sxsU0CUM+VcwWO0g3XG2MYakKUNoKHoA+OyrLkKklKFh5mJBmS2jhi35PXWzcevDtEH
	 mrD6tqrhfuAa7ogVvd87YqkC65+oI8YwcTxfBoQOTChQLcTJekJHc0JRJnMilzae5G1HM
	 e+HwxB/LXeBqZuP+LPZv6R3r6hPqly6D1aN6PxwsZJA+a2V22tGxZlO4+Q50efdvNRs7E
	 LAFpKsdmcRTEA6jq0SO4Cw8HMPVb0gMO8Gf+R15PNGJjxhMzUdHqckMalEso1Z5H/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2k9QbXNcAg0Eq587KUde/T3FUw1/R9m9HoOvFmwkKP8=;
	b=Nrz9xiOPX3qZAdFqb1LAirYGgEide6P5+Ahcj/rUuDA7q1EU8JJ5Pyg8C/6Jnh8xyTYq
	 6AVL/ruT0C/dOeTNdooAFpovJZ2SJ3sslOn0kPQvOtVPJw9W5/0K0zJ45FByetMtkZD1/
	 Swu+Zhj82TuHpXRKpEIlmyro/+hTd93FYP3yjfPVzojxXNQL0fzqXHqqirtn26sdr1zf+
	 qJjvDZR3HBYH2K68ah7AA1+f/PT+UuWIZUqluHmOX484rGPRDm26oYklsM9Jcu3j4EjBf
	 3+LMMky6fVyiOBjM0KXq9hEX6DatIHpPl7ja23RchtST3uljx3iiWYAogOos/+Zy1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KnrouWpN;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19ED5606A33E
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19ED5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KnrouWpN
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d5e645d1so14549577b3.1
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 18:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610090; x=1797214890; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2k9QbXNcAg0Eq587KUde/T3FUw1/R9m9HoOvFmwkKP8=;
        b=KnrouWpN8s8wbL11KrUADGPa2EjRLaIAKlk/72N4OMyuTCOnYN/7DJnQvUwia1mUix
         lOlvtYsluEcAVpTYIvSkl5O6juMCUTrOQwoZl7HZmTqo+PnRR0swF4reV8mxQPwEN30Z
         TsQb/E/01Snr5oVAeNhtISGJAK7bYaEx0QzQc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610090; x=1797214890;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k9QbXNcAg0Eq587KUde/T3FUw1/R9m9HoOvFmwkKP8=;
        b=AnWbF7HstjwTNOEsU4hPrFjQy0A7BJCcwpke46tVKr1P3q1m/k8PBGHTT4izPeryfw
         JEeJUIzGES85G6gsRwI2gaJh0hx8EYUBIrDCoa1EhwQux+4SuRGFbMNfNnx46PQBzr94
         pPd2eSEDw6YVvAWXyNN9FMv0cFQIoQ/wAic5vjqVM4xt7jMtNRc01vgG0PXjXYExK6Ma
         uLhjr2RH6E56ydsxU8yEqqf2uuXCE3Tk3RQGk8p3aGzWupK8Wze2V/3L/NSkwbTXutJB
         xrDPGR6+1IWCWUkkHQrRPpe/J7tPqEGRpwsq/jKVNf7x68mAlcb8u9ShEZ1bjNvBvFvk
         8Dzw==
X-Forwarded-Encrypted: i=1; AL+hErFNMIFJsxligN60ARAv2cBR01385kwgP0/FRW0+RjAwDbGekJzdXQmkAYib6G5YvMPkobaV/fTShQeC@vger.kernel.org
X-Gm-Message-State: AB4q+uE7rKxiQqGODWSh0cecv987/LQ4gQmA4gJzuxE+IIxhIvMfNUPK
	RIujX4uyRgSSsQWipr04xd/WktSBiklfjL5el38CafPuzq/VBkzgkgwjPQOM2hnMOCU=
X-Gm-Gg: AZFdTZfx38E6YzCIeVPhzVqaypOuxNrb3NSo5B+Pa2CRmWspzVZSlVtP6+08MK0+jYb
	PiLRT0mJoiwRLUvfQkksBTMnpfGc6JiZ4NN+88I9KpMqr9th7VpU/ct8Otb/eOSDTYnCAPH54ip
	41AoXTpRqZGu/Y/h0aRhn/iptgE2DzNIIpQAym+aIidWTf44Q5uaYQr31I4hvgOoLYjBkIhENAy
	a3Zh2SCUuWOZDpsN1FVax9nmAN8Mu/ots9XzDfhN17rzSgKSH67YuJNxKdnwTyXkPjy2IoEpZVr
	Wi3Jb7BcIIF+HwWfsdXdR9GDMN3HjBv1WdFY2OmCQ9GuHXVMn+oTiMajJbvCRan0XOJg1JQew3a
	XnZ5eYfTytxk/lfNKM4lsQq59D444Ia4b075W/hu0u1g90vHCio8jajqul3mTyUzlKl33VrwceI
	WOSfyw9PTGLF1k95RDH9E8KwAFksRMVVMEd/0QJJmmncO2SIR/rltI8c92NFok33a/EaHOCdOC4
	HenHeVfsT8pm4qFJrygy0Z17wr02KSRLfzLDAoMnLaf4nHeSGJPtGjAmP4KZrzapsv50bvuTEF9
	jqYTwJ09g27Icj8+Loe0hrSQ9Rs7V6vkXkPB5E0Slw7RmHsWYJgtG3kk791CUlvd5rff3HP/X4t
	0VS9GcJHJw5cEjuskWB92w7zFaOiOGR1uGqFnQT64ACgN9A5C4YorS0fRM/e3uxuPENjNTnzri6
	SIQT2xEPLSaDbh1aNmp6mbjAhkUZVfk7NlwAfSzjGPSdgZQDzachtKK1fEXWsPg90ZomdUXrKt5
	pXpoWLGzF6nRK+0mz3HRuw=
X-Received: by 2002:a05:690c:692:b0:8b4:cb03:c8bd with SMTP id 00721157ae682-8b660df123fmr35023817b3.68.1796610090226;
        Sun, 06 Dec 2026 18:21:30 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d59e7esm39964527b3.19.2026.12.06.18.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:28 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:25 -0800
Message-ID: <bf0b160bf12518df4fe4d4f931341155e317259f.1796609223.git.chris@chrisdown.name>
In-Reply-To: <cover.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors after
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

sd_config_write_same() sets max_hw_wzeroes_unmap_sectors for the unmap
zeroing modes, but nothing clears it when the mode changes to one that
doesn't unmap, and zeroing_mode_store() doesn't update it at all. The
queue then keeps reporting unmapping write zeroes that won't happen.

blk_validate_limits() also requires max_hw_wzeroes_unmap_sectors to be
either zero or equal to max_write_zeroes_sectors, so a stale value makes
it reject any update that changes the write zeroes limit. This can
already happen from sysfs. On a disk in one of the unmap modes, writing
"write" to zeroing_mode and then 0 to max_write_same_blocks makes that
store fail with -EINVAL, and so does the limits update in each
revalidate after it. The next patch makes the zeroing mode depend on the
capacity, so a resize can hit this too.

Clear the limit when the mode doesn't unmap, and set it from the new
mode in zeroing_mode_store().

Fixes: 6dffe079fe36 ("scsi: sd: set max_hw_wzeroes_unmap_sectors if device supports SD_ZERO_*_UNMAP")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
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

