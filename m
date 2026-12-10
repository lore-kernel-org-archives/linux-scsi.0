Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908429;
	b=NycxMj4bNDILAyeCmN4o+z2krQTJBaLPHe+5xcFQTHgkPrcJ6YQ2EpkOygfUvOqyLVV0
	 Udi/x4ifbqzVDXAlDFyXJ3018+IeYLDJjMRhPQsN85McQd9GurEMvYqgw3pKmbHTxVwkP
	 v6MP5F00Est52fvpy8H0EBIeGKG6mZubqBLP8XQNVn/dMxRsaoB9xbXlYRYMMGIzq/fTD
	 erL7+RZHrRc7tQogePO6F5mFapA0C6MUNdfT3J6zi1YWeChN7jXKl+FvczjP8aQ3TneYE
	 0XHaUTY+QMN404iCJPczYddtCDwsxSpbXbYFemItXK2Z5ARtJe9JCbIP3//fgXo/gbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Gw7UqOKxzmMIL7qkzqlNrwyz5TTO5eIQYyIOvn+uTvw=;
	b=nbZpvbKasORCqP+MJ9gytVUcjc8JDHkxfnfQ6zAr/LC/JWS2oGq5MGogG+FlGuIxl4sb
	 JZIHxZ5D3iu9tvJv+hVIAoDgGIM9ZhQeqx+0DVHzu3E363lq6boLM/x2SjEwuXcWqkY+m
	 Dns0aJtYFswb5HvsoPupCTyMeeyQ4ubTUiJvD8rkBxYFG/OqspYfw4X04MXcY4dvalTPn
	 pKt7mItel0+SXCg5MK663BKdgtK6/iLZoNmjfRXr6dn8iIABn5nAGPKAtfLC2x8n6yTfN
	 59Rc85VzSfNTMxQzQWar0x9DcbpYOORe7+ASO3JJuJ2O+FuREIzC+dyWy7UhKlzKZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNqPyd4P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD027606A33B;
	Thu, 10 Dec 2026 13:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNqPyd4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210FA1F00936;
	Thu, 10 Dec 2026 13:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908429;
	bh=Gw7UqOKxzmMIL7qkzqlNrwyz5TTO5eIQYyIOvn+uTvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MNqPyd4PZR+lWR0yMAQn/ipBbAhOLYjUA6TVL4R56xtYJP+pouNV89NCLQGCxUYCN
	 jHeO4C9UJYnDeqCktNHzT/Ir5zLx+BNr6VjkpBAXrsoBSuI4UACVVW72sHAdGdQmq7
	 /SNgjeGfDBrBFdtidhsdjS5wXEQmfCfYX3ASXa05D3epdZrwm/KVupIUsPSwHoOhCm
	 qyuYmZCg8EnBfnAj8tTK0yNTRY8Ter2DLH6qhlMz5NJkkO3veSWmIlLkh+PlP4rJPg
	 l9ySA97syR6Ii3M451EqtDd3USVl77Ycm+1wtz1xe196+52Ng+iQDm6l5pbJo7P8uP
	 JjdwnmPcG8MBQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Louis Sautier <sautier.louis@gmail.com>,
	MPT-FusionLinux.pdl@avagotech.com,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 10/12] scsi: mpt3sas: Clamp trigger entry counts before copying to stack pages
Date: Thu, 10 Dec 2026 13:11:19 +0000
Message-ID: <20261210131226.2354828-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210131226.2354828-1-lee@kernel.org>
References: <20261210131226.2354828-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

