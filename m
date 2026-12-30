Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596845;
	b=dWBg/3xtlMs11od3yZnzNIIaY2SHDPhWjibUF7sI+ei8hr+cEdAFdR/9p6mhtxYc61vi
	 5Lo/nsTJYP5RVE9m1sVyrzlBNvQykIeFb9WO33vHHxZvhuwb/qAHmT6GDM93LCf/SaQq2
	 E2PTYKfBDong1qq6AORS0QaL8mDQ3hIoCealRGjdpM/Gj5dJ6xypcYIXhRTR3XwBKWc9F
	 +8Op5Cey/Es8NsBIJfTJl/+Jh4VDeYPxoHuQQd/2jRk9VRB+zAPNgFCIPctmy6+kc5I1i
	 6Fu1kt9Y0gPgEkdjtYLHZf5KyS20VJhen9i3o5XUkr48onKRL/+7fzhm+3d8yQXGPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596845;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ICZZDrvo19SSkiAQL4b2amortMyW2dQNkbfTM/Sjcko=;
	b=udvKMq6YDSb5uo2jlGutdilwP7mTn2nSHKBx3s+dyVMQdn4ud5hfIKSn8c0CPRvNrxFr
	 ouGXFsmbefbDciylkLNC6wlE0TGyfaEfWIf0w3J5acuUn4+XdtzEbSJ77tdXVGpHlfX1+
	 Ojs1FMadEldlnLEtG+nRHk0pAqNYj4gMDSk9Yu/ZdiFWAq+BZtd/ZHyfSS51QCA85Wwtf
	 8abi5Cu02CnGThN8kCjR0VmqkscvA4C0ZTUK8SRh3FDoq5MqY8YL6RNoTBWy+K8l9no+N
	 4Sne5G95D1DOzj5vjDphBNFRqn/PMPJjTuMT/fEcoMCNTqK0+6rfwvAxOXIXiaaj7gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlY2is9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D042606A686
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlY2is9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EAC61F000DC;
	Wed, 30 Dec 2026 02:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596845;
	bh=ICZZDrvo19SSkiAQL4b2amortMyW2dQNkbfTM/Sjcko=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GlY2is9Qx6kRMpTHmIiZDksBIuvpHYdFw0n2sZL7g+9EgrNFE2en62u9oL+CrtklO
	 8SAx9A7m1lmvKACU7swII4aMLrO/mAbymMdzGh9ZXKJ4MG1+0q3wX24muDoXxTBmvm
	 7N0mYnsONVPtvaujoB1Xb8CxVvl+zQFuWxFEr45aVyufrRWrSbGoJcLzT4tbybIxt+
	 MlQuCSP2yjBWcSYrgiIshxrSCsxVfUEfd1KgyQzIprsLq1asEXvysYjBNvBjORBxfR
	 yuLzfSmiTxZBP5eNtpvevkaJgcJP3iv9WCNKZHZDvzgIcPxlSdGfycsQRms3fXvGdb
	 h1lTgwL+6M3Bw==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 5/5] scsi: sd_zbc: ignore depop feature if modify zones is not supported
Date: Wed, 30 Dec 2026 11:13:59 +0900
Message-ID: <20261230021359.617093-6-dlemoal@kernel.org>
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
index 3ee4bf8ab154..612a34868fd9 100644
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

