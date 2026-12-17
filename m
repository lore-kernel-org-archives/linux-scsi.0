Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530691;
	b=CVSEC21RIcmpZUVW36Nx0KLy1hYA5aeng47eAgN5tptWK6KAl9lUgocmdTTMZUS7aS8X
	 FueA9B0mqcxp49CL8PjiHm/Q4UT6oMc8Ls6HGZuDnXu+K0BRPZXp4hWjJmvkPjN5bykYB
	 y17lzOcPMPLf2aYMRHRx6D3encgml4DaFiil80VXQ0dAiXhVlsXlLkapvQYiOKZ48VnYT
	 CAzBmI45ac2Io+Jv4WBFGd1TK8NnXhp3g6i6qZElfNLyFGmaU6SMApMgDbkuGyqhFoEBX
	 BiaBVJwiROWmPZqEfxuLMhIv+0zW+7iUKq9T0czBDBc4Ut2kUlemHjVFDhkzto8WJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fxEPCYytnRX1MBPSJk8C+g2oH2yhBfUGasWfOT9lyxM=;
	b=Xn4A0XxypQgfInZCnUZa/apx526XsGl8Xxgq/bA9YkZORvbopT+lA4LmXAfkuDeLR6FF
	 Xxj5BeH2ug2SRIPkbKDVjqW1aczKyLi6gDH1ekb9UlcVmoB/M1CwVWqiHY+FyIBJkyHXq
	 KxCOJis/o9A4hp51OHAbRt0e1Kp1IqMJO1n2nVZuaOLallzNfE8bkaRkmxPje+naZtAvs
	 XSA8Tyxxua8LlkXn/8O/nNAWi5lIBx3XEzd6BlhJlG/BoGcahi3RtFosw01qdxGH1OUqC
	 5ZH51V1oeRbGfThlYZKCaKafDRuDK7CvssP0Xy/iDCKnNQNvvED+BD1h5XovgcaGpwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOIayuUh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D73B606A334;
	Thu, 17 Dec 2026 18:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOIayuUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041AB1F008B3;
	Thu, 17 Dec 2026 18:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530691;
	bh=fxEPCYytnRX1MBPSJk8C+g2oH2yhBfUGasWfOT9lyxM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dOIayuUhjDcd2cxjFQnBaK4qrWbwKWK1BuR3SQWBWVKrEl/l+ffrWt2NwXQfIEks5
	 +x8A7Y8gDQ8dM0+DoDthUidIQdsF64smTBkSa66OblTh1sB5xTNXxe7c6ryiWxRdaT
	 cna5UOO8D3Sh7tjizFXhH/5U9lrYerNJWsUu8x39uDf2GH/Q2X9aKIIkbQ7uC+d67z
	 MG6XIWMm4SlX2RoT5vOK5l2MenHKW0SJEhy+d8fJaU/Ls6mPhKz/kaDYhrrAmKkeLa
	 7JLSXZ924ilSx+kjfpyXJYRhkw3T2Cfvp+bPBPOjt1vsJ25GCs8Ho9omkpdJ50gCrA
	 Xh1f12bV5nU3A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Louis Sautier <sautier.louis@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	MPT-FusionLinux.pdl@avagotech.com,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 10/12] scsi: mpt3sas: Clamp trigger entry counts before copying to stack pages
Date: Thu, 17 Dec 2026 18:01:51 +0000
Message-ID: <20261217180314.3449707-11-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217180314.3449707-1-lee@kernel.org>
References: <20261217180314.3449707-1-lee@kernel.org>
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

The sysfs trigger store handlers pass user-supplied event, SCSI, and MPI
trigger structures to mpt3sas_config_update_driver_trigger_pg2(), _pg3(),
and _pg4() before clamping ValidEntries to NUM_VALID_ENTRIES.  Each
helper uses ValidEntries directly as the loop bound when populating a
fixed-size stack array of NUM_VALID_ENTRIES elements, allowing an
out-of-bounds read and kernel stack buffer overflow.

Clamp count with min_t(u32, ..., NUM_VALID_ENTRIES) in all three helpers.

Fixes: 9211faa39a03 ("scsi: mpt3sas: Update persistent trigger pages from sysfs interface")
Closes: https://sashiko.dev/#/bug/linux-56f89c86-ddbf-4ce5-ada6-324e7c1dad8e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

 drivers/scsi/mpt3sas/mpt3sas_config.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_config.c b/drivers/scsi/mpt3sas/mpt3sas_config.c
index b0d5ef893600..b30fe10a2c34 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_config.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_config.c
@@ -2277,7 +2277,7 @@ mpt3sas_config_update_driver_trigger_pg2(struct MPT3SAS_ADAPTER *ioc,
 	}
 
 	if (set) {
-		count = event_tg->ValidEntries;
+		count = min_t(u32, event_tg->ValidEntries, NUM_VALID_ENTRIES);
 		tg_pg2.NumMPIEventTrigger = cpu_to_le16(count);
 		for (i = 0; i < count; i++) {
 			tg_pg2.MPIEventTriggers[i].MPIEventCode =
@@ -2436,7 +2436,7 @@ mpt3sas_config_update_driver_trigger_pg3(struct MPT3SAS_ADAPTER *ioc,
 	}
 
 	if (set) {
-		count = scsi_tg->ValidEntries;
+		count = min_t(u32, scsi_tg->ValidEntries, NUM_VALID_ENTRIES);
 		tg_pg3.NumSCSISenseTrigger = cpu_to_le16(count);
 		for (i = 0; i < count; i++) {
 			tg_pg3.SCSISenseTriggers[i].ASCQ =
@@ -2594,7 +2594,7 @@ mpt3sas_config_update_driver_trigger_pg4(struct MPT3SAS_ADAPTER *ioc,
 	}
 
 	if (set) {
-		count = mpi_tg->ValidEntries;
+		count = min_t(u32, mpi_tg->ValidEntries, NUM_VALID_ENTRIES);
 		tg_pg4.NumIOCStatusLogInfoTrigger = cpu_to_le16(count);
 		for (i = 0; i < count; i++) {
 			tg_pg4.IOCStatusLoginfoTriggers[i].IOCStatus =
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

