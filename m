Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521428;
	b=S4t/Vb3fjhtkJ91heY6DN/C9Y6dKEWWi1OQY2yjBCVHdLC1bU9JQNoPP6PZaqhrnG2Wv
	 tSPzCjW9PqjBHxajZw1PcvmCtkIzRWlXY2XqZMhZ2EOdac+AWodUjRq4GlAaGVEh/tSyj
	 CMg+wl3vSmbnaPrROeNvJw2ai/qaeyey0zXSnx3eMpFuESFTaKxGbXKeOpH3mWf1nPhmW
	 dn+aH27BS1FO7ZMPcUXigc2Qph/EsGkAudEM2KSqryjv+7h0B8eBaMN7bhNmTVMW7Vecv
	 h3FUm+yonf0VRTyzyHnkMgMt+pPLoNNLU3ApI6EHv6jav8bxPQob87oq1NoxDWWoU8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521428;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yptNM4DnIz7CTnBaDEhxVS8EueggpAqvBFm9LBHsaHQ=;
	b=c6iAyROeuFwXzfuVCdwWo2R8X2BoxEWGoUuk91gu9yQoqjZ12lnarJVO+NW4pDj3fXzS
	 Jqsc5QeLe7DoGb8qo7t09U1FBkL4mFUcFuAkeG6iWE2b+sDQGOvIPwvyyK14DGqQsrw+4
	 wmZfXwpTAumNq4g2KjCdaHpa6diO7NCr7BGuGuaHGCjlpXH/BLH170vt/Rb8hfqZVf2DI
	 FJVdtQfs8mblU1jgBlDHouAVN4HiZPMBEtcRYopqJYIBLKCBRQct+7jqhBdtJ/05/U6b6
	 COD7UP8gWCa9xwC/mgU07HbLeutGU9GkjcaNl5M3W4gy1/B+YO6x7JFChELmp1YsENA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUxDIFTj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249BB606A330
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUxDIFTj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE7D01F000D9;
	Tue, 29 Dec 2026 05:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521428;
	bh=yptNM4DnIz7CTnBaDEhxVS8EueggpAqvBFm9LBHsaHQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=hUxDIFTjmZQe86o56WCWISki5l6JuEiuGW934P5++uDTuX8HRC5px26Wv0MoBerr8
	 MyBLdfDuLolGor4A15ILx76TMjevJ6Jy3k8bcD4hDkL1WrOBt3vWRavyqjRMIvZ+fb
	 mj9JfEkTPFqy9AMSQ5Vn9hNIohy/Pg7Ip/G/yP5FnvS9r4i8yDipPNNQQA/yehhnLt
	 T7KHTN1AWfoI32W7AmlxpivvAS3LCJaigKDN9/gTycOJS5cuJrbfmM1yaFvQvHIegD
	 3iYqKnj3jBKeeGM2Z7kwPJh8lAJwridgath3yMB6yx01uzHyddivyTJXXhuJoxHUsx
	 OTAgspXNyEEKA==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 5/5] scsi: sd_zbc: ignore depop feature if modify zones is not supported
Date: Tue, 29 Dec 2026 14:17:02 +0900
Message-ID: <20261229051702.297405-6-dlemoal@kernel.org>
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

Supporting reporting storage elements status without the ability to remove
and modify the zones served by a defective element is not useful as the
user cannot act on defective elements through the kernel API. So mandate
support for both reporting and removing storage elements. A user can
still access a disk storage elements health using a passthrough command
if remove and modify zones is not supported.

Fixes: a436866b2092 ("scsi: sd_zbc: define storage element management operations")
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd_zbc.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
index a06b8708aceb..2576dca1a04e 100644
--- a/drivers/scsi/sd_zbc.c
+++ b/drivers/scsi/sd_zbc.c
@@ -531,25 +531,46 @@ static int sd_zbc_check_capacity(struct scsi_disk *sdkp, unsigned char *buf,
 static void sd_zbc_check_depop_supported(struct scsi_disk *sdkp,
 					 unsigned char *buf)
 {
+	/*
+	 * Reporting storage elements without the ability to remove any element
+	 * is not useful. So mandate support for both reporting and removing
+	 * storage elements. A user can still access a disk storage elements
+	 * health using a passthrough command if remove and modify zones is not
+	 * supported.
+	 */
 	sdkp->early_zone_info.depop_report_supported =
 		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
 				   SERVICE_ACTION_IN_16,
 				   SAI_GET_PHYSICAL_ELEMENT_STATUS) == 1;
-	if (!sdkp->early_zone_info.depop_report_supported) {
-		sdkp->early_zone_info.depop_modify_zones_supported = false;
-		sdkp->early_zone_info.depop_restore_supported = false;
-		return;
-	}
+	if (!sdkp->early_zone_info.depop_report_supported)
+		goto not_supported;
 
 	sdkp->early_zone_info.depop_modify_zones_supported =
 		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
 				   SERVICE_ACTION_IN_16,
 				   SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES) == 1;
+	if (!sdkp->early_zone_info.depop_modify_zones_supported)
+		goto not_supported;
 
 	sdkp->early_zone_info.depop_restore_supported =
 		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
 				   SERVICE_ACTION_IN_16,
 				   SAI_RESTORE_ELEMENTS_AND_REBUILD) == 1;
+	return;
+
+not_supported:
+	if ((sdkp->first_scan || sdkp->zone_info.depop_report_supported) &&
+	    sdkp->early_zone_info.depop_report_supported &&
+	    !sdkp->early_zone_info.depop_modify_zones_supported) {
+		sd_printk(KERN_NOTICE, sdkp,
+			  "Remove and modify zones not supported\n");
+		sd_printk(KERN_NOTICE, sdkp,
+			  "Ignoring storage element management feature\n");
+	}
+
+	sdkp->early_zone_info.depop_report_supported = false;
+	sdkp->early_zone_info.depop_modify_zones_supported = false;
+	sdkp->early_zone_info.depop_restore_supported = false;
 }
 
 static void sd_zbc_print_zones(struct scsi_disk *sdkp)
-- 
2.98.0

