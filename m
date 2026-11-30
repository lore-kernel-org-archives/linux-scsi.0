Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044911;
	b=CGyXdYQIi0NCdZCe+Mu7qvjOQEOvipSZsKkNXY4O2clHneP96sciIqH+JCcnV6vh6EAH
	 PSUrlKx+Qr3K6EjcsBZW9woo0JygUf9aYwwjWXhJ3HmagBwJHAlCJQxetJpiqRUsTbb6G
	 0OZQEBSnPoZtZLa6YE8ODQ5t+Z54PNHOKDx3hyoMxUuA3HVtschCxXMO5BS/2ZlxfjzWX
	 lmba0u6R3aRdGIw3E2wzh2iUFgABLziIk+URdPVQysX0s1h4v+VmxB4i/oDQM2v0pGBlw
	 dwO7wIuXeQAyd/CMuXh2QmsLnWIDJ0y+Ns2XjlZ7+nO0fadr9NVCIzo6D/TigV/tXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044911;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=98gzbUeo8vcQaD7nyJvjJoaYXb7ud2EdtFUfp4zBrxQ=;
	b=Dr35sqtHi+4BJD16mNCeT+Th2WZtJCeSW6sV8/Hd7JuHMWZmOoPGhDXnVn/6lU9CMEAT
	 XrWY8PujZQuqq16Tm0GRT3tNXEyI0yNxTmbuAcdxYUebxEBl7bmfx68e3O0v6eYRHeeIF
	 f5c/931rXeFHazt087FgchpoUk1tODHHjmwJ2/EHKNVvofJhVi8E5SRKJRu1f8tvYvwcz
	 ARu9Lraz6Qi4fZtETa3rcLw5mHXYXA7DxrfQP8Lw2bfnf6aM1q4jr7hmTYVU4kGAto7H9
	 MgyMAg8tII0I8U9cagKVll0X0/Ucb6qORDHR5fzRIaV5EuOs0Wn9+bGui9m8IICIOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izyWdiEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAB560A383C;
	Mon, 30 Nov 2026 13:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izyWdiEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D241F00A20;
	Mon, 30 Nov 2026 13:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044911;
	bh=98gzbUeo8vcQaD7nyJvjJoaYXb7ud2EdtFUfp4zBrxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=izyWdiEzzshElTADM+P7B6ntL4dffuRu9ObuxKLUZXhVNr5AiiD9j2aaFtgCOaTlA
	 DwBwc7x9Sy4aV1w348aJKAyMAg61RKnZf6vL2Ol/VCZ1t761Bp9QZJy6P/iKl7n5GU
	 bERZRpNPfs1V5jZG8wZNWveRH68uDEnC2krpH0SqqzG4B4VV5iKdy3vlkH4VRVirh2
	 eZ58eYDgMz3I91FrSuqZLm2uGAVDeyYuAKKc9DqZIOdMFEu0ZciCf6vNh+HRl98weh
	 Vxe6OuA30WR9f6aVmsHL7Qxi49zmZ03JH5Uip0+WrvB6thOUrO1NlZzBK9rcP430uI
	 HQX4XhWpL2iuw==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 30 Nov 2026 08:21:11 -0500
Subject: [PATCH v5 09/12] scsi: mpt3sas: Cache the missing delays the IOC
 actually uses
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
Message-Id: <20261130-sas-abba-v5-9-487c39d1114f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3608; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=K0fdyMV98/3nylNqbCI1uwwpC7KswRXV/gdfvVRaUUY=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrDXhcVAe3XUw7Mgbewl1Mh5kbA1S2t1CKixMAJ
 ecbj8Tm+K+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaw14XAAKCRAADmhBGVaC
 FdDuEAC3QFFDjb6mOjRcBgvs56lt3SHZaSvyyB0YxK/yh3hrg9U7XBNoQ2X7NE1WrQX+ycljUar
 xJoGf7soKKJnCS3Y6umeA0+sP2BNa5eJpUdVydrpdz8tQZTBKYkGEueWtpxgcL0doJeQJEA4TL3
 EpdXeoEceSxCTQmHEQA3wWY/zzteJguZ/dzo/Jtro9DM6NPetNlIwG3UDkatmcX+O0JYodAU1GQ
 6uyboTb9wZsMGVwVkOYMqaUhZOo/nu5OpPIlRz1uCb95pR0V1ssjHs5cqOprrfE/NAdtI41kC2v
 LArzTj3AFhA3tUSYRd3E3syGIG0ESMY7N3EaPxp4HIrqfvgWb7BtaS22xktZDpEy0jgM2Uay5GS
 CpYsxRbEh2GLtUpPeAzz2bPmItfaPPSFjap/uxKdfT3q8EoSkOI5K37izqILkpwiY8QTTBe7vg1
 grO0PzE1XR8G9IJSCg9iuOaEjAPvpw8t8nqjsi1vvvSwFai0y5y96USpL5xSg2HkeOeAY5rlwVR
 LwUc5tNf/momuAs21aMaLNrjZkA4QMAXViv9BDs3O+D/+AVNJTE6Wj/6NUsGe30ntkGbT4YCrZw
 a0e6ChqZl0dMK2KDSDfhm+gM5sqPOv2gkRds8jbSYIx7KbRCfyQCjF+GQzrAhVwbCr5XV11/4j/
 i7bxm4B+pgBrhwA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When the missing_delay module parameter is set,
mpt3sas_base_update_missing_delay() writes the new delays to SAS IO
Unit Page 1. If the write succeeds, the function caches the requested
values in ioc->device_missing_delay and ioc->io_missing_delay.

mpt3sas_config_set_sas_iounit_pg1() ignores the result of the
WRITE_CURRENT request. It returns the result of the subsequent
WRITE_NVRAM request. If the WRITE_CURRENT request fails and the
WRITE_NVRAM request succeeds, the cached delays do not match the delays
that the IOC uses. The device_delay sysfs attribute then reports the
wrong value.

After the write, read the page again and cache the delays that it
reports. If this read fails, cache the requested delays if the NVRAM
update succeeded, as before.

Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB SAS")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_base.c | 46 +++++++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index 5c957044eded..07e16acc8abc 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -4923,6 +4923,7 @@ mpt3sas_base_update_missing_delay(struct MPT3SAS_ADAPTER *ioc,
 	Mpi2ConfigReply_t mpi_reply;
 	u8 num_phys = 0;
 	u16 ioc_status;
+	int rc;
 
 	mpt3sas_config_get_number_hba_phys(ioc, &num_phys);
 	if (!num_phys)
@@ -4969,23 +4970,38 @@ mpt3sas_base_update_missing_delay(struct MPT3SAS_ADAPTER *ioc,
 	io_missing_delay_original = sas_iounit_pg1->IODeviceMissingDelay;
 	sas_iounit_pg1->IODeviceMissingDelay = io_missing_delay;
 
-	if (!mpt3sas_config_set_sas_iounit_pg1(ioc, &mpi_reply, sas_iounit_pg1,
-	    sz)) {
-		if (dmd & MPI2_SASIOUNIT1_REPORT_MISSING_UNIT_16)
-			dmd_new = (dmd &
-			    MPI2_SASIOUNIT1_REPORT_MISSING_TIMEOUT_MASK) * 16;
-		else
-			dmd_new =
-		    dmd & MPI2_SASIOUNIT1_REPORT_MISSING_TIMEOUT_MASK;
-		ioc_info(ioc, "device_missing_delay: old(%d), new(%d)\n",
-			 dmd_orignal, dmd_new);
-		ioc_info(ioc, "ioc_missing_delay: old(%d), new(%d)\n",
-			 io_missing_delay_original,
-			 io_missing_delay);
-		ioc->device_missing_delay = dmd_new;
-		ioc->io_missing_delay = io_missing_delay;
+	/*
+	 * This returns the result of the NVRAM update, not of the update
+	 * to the current page, so read back the delays the IOC now uses.
+	 * If that fails, assume the requested delays are used if the NVRAM
+	 * update succeeded.
+	 */
+	rc = mpt3sas_config_set_sas_iounit_pg1(ioc, &mpi_reply,
+	    sas_iounit_pg1, sz);
+	if (!mpt3sas_config_get_sas_iounit_pg1(ioc, &mpi_reply,
+	    sas_iounit_pg1, sz) &&
+	    (le16_to_cpu(mpi_reply.IOCStatus) & MPI2_IOCSTATUS_MASK) ==
+	    MPI2_IOCSTATUS_SUCCESS) {
+		dmd = sas_iounit_pg1->ReportDeviceMissingDelay;
+		io_missing_delay = sas_iounit_pg1->IODeviceMissingDelay;
+	} else {
+		ioc_warn(ioc, "failed to read back the missing delays\n");
+		if (rc)
+			goto out;
 	}
 
+	if (dmd & MPI2_SASIOUNIT1_REPORT_MISSING_UNIT_16)
+		dmd_new = (dmd & MPI2_SASIOUNIT1_REPORT_MISSING_TIMEOUT_MASK) * 16;
+	else
+		dmd_new = dmd & MPI2_SASIOUNIT1_REPORT_MISSING_TIMEOUT_MASK;
+	ioc_info(ioc, "device_missing_delay: old(%d), new(%d)\n",
+		 dmd_orignal, dmd_new);
+	ioc_info(ioc, "ioc_missing_delay: old(%d), new(%d)\n",
+		 io_missing_delay_original,
+		 io_missing_delay);
+	ioc->device_missing_delay = dmd_new;
+	ioc->io_missing_delay = io_missing_delay;
+
 out:
 	kfree(sas_iounit_pg1);
 }

-- 
2.56.1

