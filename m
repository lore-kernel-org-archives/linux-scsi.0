Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439772;
	b=GqDJKpC/ktF5L0+jx8mU/Y9IMvMNwnRXvFE7SmaOm2SlHggV+uOgC8yJpaNe3Hn6ErJY
	 O2u68Sjw2NGewcpFCeS1mOWoDjWe6DnVim3BDQJ0au28gIVBryD2rPJhSCyynNDxn7j8I
	 IE2ON1Kh+gyLYrmcVZgh6vVV870dt0CV+L1Ed44RQszsY59ssOaWroqak5d6a7rzJ/xmt
	 vYaffo+OM6L4Ud97BniPbN2Rjoqrr1j0FlKzvAgbnjRKCco6TD1UVQq1gLA/gKPHAVhK3
	 UhjskZf5KX0eqC2S5WunlfAFL7AZ2sKHIQjpd8SSc43YidqhRa/V4NX3dbZQzABd1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439772;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=btPJNCUY6iCUf2YwhYZ7Bb1drOtZmXxjtEeMQZTgQHo=;
	b=AnS5yDDq0hqahktfspRNlO5iK9pU+ULYUwuwwPal0zomN4IP3nBJxcSXXkL1pbJNfTqE
	 n/jMaH0B7n6+qd/gnM0icShGZCICpQJ1oM3ReAvo/wtQCqWq16c1k+BYI4WUaBtAPSkHa
	 HwUXTAVC2ovlc3NaHUPb1cOYb3xC95xo+aC7L1y7nx/FXzPy3FJQobuFmXlC/CpaeP5Wn
	 gm+CEd2FPAjZqXAiMWxSP7spgL1Oc1c0DtdYnFEiARQTCrrAlKKJ9Tz8flMIzey0qTeZx
	 E/vyMFvpSVz0/jULPSil9zFRNvDTaTjuOXK+XU7rt66CmQ4ssP6N4RFiwMi6911YjBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0bR3dQk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C5D606A684
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 06:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0bR3dQk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB901F000DA;
	Mon, 28 Dec 2026 06:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439772;
	bh=btPJNCUY6iCUf2YwhYZ7Bb1drOtZmXxjtEeMQZTgQHo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=W0bR3dQksglQ0Ptk9oua7VkT8QvEjX0r/xemNhlG4NaEw/aA86lPq584hjz086FAJ
	 3XP01AijnCnBzdPdk1Y1bECy8vGahiyRv7TxYdGxxWAJt1AUbmbfpyAPzy0xGonNkA
	 47ftrd9IJxpGtm0/75cpFWzQxuDG9mnz8eX44TGPSuxieaLmXYbV8PiPOhpAdTzgyc
	 hAHdmWYYGMGdkOh/qgxXYyvsy6qcHJkys3WsWJwv/FjIzNrHpjtHZAVUulx5tbGUso
	 UKW10Pl6rD1qxBX+Tz3asRHe59WENcx2g4N8+UXJKirECQzpZa3tW9YXXRqHMtn5Or
	 QvFYvqenaXHsA==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 1/2] scsi: sd_zbc: always revalidate zones if depop support changes
Date: Mon, 28 Dec 2026 15:36:07 +0900
Message-ID: <20261228063608.168096-2-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228063608.168096-1-dlemoal@kernel.org>
References: <20261228063608.168096-1-dlemoal@kernel.org>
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
index 8a32e5f771d8..773a2bf97597 100644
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
@@ -156,9 +163,6 @@ struct scsi_disk {
 	unsigned	ignore_medium_access_errors : 1;
 	unsigned	rscs : 1; /* reduced stream control support */
 	unsigned	use_atomic_write_boundary : 1;
-	unsigned	depop_report_supported : 1;
-	unsigned	depop_modify_zones_supported : 1;
-	unsigned	depop_restore_supported : 1;
 };
 #define to_scsi_disk(obj) container_of(obj, struct scsi_disk, disk_dev)
 
diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
index fd0ed65d8014..32b0d1bee260 100644
--- a/drivers/scsi/sd_zbc.c
+++ b/drivers/scsi/sd_zbc.c
@@ -534,23 +534,22 @@ static int sd_zbc_check_capacity(struct scsi_disk *sdkp, unsigned char *buf,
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
@@ -561,9 +560,9 @@ static void sd_zbc_print_zones(struct scsi_disk *sdkp)
 	if (sdkp->device->type != TYPE_ZBC || !sdkp->capacity)
 		return;
 
-	if (sdkp->depop_modify_zones_supported)
+	if (sdkp->zone_info.depop_modify_zones_supported)
 		sd_printk(KERN_NOTICE, sdkp, "Depop modify zones supported\n");
-	if (sdkp->depop_restore_supported)
+	if (sdkp->zone_info.depop_restore_supported)
 		sd_printk(KERN_NOTICE, sdkp, "Depop restoration supported\n");
 
 	if (sdkp->capacity & (sdkp->zone_info.zone_blocks - 1))
@@ -794,7 +793,7 @@ static int sd_zbc_report_storage_elements(struct gendisk *disk,
 	struct sd_zbc_se_report rep;
 	int ret;
 
-	if (!sdkp->depop_report_supported)
+	if (!sdkp->zone_info.depop_report_supported)
 		return -EOPNOTSUPP;
 
 	ret = sd_zbc_alloc_se_report(elements, *nr_elements, false, &rep);
@@ -919,7 +918,7 @@ static int sd_zbc_remove_storage_element(struct gendisk *disk,
 	struct sd_zbc_se_report rep;
 	int ret;
 
-	if (!sdkp->depop_modify_zones_supported)
+	if (!sdkp->zone_info.depop_modify_zones_supported)
 		return -EOPNOTSUPP;
 
 	/*
@@ -1008,7 +1007,7 @@ static int sd_zbc_restore_storage_elements(struct gendisk *disk)
 	struct sd_zbc_se_report rep;
 	int ret;
 
-	if (!sdkp->depop_restore_supported)
+	if (!sdkp->zone_info.depop_restore_supported)
 		return -EOPNOTSUPP;
 
 	/*
@@ -1042,6 +1041,47 @@ const struct blk_se_ops sd_zbc_se_ops = {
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
@@ -1050,38 +1090,22 @@ const struct blk_se_ops sd_zbc_se_ops = {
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
2.56.1

