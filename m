Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521427;
	b=j0H6yM+4CUDDBPbsObEa22FezKWIEoTxjIU+VpnDbRyu7CQI4DxBeKwqSqKSkwt99saq
	 KnsBhjfn/UJ8LmxC/DLvzH0js+y3j+/IGixuBwq28xFCZvWGcuoG5dYhNAV89QeiLArmy
	 kmFOSl5kKsmAXRLGPZLe9XlCBFtjQrL2sdx0rh7KEfnMarz7W0QX/KCQkUM1IZA0xcF3n
	 EUHrvWxt7Mep7tt0vgO0Su5jZClRXXtbjOY+GIG0qn7QC8Kb3tcACTq0xObVn5vC4zBzg
	 nAHsLIMizV0ohzf4FZHytsIveARKLDdAngy+BsaKdiodLGGYcvMm8fsgJ2QFIiGcnjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521427;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nTjBytYYcqImkhYaT8Khz85/uHnoK10/tqYNYb0u0pI=;
	b=FhalXnmy+18Jdsblty/7z1B+CskeyEi69/wscFIcS6YThwN0SEP+IUut5N7EEjNIUJDR
	 8C84hP8Rv6IR25e68VGfayLqrig2k+iu85ilJW3Dd7SCZg0l0c3jNDU918EzPB1iSzcnJ
	 4QH9bn1tJbdlbIPi7Tvuqf1WLppJ28ylCPqQTIHuyGOH5WEY9+UUu7O1qxWwGMimf4yB8
	 HOMhfg0mnFGsXYHMPMJWGSak7wCol1mT65XgHt+ePNpQoBjKvFMBgcBmqD3tHYGGMuxTr
	 fcIJlQUEbjCNgB/zeweUkUpdrJMZkn4GF4YhYxaGUbUwFJaRSdO4LUObKlTZL5jcEmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEMj4wkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4366606A682
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEMj4wkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109631F000DB;
	Tue, 29 Dec 2026 05:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521427;
	bh=nTjBytYYcqImkhYaT8Khz85/uHnoK10/tqYNYb0u0pI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=LEMj4wkT2EOf6tPl/Jp5NBHJJfWWOEH3L3RKT/5TiaG7c8qnOksefVInt/EfMH5el
	 vfA0MUMIMlRyeVwYm9Ucz3RLY1n7Kn0u8kyBd3AwP00QZXfja0ojBw2qgQP0ZEnIzo
	 0C3tpukzhC8TTFZTtO4CYybZkLlc5chwbgFhjR7xnDqvxytAB/vkJ+/TNpucyHQ55O
	 NzAuBEGzgEfPSjyyAMkqPv9MpbpcBHfoXJt2sYJED0BYl/fBkzzYxREcyCq35d9OUB
	 1uPy51OHIChTp4OPtFNt8Fz6a4MFggMhGfWzWf62VqrSTS1XgEwqnrin8FllMgluXi
	 VAzrfLCom12Tg==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 4/5] scsi: sd_zbc: always revalidate zones if depop support changes
Date: Tue, 29 Dec 2026 14:17:01 +0900
Message-ID: <20261229051702.297405-5-dlemoal@kernel.org>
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

Currently, blk_revalidate_disk_zones() is called only if a geometry
change of an SMR disk is detected or if the remove and modify zones
command is supported. Extend this to also include changes to the support
for storage element management to catch drive configuration runtime
changes, e.g. due to a firmware update.

To do this, move the depop support flags from struct scsi_disk to struct
zoned_disk_info so that changes to the feature support can be detected.
Refactor sd_zbc_revalidate_zones() using the new helper
sd_zbc_need_revalidate_zones() to test for the existing zone geometry
changes, adding also storage element management support changes.

With this change, the block layer also gets the chance to update its own
view of the storage element management support to keep in sync with the
device support.

Fixes: 6f0c721cda6c ("scsi: sd_zbc: always revalidate zones for disks supporting head depopulation")
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd.h     | 10 +++--
 drivers/scsi/sd_zbc.c | 90 +++++++++++++++++++++++++++----------------
 2 files changed, 64 insertions(+), 36 deletions(-)

diff --git a/drivers/scsi/sd.h b/drivers/scsi/sd.h
index 132a2a961fa1..b6e776836403 100644
--- a/drivers/scsi/sd.h
+++ b/drivers/scsi/sd.h
@@ -71,6 +71,10 @@ enum {
  * struct zoned_disk_info - Specific properties of a ZBC SCSI device.
  * @nr_zones: number of zones.
  * @zone_blocks: number of logical blocks per zone.
+ * @depop_report_supported: true if device supports storage element report.
+ * @depop_modify_zones_supported: true if device supports remove storage element
+ *				  and modify zones command.
+ * @depop_restore_supported: true if device supports storage element restoration.
  *
  * This data structure holds the ZBC SCSI device properties that are retrieved
  * twice: a first time before the gendisk capacity is known and a second time
@@ -79,6 +83,9 @@ enum {
 struct zoned_disk_info {
 	u32		nr_zones;
 	u32		zone_blocks;
+	bool		depop_report_supported;
+	bool		depop_modify_zones_supported;
+	bool		depop_restore_supported;
 };
 
 struct scsi_disk {
@@ -162,9 +169,6 @@ struct scsi_disk {
 	unsigned	ignore_medium_access_errors : 1;
 	unsigned	rscs : 1; /* reduced stream control support */
 	unsigned	use_atomic_write_boundary : 1;
-	unsigned	depop_report_supported : 1;
-	unsigned	depop_modify_zones_supported : 1;
-	unsigned	depop_restore_supported : 1;
 };
 #define to_scsi_disk(obj) container_of(obj, struct scsi_disk, disk_dev)
 
diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
index 42897cf4ffdb..a06b8708aceb 100644
--- a/drivers/scsi/sd_zbc.c
+++ b/drivers/scsi/sd_zbc.c
@@ -531,23 +531,22 @@ static int sd_zbc_check_capacity(struct scsi_disk *sdkp, unsigned char *buf,
 static void sd_zbc_check_depop_supported(struct scsi_disk *sdkp,
 					 unsigned char *buf)
 {
-	/* Mandate support for reporting storage elements health. */
-	sdkp->depop_report_supported =
+	sdkp->early_zone_info.depop_report_supported =
 		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
 				   SERVICE_ACTION_IN_16,
 				   SAI_GET_PHYSICAL_ELEMENT_STATUS) == 1;
-	if (!sdkp->depop_report_supported) {
-		sdkp->depop_modify_zones_supported = false;
-		sdkp->depop_restore_supported = false;
+	if (!sdkp->early_zone_info.depop_report_supported) {
+		sdkp->early_zone_info.depop_modify_zones_supported = false;
+		sdkp->early_zone_info.depop_restore_supported = false;
 		return;
 	}
 
-	sdkp->depop_modify_zones_supported =
+	sdkp->early_zone_info.depop_modify_zones_supported =
 		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
 				   SERVICE_ACTION_IN_16,
 				   SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES) == 1;
 
-	sdkp->depop_restore_supported =
+	sdkp->early_zone_info.depop_restore_supported =
 		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
 				   SERVICE_ACTION_IN_16,
 				   SAI_RESTORE_ELEMENTS_AND_REBUILD) == 1;
@@ -558,9 +557,9 @@ static void sd_zbc_print_zones(struct scsi_disk *sdkp)
 	if (sdkp->device->type != TYPE_ZBC || !sdkp->capacity)
 		return;
 
-	if (sdkp->depop_modify_zones_supported)
+	if (sdkp->zone_info.depop_modify_zones_supported)
 		sd_printk(KERN_NOTICE, sdkp, "Depop modify zones supported\n");
-	if (sdkp->depop_restore_supported)
+	if (sdkp->zone_info.depop_restore_supported)
 		sd_printk(KERN_NOTICE, sdkp, "Depop restoration supported\n");
 
 	if (sdkp->capacity & (sdkp->zone_info.zone_blocks - 1))
@@ -791,7 +790,7 @@ static int sd_zbc_report_storage_elements(struct gendisk *disk,
 	struct sd_zbc_se_report rep;
 	int ret;
 
-	if (!sdkp->depop_report_supported)
+	if (!sdkp->zone_info.depop_report_supported)
 		return -EOPNOTSUPP;
 
 	ret = sd_zbc_alloc_se_report(elements, *nr_elements, false, &rep);
@@ -916,7 +915,7 @@ static int sd_zbc_remove_storage_element(struct gendisk *disk,
 	struct sd_zbc_se_report rep;
 	int ret;
 
-	if (!sdkp->depop_modify_zones_supported)
+	if (!sdkp->zone_info.depop_modify_zones_supported)
 		return -EOPNOTSUPP;
 
 	/*
@@ -1005,7 +1004,7 @@ static int sd_zbc_restore_storage_elements(struct gendisk *disk)
 	struct sd_zbc_se_report rep;
 	int ret;
 
-	if (!sdkp->depop_restore_supported)
+	if (!sdkp->zone_info.depop_restore_supported)
 		return -EOPNOTSUPP;
 
 	/*
@@ -1039,6 +1038,47 @@ const struct blk_se_ops sd_zbc_se_ops = {
 	.restore_elements	= sd_zbc_restore_storage_elements,
 };
 
+static bool sd_zbc_need_revalidate_zones(struct scsi_disk *sdkp,
+					 bool *geometry_change)
+{
+	struct gendisk *disk = sdkp->disk;
+
+	/*
+	 * If the zone size or number of zones has changed, revalidate.
+	 */
+	if (sdkp->zone_info.zone_blocks != sdkp->early_zone_info.zone_blocks ||
+	    sdkp->zone_info.nr_zones != sdkp->early_zone_info.nr_zones ||
+	    disk->nr_zones != sdkp->early_zone_info.nr_zones) {
+		*geometry_change = true;
+		return true;
+	}
+
+	/*
+	 * If there was a change in the depop feature support, revalidate so
+	 * that the block layer can adjust the support exposure.
+	 */
+	if (sdkp->zone_info.depop_report_supported !=
+	    sdkp->early_zone_info.depop_report_supported ||
+	    sdkp->zone_info.depop_modify_zones_supported !=
+	    sdkp->early_zone_info.depop_modify_zones_supported ||
+	    sdkp->zone_info.depop_restore_supported !=
+	    sdkp->early_zone_info.depop_restore_supported)
+		return true;
+
+	/*
+	 * If remove and modify zones is supported, always revalidate the zones
+	 * to catch changes in the zone conditions.
+	 */
+	if (sdkp->early_zone_info.depop_modify_zones_supported)
+		return true;
+
+	/*
+	 * Nothing of interest change, so skip the rather slow call to
+	 * blk_revalidate_disk_zones().
+	 */
+	return false;
+}
+
 /*
  * Call blk_revalidate_disk_zones() if any of the zoned disk properties have
  * changed that make it necessary to call that function. Called by
@@ -1047,38 +1087,22 @@ const struct blk_se_ops sd_zbc_se_ops = {
 int sd_zbc_revalidate_zones(struct scsi_disk *sdkp)
 {
 	struct gendisk *disk = sdkp->disk;
-	struct request_queue *q = disk->queue;
-	u32 zone_blocks = sdkp->early_zone_info.zone_blocks;
-	unsigned int nr_zones = sdkp->early_zone_info.nr_zones;
 	unsigned int flags;
-	bool print_zones;
+	bool print_zones = false;
 	int ret;
 
 	/*
 	 * There is nothing to do for regular disks, including host-aware disks
 	 * that have partitions.
 	 */
-	if (!blk_queue_is_zoned(q))
+	if (!blk_queue_is_zoned(disk->queue))
 		return 0;
 
-	/*
-	 * If the zone size and number of zones has not changed, and the disk
-	 * does not support depopulating heads, skip the rather slow call to
-	 * blk_revalidate_disk_zones().
-	 */
-	if (sdkp->zone_info.zone_blocks == zone_blocks &&
-	    sdkp->zone_info.nr_zones == nr_zones &&
-	    disk->nr_zones == nr_zones &&
-	    !sdkp->depop_modify_zones_supported)
+	if (!sd_zbc_need_revalidate_zones(sdkp, &print_zones))
 		return 0;
 
-	print_zones =
-		sdkp->zone_info.zone_blocks != zone_blocks ||
-		sdkp->zone_info.nr_zones != nr_zones ||
-		disk->nr_zones != nr_zones;
-
-	sdkp->zone_info.zone_blocks = zone_blocks;
-	sdkp->zone_info.nr_zones = nr_zones;
+	memcpy(&sdkp->zone_info, &sdkp->early_zone_info,
+	       sizeof(sdkp->zone_info));
 
 	flags = memalloc_noio_save();
 	ret = blk_revalidate_disk_zones(disk);
-- 
2.98.0

