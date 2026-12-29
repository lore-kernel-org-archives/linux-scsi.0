Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521426;
	b=QTjOSakRP/KO7F4nZO1zWLSV3D+qWHwpzKexNRL21mpEuYOQdlQzGCLpv6ZxncpPKHTm
	 7mT9mSBt8pJ9TYxS8VhOCb0kYuPiW6LbpZS8RZmrVSRtCHWuhlRScV2AET0oukF5rufOe
	 X183caXdHGst7AH6NptA8nyCpHhIRw8oh8dFJ6ABhFvDedPfOCfI/uJaWWZT8Ypl924Y/
	 wcWBKRjbJZ0P6u1Wyy4cRuIwYYglp0ISwGAW+jgGxLxMMMTMxfn4+9Ca3HXhlRqnGWd79
	 puj6Q7l9AwBXxV4IUNOL0peWrGlOHhDq126eX7nbHrKtAITBODQ2JzvzszxOmIBNiww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521426;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wOm3NszUwB1pbSeTW5sgjEx4YBghhBCU6l6ml/X4ivc=;
	b=xeAbAa+kw7b42QHvC3Pij3NGitkl6BaLiZrVWURJmnZbp9vVEwVDmig+9+s/Yc7Kaw0E
	 CVCqdzcKU/e3TeffbFywCvI3KxlrHLpaXI3JarvbnEv2VwhNR2V5K1JJHfYw3PVse59qN
	 sS6a3cn0O3WRme/YeoKtVet8HbkP9lh4rokYir3k+IwbT5mrQ/QtEm1H9K0WjrBpPk2Av
	 SpL6hgF8iAi/dIvVdwtL4/RVkKlxVXCIbJlcZLZf5QkeFxWEPklWOIiQRLbwAzOj+UYze
	 HgCzk3N7FNPfBeoN/bp4ptUC3a3WL8aX5fDw6hhhx4Brlu0qy4nf6cIH6A/vklUT9sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pdf0gwPR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA46D606A68A
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pdf0gwPR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6915B1F000DB;
	Tue, 29 Dec 2026 05:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521426;
	bh=wOm3NszUwB1pbSeTW5sgjEx4YBghhBCU6l6ml/X4ivc=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Pdf0gwPR3Mj1bumYl2zAteF/vJpJzRn2yuin74MR0arm95aqymZZs9te3Qv0Yovp8
	 EdgAezs5Ffot1ZFN8J0Qx63cxewozNWhvOd0+SNzhKdhD/VJYqP0FiZEUC78K3OV6A
	 5ZMu7/86HNIhH6oKcibsaPsADRlxrf4/Dhm++1Vy7Do/ibnWCfm8OvYCjpBUa1peEH
	 /vHvgSdyPNO8pfyxOIGb6fS3y3Wh9p4LEWZXaPOH7xpxoyQiVGcXtkG0WWE1LckDd1
	 8F+JwkO8ujLlwW/SGeFVX8/YvSlBKn1QG6+w45VW5xAr0pTQ24qUJoOP4Yb2r9y0hz
	 kEjsMm3HY2JJg==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 3/5] scsi: sd: serialize sd_revalidate_disk()
Date: Tue, 29 Dec 2026 14:17:00 +0900
Message-ID: <20261229051702.297405-4-dlemoal@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229051702.297405-1-dlemoal@kernel.org>
References: <20261229051702.297405-1-dlemoal@kernel.org>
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
the concurrent execution of sd_revalidate_disk().

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd.c | 11 ++++++++---
 drivers/scsi/sd.h |  3 +++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 83a0e091c043..061c094a43ae 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -837,6 +837,7 @@ static void scsi_disk_release(struct device *dev)
 		ida_free(&sd_index_ida, sdkp->index);
 	put_device(&sdkp->device->sdev_gendev);
 	free_opal_dev(sdkp->opal_dev);
+	mutex_destroy(&sdkp->revalidate_lock);
 
 	kfree(sdkp);
 }
@@ -3850,6 +3851,8 @@ static void sd_revalidate_disk(struct gendisk *disk)
 	unsigned int dev_max;
 	int err;
 
+	mutex_lock(&sdkp->revalidate_lock);
+
 	SCSI_LOG_HLQUEUE(3, sd_printk(KERN_INFO, sdkp,
 				      "sd_revalidate_disk\n"));
 
@@ -3858,11 +3861,11 @@ static void sd_revalidate_disk(struct gendisk *disk)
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
@@ -3969,9 +3972,9 @@ static void sd_revalidate_disk(struct gendisk *disk)
 		set_capacity_and_notify(disk, 0);
 
  out:
+	mutex_unlock(&sdkp->revalidate_lock);
 	kfree(buffer);
 	kfree(lim);
-
 }
 
 /**
@@ -4579,6 +4582,8 @@ static int sd_probe(struct scsi_device *sdp)
 	if (!sdkp)
 		goto out;
 
+	mutex_init(&sdkp->revalidate_lock);
+
 	gd = blk_mq_alloc_disk_for_queue(sdp->request_queue,
 					 &sd_bio_compl_lkclass);
 	if (!gd)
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

