Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596843;
	b=J/84Jua9ml/wJ61f1n9KVDCJYUGPrQ0SB0r/xQRn/bRxW+Y9yEAIDiwUwsB+k5LdIdVS
	 ukYUGhXG13mxeWQQVGc8lO4aaYul/jZkTCK6c/bNErE7yXp1rk6zB7oy/X3lj0HM0eeTe
	 pYhasz9kAma33d//20Jophlbh1pbletvkIHvVO92lySheg4NTGyfmb3hseRE9p49iAe9i
	 r9ofnu4ed1treOrIsY1Pv4tzbIA40hbAZ9vwT1ice16NRbYyNGpcdYSZMiExei1yCqB9i
	 1WQ5fRTF/OEdQh7kqWND+O/aKblWOiQUub8yM5p5IEdABBHvgftzm+rPG/v6c7KeZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596843;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dETswEi6vkAIDo+BMC5GbfpAq6jSUjq0Fzayo8iJQaY=;
	b=1cdqRtimRPL8QxeBQjAwkt3/SQUqpJTdy4nJuys18x1qo0OGAyxQOMZWNzSRlPaU0yRe
	 l7bbLyi30L6zd005Fm45SC7tNS112g5HAkqR5ECCr3TufC9+IYoNT5Ux8JG8t7qUnV22k
	 Yk9tSRH4CRYgjzmoylMkg3DIwoCuzNr76uNdwivFnVcOO0X/Dzjjg3K0EMJc+vEUongRX
	 NL0tAU2AE+9HuG01ZeielHe87Lrfhs0sjU4KNESq+9dMrUkX7Flsrfl2OUHmkty4gyCyO
	 HpZS/H+uZ/rzrMYiPsI3ruwXLghSuCRu3MvyYGON9BGxeOCGpJ1nyvxW4WJ7KRXwowQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn3RkNMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C504D606A685
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn3RkNMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25C9C1F000D9;
	Wed, 30 Dec 2026 02:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596843;
	bh=dETswEi6vkAIDo+BMC5GbfpAq6jSUjq0Fzayo8iJQaY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=jn3RkNMQmiEarMOWLwmx4myTlLMZRS8+Tk/rufFodYrQDilQFU2Z8qxGyxUC1D+aK
	 lkU0nkd3F/l5mBG5XTEsDxIBYZa2vJoXeAgXiyGZs4Rnkyy0iC3Wpb6/2ztJWccc4G
	 0csFxv0xRO63uC5qDGqYavnOHLdNbUVEoKJ1DqOaugHYYvzaL12KmLQmMYRWnWCgv+
	 MnRxfG+4K0zMqHOd2wJBHRIbUG1QHHiFxVRpnkocj343dhmstLEvnaD8kp77mz/SmQ
	 RD5ScPtLM5UaAjSibK4th6FWJGrsMXW+Zd1BPk8pfY+o5IhwsuTD+VbS/8ayTBI2cS
	 Klb/+rVu6XFPw==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 3/5] scsi: sd: serialize sd_revalidate_disk()
Date: Wed, 30 Dec 2026 11:13:57 +0900
Message-ID: <20261230021359.617093-4-dlemoal@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230021359.617093-1-dlemoal@kernel.org>
References: <20261230021359.617093-1-dlemoal@kernel.org>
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

Most of the work done by sd_revalidate_disk() is done after calling
queue_limits_start_update(), which serialize this work as the disk queue
limits lock is being held. However, sd_read_cpr() and
sd_zbc_revalidate_zones() are called outside of this lock, which leads to
races for the configurations of these features with the other contexts
that call sd_revalidate_disk() (e.g. sd_open(), cache_type_store(), and
user initiated rescan with sd_rescan().

Solidify sd_revalidate_disk() and avoid any potential race updating the
SCSI disk structure by introducing the revalidate_lock mutex to prevent
the concurrent execution of sd_revalidate_disk(). To avoid reading a disk
capacity without the revalidation lock held, the declaration of
old_capacity is moved to where it is actually used, under the
media_present condition.

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd.c | 15 +++++++++++----
 drivers/scsi/sd.h |  3 +++
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index d4bb5a23ead3..92826d10bc79 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -840,6 +840,7 @@ static void scsi_disk_release(struct device *dev)
 		ida_free(&sd_index_ida, sdkp->index);
 	put_device(&sdkp->device->sdev_gendev);
 	free_opal_dev(sdkp->opal_dev);
+	mutex_destroy(&sdkp->revalidate_lock);
 
 	kfree(sdkp);
 }
@@ -3847,12 +3848,13 @@ static void sd_revalidate_disk(struct gendisk *disk)
 {
 	struct scsi_disk *sdkp = scsi_disk(disk);
 	struct scsi_device *sdp = sdkp->device;
-	sector_t old_capacity = sdkp->capacity;
 	struct queue_limits *lim = NULL;
 	unsigned char *buffer = NULL;
 	unsigned int dev_max;
 	int err;
 
+	mutex_lock(&sdkp->revalidate_lock);
+
 	SCSI_LOG_HLQUEUE(3, sd_printk(KERN_INFO, sdkp,
 				      "sd_revalidate_disk\n"));
 
@@ -3861,11 +3863,11 @@ static void sd_revalidate_disk(struct gendisk *disk)
 	 * of the other niceties.
 	 */
 	if (!scsi_device_online(sdp))
-		return;
+		goto out;
 
 	lim = kmalloc_obj(*lim);
 	if (!lim)
-		return;
+		goto out;
 
 	buffer = kmalloc(SD_BUF_SIZE, GFP_KERNEL);
 	if (!buffer)
@@ -3880,6 +3882,8 @@ static void sd_revalidate_disk(struct gendisk *disk)
 	 * react badly if we do.
 	 */
 	if (sdkp->media_present) {
+		sector_t old_capacity = sdkp->capacity;
+
 		sd_read_capacity(sdkp, lim, buffer);
 		/*
 		 * Some USB/UAS devices return generic values for mode pages
@@ -3972,9 +3976,9 @@ static void sd_revalidate_disk(struct gendisk *disk)
 		set_capacity_and_notify(disk, 0);
 
  out:
+	mutex_unlock(&sdkp->revalidate_lock);
 	kfree(buffer);
 	kfree(lim);
-
 }
 
 /**
@@ -4582,6 +4586,8 @@ static int sd_probe(struct scsi_device *sdp)
 	if (!sdkp)
 		goto out;
 
+	mutex_init(&sdkp->revalidate_lock);
+
 	gd = blk_mq_alloc_disk_for_queue(sdp->request_queue,
 					 &sd_bio_compl_lkclass);
 	if (!gd)
@@ -4725,6 +4731,7 @@ static int sd_probe(struct scsi_device *sdp)
  out_put:
 	put_disk(gd);
  out_free:
+	mutex_destroy(&sdkp->revalidate_lock);
 	kfree(sdkp);
  out:
 	scsi_autopm_put_device(sdp);
diff --git a/drivers/scsi/sd.h b/drivers/scsi/sd.h
index 1b323a0e36b4..132a2a961fa1 100644
--- a/drivers/scsi/sd.h
+++ b/drivers/scsi/sd.h
@@ -94,6 +94,9 @@ struct scsi_disk {
 	struct device	disk_dev;
 	struct gendisk	*disk;
 	struct opal_dev *opal_dev;
+
+	struct mutex	revalidate_lock;
+
 #ifdef CONFIG_BLK_DEV_ZONED
 	/* Updated during revalidation before the gendisk capacity is known. */
 	struct zoned_disk_info	early_zone_info;
-- 
2.98.0

