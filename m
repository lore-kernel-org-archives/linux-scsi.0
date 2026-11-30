Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044909;
	b=hBIOKE6yS0dEXOnPt4WWEGiV7tgEALSObYmsZy9jdlI2GV8CCKr6qIdCR++PkarIn9yP
	 Dv/rbElvl85Up8bE0Ps9GA4UE00vI89euAHRpmEqQ+znffs8JYBpkKQ90vGrU70AkaLZX
	 os4pYG5TPLc7TN5BJzJKH6T8JCOHOg0LFEvi8VfnyxPccj/ZD+TidpRfbBk3/F+V8txqH
	 DMHqv48PVcGTXXv4FP/BWgB/n0jRUd+dQFNQclW1QTS51HXfAfLtEU7OQiqGdUoKsqf8z
	 q2VydLA3TN/dfR/ED57qT9+lJixSLT5SmQ+molc9cRNwtqnfRvhqoADgxMz1XYsHb4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044909;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sK/mEryho6r4eRlfy+D9SlJW72dTx9VYX8Aqot67oBA=;
	b=hhKDBSjeq+pZcDNEr9YlWjbY7EPC4dCgpbFQ2aUa2Cif0gpwDSw9wdQaz4cMQD3XpTkG
	 DM+LZz5xKFTGs5UJ+yTpvKao/FvaZNN4vOBSv55GMI4FTQ26BEIso/DzDowPJOv/LuprU
	 WOOjPiSJp+cyCrKhA4rLjL0ETmmVMn5uiXbLvL96HSudNhlhA1rnsatrSmEnSMqUELk6J
	 0Y+Vs9buPKDMUWleaWdR7oP+E/PxWatUjVzj/4nflmty1BUi832PKMR70NRgZG/XVEdXF
	 coXfWEWgCwojrNfa3Zjfz98w6m3O5YpjxxaRB+2nDc2AnsoWEcyMFmS3l7IcW/mTL2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3N7ZmZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF5260A3811;
	Mon, 30 Nov 2026 13:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3N7ZmZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C83E1F00897;
	Mon, 30 Nov 2026 13:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044909;
	bh=sK/mEryho6r4eRlfy+D9SlJW72dTx9VYX8Aqot67oBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Od3N7ZmZd9hy/eQ8MFesbHzsfdujF9uUcbsGgrW/ejbwoF7ZGzJc3pyh9koElwWCI
	 feSJEmqmxJejw/O+1eRx1AiMm4YYRAq1Kmnh8Pd9xhdEPWR7LIzs7mVmFXgHgvztQl
	 kSfXh4Kmut1uh+WaXFemiaeCCgv3ZMG3Ft//Rr17U8Ad3UYhJIGJt4s+LQsX98xDZF
	 6aCjj23qs3VACSe1Lf94r646+dpPk46A60P08av7bwHJ5+OA1BOA0ZTe9eFmWM05oX
	 aU1z9jdSJHNo6g/sn+1nfEYjEhZyGMtOqrOMydjtUvhrjieywIVv5RcuDzxZLSdD+e
	 OTyMsCXQE4vwA==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 30 Nov 2026 08:21:10 -0500
Subject: [PATCH v5 08/12] scsi: mpt3sas: Reset the TUR retry count for each
 device
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-sas-abba-v5-8-487c39d1114f@kernel.org>
References: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
In-Reply-To: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
To: Sathya Prakash <sathya.prakash@broadcom.com>, 
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>, 
 Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>, 
 Ranjan Kumar <ranjan.kumar@broadcom.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>, 
 James Bottomley <JBottomley@Parallels.com>
Cc: Keith Busch <kbusch@kernel.org>, 
 Sreekanth Reddy <Sreekanth.Reddy@lsi.com>, MPT-FusionLinux.pdl@broadcom.com, 
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2170; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=t/AZp7aGb4qngJdNQ200S89ovgqvUzyLJrHs+A/CXec=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrDXhcJa6GBbRC+FRTVjtRDRQ61RqEnxhDcAJRf
 70sELp4yriJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaw14XAAKCRAADmhBGVaC
 FZDAEACaODa+Egy41vGvH/N4kixyNOuwpi3r3fZdph1TBLiXA/QC3ZHGh2ZBfPMzEM9FjCU4Bc9
 Xp04w1lHqKIa10p3pI11ghd96yAsmw4WpYNDwFpM26pImH6VNL4tUazoOSj1gGsN/LMaJF3Haxm
 8S5NnNg4bWxfVioWedpK2CvPswnVvmDrvJFP11DaSOoMCukKlltR9WUS+2/dG2t3aHNmlS+4+nP
 QT9BRKCwOndOnpojZYvpI5/Dftz5PYO+QcPJKG+UmGCNwQZP6ZTGX3sJkn5JyLKcVt4IHVCln9G
 P2reF+5asNgMYCGZP9uCs3+nVMQGhdS8x/36VATW6mSOCj/rSw+PjRkgYbgpPiwPyMer+q3Rkhg
 9CB+l1DBYnYFty4lpVQzgAdgBQPCdG/b53Rq7mepzvUky5Y4xVsxSrPQW2ob6XREhKgnAs9S/Dj
 eZ9RqSnGFWkxEQqXxGGBifuc8l4Cl/Mkzj0Y3iewHBsiZ/+J9Rai5Wir6EXVWWtROJmi0K/nzVZ
 tKbE3k3Fi/9xEWwY3U3dLGeOVNFFPGoB1P6z/JC7jop1lfjCMVhRIkCh2OGayzWGmJq8oErfijr
 YyO+F8QOYS8/T366BT6o8zlEtG2pkDQfM9vPGXqSMOcukhB2F6F8vAzmD2rK9/mF+3T7/kPlpAz
 56/VdtkwIduRirQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

_scsih_ublock_io_all_device() and _scsih_ublock_io_device_wait() poll
each blocked sdev with TEST UNIT READY, for up to command_retry_count
retries. These functions set the retry counter to 0 once per call, not
once per sdev. Thus retries on one device consume the retry budget of
all later devices. When the budget is empty, the driver marks a device
deleted after its first TUR and sets it SDEV_OFFLINE. This occurs even
for a device that needs only one retry.

Start the count from 0 for each sdev.

Fixes: 72340fecd0c8 ("scsi: mpt3sas: Add configurable command retry limit for slow-to-respond devices")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
index 7d8411d1eb28..e2973fbb8814 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -4106,7 +4106,7 @@ _scsih_ublock_io_all_device(struct MPT3SAS_ADAPTER *ioc, u8 no_turs)
 	enum device_responsive_state rc;
 	struct _sas_device *sas_device = NULL;
 	struct _pcie_device *pcie_device = NULL;
-	int count = 0;
+	int count;
 	u8 tr_method = 0;
 	u8 tr_timeout = 30;
 
@@ -4130,6 +4130,7 @@ _scsih_ublock_io_all_device(struct MPT3SAS_ADAPTER *ioc, u8 no_turs)
 			continue;
 		}
 
+		count = 0;
 		do {
 			pcie_device = mpt3sas_get_pdev_by_handle(ioc, sas_target->handle);
 			if (pcie_device && (!ioc->tm_custom_handling) &&
@@ -4218,7 +4219,7 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 	struct _pcie_device *pcie_device;
 	u8 tr_timeout = 30;
 	u8 tr_method = 0;
-	int count = 0;
+	int count;
 
 	/* moving devices from SDEV_OFFLINE to SDEV_BLOCK */
 	shost_for_each_device(sdev, ioc->shost) {
@@ -4253,6 +4254,7 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 		if (!sas_device_priv_data->block)
 			continue;
 
+		count = 0;
 		do {
 			host_reset_completion_count = 0;
 			pcie_device = mpt3sas_get_pdev_by_handle(ioc, sas_target->handle);

-- 
2.56.1

