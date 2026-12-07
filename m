Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641128;
	b=aPhXzeS8ofjC2DM/b8+oX7yF+yLMKmQTMHXfOZ01xa/H65BsndxTvaTM/gC9fG7JedaF
	 JLq+uLj9x6CULmfigAKVbtT7hDnSKRNQ0RXGdxErDuqR1bDTODQEvKTJzYwJrAJUcVzeX
	 QNtlzNvNf6j2xLbWqWBthWZR9DZnFZCmfNxkyKzDjtg17IPetN7alix/Ss8vuh1q5FTyL
	 390XByR2UacmpPI6+88tXri5okXkklVVarjEO8aT16Bv0srtf8Q8AYIgDyjfKUJG0SipA
	 rXyYocJwiPfqDRlxh67X/TmcXQbfHywKZBesjmumiUNxReJH6Jqcv7WxEUv7aMKhw6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=h7q5pFGOKsv9UgbeUaKUVa4CYbZ2hPEY9Afe4gX1B/8=;
	b=RVuYYG/NqR4Wny4Z4KAd/JIL+nmjcg61pQFiImMEduCmR8VD9dAcEEJboGFqZizg62BB
	 UoPNxnGPAxC1POgRwNzXz5Mi05ntibWFyCbofo5cM39X9ZGRW1gqq2c2g/qBR6dMDs+f+
	 6XYsTGRNjyNWFGhg2n9J1LYoO+4FINnVBb2tRC4SM86GDjKn2V29XLS/1sGmOsHj7p3UM
	 cFxUZkqP9fYkGIPjrcAJla0TgTvNJ0ZERWUd4FKosTNBAb+HYmQy3Nqcj6b7JTqLPV9GJ
	 GMmngz2SppA+UZGVOVnZ8U9zy58F2d8LstrFTQt7NvX79lz9X2lp44vT7LQ4G16Ousw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+Q2xk+o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF150606A31D;
	Mon,  7 Dec 2026 10:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+Q2xk+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB1E1F00A07;
	Mon,  7 Dec 2026 10:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641128;
	bh=h7q5pFGOKsv9UgbeUaKUVa4CYbZ2hPEY9Afe4gX1B/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+Q2xk+o7GiC5ilYnfM52+TIIFfXAh9U9AZ6goBtTWOYP9cyIiZ2xvOz/lCmhRfLC
	 v1aC9y3MywcJaCIGvTasha8jK/yMf/SQKr9McOHnAA0d/YEDDT9l+m/LsFBWDavHwc
	 7GuvJATogtMlmQS+R6hQKsy2/Kv+0oxdV6qdZx18q9GxMjKtfAGUEexjHmTi6o2GOa
	 9/Vncpjadnb2/bUxVGrni2qJpB1gMqa5q7t0s9Ri+ZIM4ZVSGGa2coUoFQLcaQsvGk
	 Rsq+UIQ+2zOBQ+BgMtMDEzP6rbH3t1ZGeoXpj4SQW4AgQdywJOhnkMlC3hl2x91tjC
	 abloOFdUdXlkw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Louis Sautier <sautier.louis@gmail.com>,
	MPT-FusionLinux.pdl@avagotech.com,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] scsi: mpt3sas: Clamp trigger entry counts before copying to stack pages
Date: Mon,  7 Dec 2026 10:56:49 +0000
Message-ID: <20261207105742.2643076-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207105742.2643076-1-lee@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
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
2.56.1.915.g69d5ec7298-goog

