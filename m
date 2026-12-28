Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439773;
	b=NqcNyqkvRH0E6aFtlMZxNCyeYQibupKDB4VkuIE/J8t5e5/8Pa8vsu8Wvvlp+OVYGibA
	 nyhvygt1AYob3FVhXClsMMjOOr9bvvX+X+eP/A7k+aeaODWIfsdSu+OhkCsWqPQ/0YRXo
	 u3MazOG0sKR/7XY7YBxf6KOUEEM18YBw/91745VXYMYBxQLOKYsI/p0spkQdhxk6qk89g
	 1Zv6aLrEaF6OmpP9x6Bj+JDnZ9BAQt98n5okFM6CM4WVzMEtMS/RfXVJbR6bXgsrUUeHX
	 kqmD3lE0BKK3l9rzO+Z3idbYiO3kILq7XdVZSlLHQfSzoCsTvbQPunzpacF/fylnqKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439773;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tCqMp3MktM5EB2d5nv/Qi1g9RuxzFAmlZ2KR5xnojeE=;
	b=TsYaRL9aYVJhrBrVbHxnYBYkQGmXHMr40VSxXKP/6KfGh03S9IJr64KPeZai5nkQ9hzY
	 +Kk0F15++A/eg7+ZEf1aqZpzAT3yNqZMVmZjc99yS0lQSOVX+RvSD/pIkxsxkR8o2zzKh
	 gSMtM6f6nCgko4cGwl96zBz3Y0v6ixHyviEOee9B3vKoSK+F6PqqwCXC+Q4AefuzEU1ng
	 11ceIFq6Tx8RyvPLBwBbrOP4/StD1XqzXI02k0WiHpQj+PRi/gEkEeTOHEOlxBzMln0nf
	 dLHWBUT+si+K+BKaNsMCw8gQjWNeJ9kgSocf1sVn6hsd1ESjXKvAMNjOBnXX0YCkaGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbtHD+iS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51683606A68C
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 06:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbtHD+iS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24E61F000D9;
	Mon, 28 Dec 2026 06:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439773;
	bh=tCqMp3MktM5EB2d5nv/Qi1g9RuxzFAmlZ2KR5xnojeE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GbtHD+iSJviBeePD/xFuylFt9uW7zMW+ZRpdVGibAdCX6c1s5u3H3DUAeDhfVcjnH
	 cs+jh7HP5tBjZ8YnQLhJmK81rxDyOR1mZK+HWFzF2ZProajaxzr3w38bheX/TJ1kNB
	 YJccsw8jgaWYUY2JRZnV2kuuU8ZDJuHGaOD9x1ZdruB2292ovsVKIij5SQltb/qnmr
	 uq8qQ3qL29O2ZZU2FxKvGaUruaXVosST/5hYCFpgcSZErL0udgF5hZLIWNkw8IX6A0
	 AytiD7a9hshGvgwo6XMKzU4MPttCaXKk/INjnGrJHZBnWBAshwtZ0fBxCuxsSs3krp
	 5A27DWSSO7/Mg==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 2/2] scsi: sd_zbc: ignore depop feature if modify zones is not supported
Date: Mon, 28 Dec 2026 15:36:08 +0900
Message-ID: <20261228063608.168096-3-dlemoal@kernel.org>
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
index 32b0d1bee260..3e1b27a1e1de 100644
--- a/drivers/scsi/sd_zbc.c
+++ b/drivers/scsi/sd_zbc.c
@@ -534,25 +534,46 @@ static int sd_zbc_check_capacity(struct scsi_disk *sdkp, unsigned char *buf,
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
2.56.1

