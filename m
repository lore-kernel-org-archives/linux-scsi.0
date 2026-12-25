Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164155;
	b=oY85KE51uQuF4TkY+Vn1A72zqkZasS2i9hOVYFBx1PIjnz7Sipf7ZbgqYhlPrZmPQXCN
	 D5jZZQ008Si8L+F2NhVeBeS6RMfabSo3ctdBrTYavbyqbvV6NCG6GRytmw1uaks/MPebb
	 ukFOsXW9iZeyrpgS/Zb8B7+VhNM3B5utIiNKxH6byzxao7nS4Lha/VM3EAGInOrIfSi5k
	 m4aFyPK0WZGjqaSpZ21VQMl6ljaQfC1NIWj2JkoyDJ5n/nt9QZSkKSO4/nsDsvvkvsMfW
	 R5Ln6nCFRIEHi605BfUAyewJklOehMdHsVfszmVwLBbx0EEfnVQo601gSckbSftL90Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164155;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLuHiZs6iyvxXxtC4LkgpwLTfqm2Gq6hqniABFGSk+M=;
	b=yQtdu85OkqcykSpweIN2b89PW9AbHaPLB6r/4vlvM7A4V741o2jfsJ5jKldV06SjRGKc
	 2/6/wqo8ht39ipaOXiG0pKa3bYmEpZp+CV2tkY7rYSzXKr31nb6szYkwIqsc+JguJfGHT
	 savIegAEPZ7iJSklpk/0f48tPNUKzozdie6N9/BP+YarQ9JrSuZy7K5Ggj2E+a6JBVJtY
	 ayVXZkpCSoS2k2Wkzjn9IV1fhjrYNeGx6zDC8uO08SR6x/oioKLxTBqG+vqnjxEi/VhkX
	 zyfbEFxzmOC4unh80tnVKPJ9+sUmFabtV4tEASCVYjANaMcuXaXfGtdRSjhg/TdjGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeNIfRJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A234E606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 02:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeNIfRJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73641F000DB;
	Fri, 25 Dec 2026 02:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164155;
	bh=bLuHiZs6iyvxXxtC4LkgpwLTfqm2Gq6hqniABFGSk+M=;
	h=From:To:Subject:Date;
	b=aeNIfRJ0bDvuV4SM47rtRJV5YNWVTf728/lxwMj9wkouQOqY8cEFogE8hth0xaD8T
	 3pyK0bRcMdoGYkOAGDzVzGlHtRs8xKZ8dtsmnGuWU33EaAu4M8se/aHMvsFnaKKqPU
	 BsSq8027/Czo0bTNO+SMXp1CyoArTnxfwF64F+4QkmE/vtddbMcfqC2IBKAeL3Vmky
	 a2fJl2le+U3P17NhPvLwz0kNYysTB9O4ibi7upuvlNbRz3FQquQ0i9hyoyoFc+cnD0
	 WjI6KKEiLFNMrNB8+nNPoZMa2RgOJbjF+k89mYROW3PEDxYdhNvRAMdkHfC2f9AL5n
	 cg9mP7BcP41PA==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: sd_zbc: ignore depop feature if modify zones is not supported
Date: Fri, 25 Dec 2026 11:02:33 +0900
Message-ID: <20261225020233.985801-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Reporting storage elements without the ability to remove and modify the
zones served by a defective element is not useful as the user cannot do
anything about the defective element through the kernel API. So mandate
support for both reporting and removing storage elements. A user can
still access a disk storage elements health using a passthrough command
if remove and modify zones is not supported.

Fixes: a436866b2092 ("scsi: sd_zbc: define storage element management operations")
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/scsi/sd_zbc.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
index fd0ed65d8014..83498458832f 100644
--- a/drivers/scsi/sd_zbc.c
+++ b/drivers/scsi/sd_zbc.c
@@ -534,7 +534,13 @@ static int sd_zbc_check_capacity(struct scsi_disk *sdkp, unsigned char *buf,
 static void sd_zbc_check_depop_supported(struct scsi_disk *sdkp,
 					 unsigned char *buf)
 {
-	/* Mandate support for reporting storage elements health. */
+	/*
+	 * Reporting storage elements without the ability to remove any element
+	 * is not useful. So mandate support for both reporting and removing
+	 * storage elements. A user can still access a disk storage elements
+	 * health using a passthrough command if remove and modify zones is not
+	 * supported.
+	 */
 	sdkp->depop_report_supported =
 		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
 				   SERVICE_ACTION_IN_16,
@@ -550,6 +556,17 @@ static void sd_zbc_check_depop_supported(struct scsi_disk *sdkp,
 				   SERVICE_ACTION_IN_16,
 				   SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES) == 1;
 
+	if (!sdkp->depop_modify_zones_supported) {
+		sd_first_printk(KERN_NOTICE, sdkp,
+			"Remove and modify zones not supported\n");
+		sd_first_printk(KERN_NOTICE, sdkp,
+			"Ignoring storage element management feature\n");
+		sdkp->depop_report_supported = false;
+		sdkp->depop_modify_zones_supported = false;
+		sdkp->depop_restore_supported = false;
+		return;
+	}
+
 	sdkp->depop_restore_supported =
 		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
 				   SERVICE_ACTION_IN_16,
-- 
2.56.1

